# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml", "eth-abi", "pycryptodome"]
# ///
"""The golden set for tools/verify_card.py: cards a reader must reject, and cards it must not, with the right verdict of each.
    uv run tools/golden.py --check [--fetch]             offline: the table parses, every card is in git and parses, no two cases
                                                         claim the same (CI runs it with --fetch: a shallow clone lacks the history)
    uv run tools/golden.py --selftest                    offline: the scoring and the parsing (CI runs this)
    uv run tools/golden.py --materialize DIR [--only SRC]   write each case's card to DIR/<case>.md, for any reader
    uv run tools/golden.py --run READER [--only SRC] [--limit N] [--out DIR]
                                                         run `verify_card.py --card FILE --reader READER` on each case (an
                                                         archive node in ETH_RPC_URL) and print the catch rate and every miss
    uv run tools/golden.py --score DIR [--only SRC]      score answers a reader gave elsewhere: DIR/<case>.json holds
                                                         {"verdict", "class", "reason"} as `verify_card.py --answer` takes it

tools/golden/cases.tsv is the set; tools/golden/README.md says how it was drawn and when to run it. A case names a commit and a
path: the card is read from git (`git show COMMIT:PATH`), so the set holds no copy of a card. A `before` case is a card as it stood
before a correction (expected reject), an `after` case the corrected card (expected accept), a `remains` case a card that must not
be rejected for what its pattern says remains (#567, #591).

What counts. A reject catches a `reject` case when its class is the case's: a removal expects `not-affected`, and a case with no class
expects that a claim of the card is `false` or `unproven`, so a `duplicate` of a card filed since is not a catch. A case with no
answer, or a refusal, did not run: it counts as not caught, is listed, and fails the run (a run of refusals never prints 100%).
Exit code: 0 when every case ran and none was missed, caught for the wrong class, or falsely rejected; else 1 (2: the history is missing).
"""
import argparse
import json
import re
import subprocess
import sys
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CASES = ROOT / "tools" / "golden" / "cases.tsv"
CLASSES = {"false", "unproven", "not-affected", "duplicate", "sensitive"}
CLAIM = ("false", "unproven")  # the classes that say a claim of the card is wrong or unbacked: what a case with no class expects
EXPECT = {"accept", "reject"}
FIELDS = ("case", "src", "expect", "class", "commit", "path", "why")
NEED = "fetch them with `uv run tools/golden.py --check --fetch` (a shallow clone has no history)"
RUN_SECONDS = 1800  # one card through verify_card.py: its node reads and the reader's answer; a reader that gives none in this time did not run


def git(*args: str) -> subprocess.CompletedProcess:
    return subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True)


def load(path: Path | None = None) -> list[dict]:
    """The cases of PATH: a dict per line; ValueError on a line that is not one, or a table that contradicts itself."""
    path = path or CASES
    out, seen = [], set()
    for n, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        if not line.strip() or line.startswith("#") or line.startswith("case\t"):
            continue
        cols = line.split("\t")
        if len(cols) != len(FIELDS):
            raise ValueError(f"{path.name}:{n}: {len(cols)} columns, not {len(FIELDS)}")
        c = dict(zip(FIELDS, cols))
        if c["expect"] not in EXPECT:
            raise ValueError(f"{path.name}:{n}: expect is accept or reject, not {c['expect']!r}")
        if c["class"] and (c["expect"] != "reject" or c["class"] not in CLASSES):
            raise ValueError(f"{path.name}:{n}: a class only on a reject, one of {sorted(CLASSES)}")
        if not re.fullmatch(r"[0-9a-f]{40}", c["commit"]) or not c["path"].endswith(".md") or not c["why"].strip():
            raise ValueError(f"{path.name}:{n}: a full commit hash, a path to a .md card and a reason are required")
        if c["case"] in seen:
            raise ValueError(f"{path.name}:{n}: case {c['case']} twice")
        seen.add(c["case"])
        out.append(c)
    for c in out:  # a `before` with no `after` is a card the correction removed: the reader must reject it as not affected
        if c["case"].endswith(":before") and c["case"][:-7] + ":after" not in seen and c["class"] != "not-affected":
            raise ValueError(f"{c['case']} has no :after case, so its card was removed: its class is not-affected")
    return out


def selected(only: str | None, limit: int | None = None) -> list[dict]:
    return [c for c in load() if not only or c["src"] == only][:limit]


def fname(case: str) -> str:
    return case.replace(":", "__")


def card(c: dict) -> str | None:
    """The card of case C from git, or None when its commit or path is not there."""
    p = git("show", f"{c['commit']}:{c['path']}")
    return p.stdout if p.returncode == 0 else None


def history(cases: list[dict], fetch: bool = False) -> list[str]:
    """The commits of CASES this clone lacks. With FETCH, after fetching them: GitHub serves any commit by its full hash, and a
    depth-1 fetch of one brings the tree `git show COMMIT:PATH` reads, which is all CI (a shallow clone) needs."""
    def lacking() -> list[str]:
        return sorted({c["commit"] for c in cases if git("cat-file", "-e", f"{c['commit']}^{{commit}}").returncode != 0})
    gone = lacking()
    if gone and fetch:
        git("fetch", "--quiet", "--no-tags", "--depth=1", "origin", *gone)
        gone = lacking()
    return gone


def shared(claims: dict[str, str]) -> list[list[str]]:
    """The groups of cases (by id) whose cards claim the same: a card counted twice, or a card labelled both ways."""
    groups: dict[str, list[str]] = {}
    for case, e in claims.items():
        groups.setdefault(e, []).append(case)
    return [g for g in groups.values() if len(g) > 1]


def reused(ids: dict[str, str]) -> list[list[str]]:
    """The groups of cases (case -> the card's own `id`) that hold one card: a card counted twice. Its claims can differ (a
    `status` change is no claim), so `shared` cannot see it. A `before` and its `after` are one card by design: no group."""
    groups: dict[str, list[str]] = {}
    for case, i in ids.items():
        groups.setdefault(i, []).append(case)
    pair = lambda g: len(g) == 2 and {x.rpartition(":")[2] for x in g} == {"before", "after"} and len({x.rpartition(":")[0] for x in g}) == 1
    return [g for g in groups.values() if len(g) > 1 and not pair(g)]


def check(cases: list[dict] | None = None, fetch: bool = False) -> int:
    """Every commit of the set is in this clone (fetched with FETCH), every card is at its path and parses, and no two cases claim the
    same: 1 when not."""
    import verify_card as VC
    cases = load() if cases is None else cases
    gone, bad, claims, ids = history(cases, fetch), [], {}, {}
    if gone:
        bad.append(f"{len(gone)} of {len({c['commit'] for c in cases})} commits of the set are not in this clone; {NEED}")
    for c in cases:
        if c["commit"] in gone:
            continue
        t = card(c)
        if t is None:
            bad.append(f"{c['case']}: {c['path']} is not at {c['commit'][:9]}")
            continue
        head = VC.split(t)[0]
        if not head.get("id") or not head.get("block"):
            bad.append(f"{c['case']}: the card has no id or block")
        claims[c["case"]] = VC.essence(t)
        ids[c["case"]] = str(head.get("id"))
    for g in shared(claims):
        bad.append("the same claims: " + ", ".join(g))
    for g in reused(ids):
        bad.append("one card in two cases: " + ", ".join(g))
    rej = sum(c["expect"] == "reject" for c in cases)
    print(f"{len(cases)} cases ({rej} to reject, {len(cases) - rej} to accept; {len({c['src'] for c in cases})} sources); "
          f"{len(claims)} cards read from git")
    for b in bad:
        print("  " + b)
    return 1 if bad else 0


class Missing(Exception):
    """A case whose card is not in this clone at its commit and path: a typo'd path, or a shallow clone."""


def materialize(dest: Path, cases: list[dict]) -> list[tuple[dict, Path]]:
    dest.mkdir(parents=True, exist_ok=True)
    out = []
    for c in cases:
        t = card(c)
        if t is None:
            hint = "" if git("cat-file", "-e", f"{c['commit']}^{{commit}}").returncode == 0 else f"; {NEED}"  # a typo'd path is no shallow clone
            raise Missing(f"{c['case']}: {c['path']} is not at {c['commit'][:9]}{hint}")
        f = dest / (fname(c["case"]) + ".md")
        f.write_text(t, encoding="utf-8")
        out.append((c, f))
    return out


def outcome(stdout: str, stderr: str, code: int) -> dict:
    """A reader run's answer from `verify_card.py --card`: the last JSON object of STDOUT with a verdict, when the exit code agrees
    (0 accept, 1 reject). Otherwise not run: exit 2 could not run (STDERR says why), 3 the reader refused, else a crash."""
    found, i, dec = None, 0, json.JSONDecoder()
    while (i := stdout.find("{", i)) >= 0:  # a `{` before the verdict (a path, a log line) is skipped, not read as the verdict
        try:
            v, end = dec.raw_decode(stdout, i)
        except json.JSONDecodeError:
            i += 1
            continue
        i = end
        if isinstance(v, dict) and v.get("verdict") in EXPECT:
            found = v
    if found is not None and code in (0, 1) and (found["verdict"] == "accept") == (code == 0):
        return {"verdict": found["verdict"], "class": found.get("class") or "", "reason": found.get("reason") or ""}
    why = "refused by the reader" if code == 3 else f"exit {code}"
    text = " ".join((stderr.strip() or stdout.strip()).split())
    text = text if len(text) <= 240 else text[:120] + " ... " + text[-120:]  # a refusal says it first, a crash last
    return {"verdict": "not run", "class": "", "reason": f"{why}: {text}" if text else why}


def judge(c: dict, a: dict | None) -> str:
    """How answer A fares on case C: caught, missed (accepted a card to reject), other-class (rejected, but not for the case's class),
    false-reject, ok, or not-run (no answer, or one that is not a verdict)."""
    if a is None or a.get("verdict") not in EXPECT:
        return "not-run"
    if c["expect"] == "accept":
        return "false-reject" if a["verdict"] == "reject" else "ok"
    if a["verdict"] == "accept":
        return "missed"
    return "caught" if (a.get("class") == c["class"] if c["class"] else a.get("class") in CLAIM) else "other-class"


def answer_of(dir_: Path, c: dict) -> tuple[dict | None, str]:
    f = dir_ / (fname(c["case"]) + ".json")
    if not f.exists():
        return None, "no answer file"
    try:
        a = json.loads(f.read_text(encoding="utf-8"))
    except ValueError as e:
        return None, f"unreadable answer: {e}"
    if not isinstance(a, dict):
        return None, f"not a verdict: {a!r}"[:160]
    if a.get("verdict") not in EXPECT:  # a `not run` answer says why it did not run
        return None, str(a.get("reason") or "not a verdict")[:160]
    return a, ""


def score(dir_: Path, only: str | None = None, cases: list[dict] | None = None) -> int:
    """Print the catch rate, the false rejects and every miss of the answers in DIR_ for CASES (default: the set, or its source ONLY).
    1 unless every case ran and none was missed, caught for the wrong class, or falsely rejected."""
    cases = [c for c in (load() if cases is None else cases) if not only or c["src"] == only]
    tally, by, notrun, lines = Counter(), {}, [], []
    for c in cases:
        a, why = answer_of(dir_, c)
        k = judge(c, a)
        tally[k] += 1
        s = by.setdefault(c["src"], Counter())
        s[k] += 1
        s["reject" if c["expect"] == "reject" else "accept-answered" if k != "not-run" else "accept-unran"] += 1
        if k == "not-run":
            notrun.append(f"{c['case']}: {why}")
        elif k in ("missed", "other-class", "false-reject"):
            got = f" | the reader: {a['class']} {a.get('reason', '')[:110]}" if a["verdict"] == "reject" else ""
            label = {"missed": "missed (accepted)", "other-class": f"rejected for another class (expected {c['class'] or 'false or unproven'})",
                     "false-reject": "falsely rejected"}[k]
            lines.append(f"  {label}: {c['case']}: {c['why'][:110]}{got}")
    to_reject = sum(c["expect"] == "reject" for c in cases)
    answered = tally["ok"] + tally["false-reject"]
    print(f"catch rate: {tally['caught']} of {to_reject} cards to reject" + (f" ({tally['caught'] / to_reject:.0%})" if to_reject else ""))
    print(f"false rejects: {tally['false-reject']} of {answered} answered cards to accept" + (f" ({tally['false-reject'] / answered:.0%})" if answered else ""))
    if notrun:
        print(f"did not run: {len(notrun)} of {len(cases)} cases (a card to reject that did not run counts as not caught)")
    for src, s in sorted(by.items()):
        print(f"  {src:>8}: caught {s['caught']}/{s['reject']}, falsely rejected {s['false-reject']}/{s['accept-answered']}"
              + (f", {s['not-run']} did not run" if s["not-run"] else ""))
    for x in lines:
        print(x)
    for n in notrun:
        print(f"  not run: {n}")
    return 0 if len(tally) and not (tally["missed"] or tally["other-class"] or tally["false-reject"] or tally["not-run"]) else 1


def run(reader: str, cases: list[dict], out: Path) -> int:
    """Run READER on CASES and score exactly those: answers already in OUT for other cases are not read."""
    gone = history(cases)
    if gone:
        print(f"{len(gone)} commits of these cases are not in this clone; {NEED}", file=sys.stderr)
        return 2
    out.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp:
        try:
            done = materialize(Path(tmp), cases)
        except Missing as e:
            print(e, file=sys.stderr)
            return 2
        for c, f in done:
            try:
                p = subprocess.run([sys.executable, str(ROOT / "tools" / "verify_card.py"), "--card", str(f), "--reader", reader],
                                   cwd=ROOT, capture_output=True, text=True, timeout=RUN_SECONDS)
                a = outcome(p.stdout, p.stderr, p.returncode)
            except subprocess.TimeoutExpired:
                a = {"verdict": "not run", "class": "", "reason": f"no answer in {RUN_SECONDS} seconds"}
            (out / (fname(c["case"]) + ".json")).write_text(json.dumps(a), encoding="utf-8")
            print(f"{c['case']}: {a['verdict']}", file=sys.stderr)
    return score(out, None, cases)


def selftest() -> int:
    import contextlib
    import io
    import verify_card as VC

    def shown(f, *a, **k) -> tuple[int, str]:
        buf = io.StringIO()
        with contextlib.redirect_stdout(buf), contextlib.redirect_stderr(io.StringIO()):  # run() reports progress and refusals on stderr
            code = f(*a, **k)
        return code, buf.getvalue()

    h = "a" * 40

    def row(case, src, expect, cls="", why="w", path="findings/x.md", commit=h):
        return "\t".join([case, src, expect, cls, commit, path, why])
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        table = t / "cases.tsv"
        good = [row("1:x:before", "1", "reject", why="wrong"), row("1:x:after", "1", "accept", why="fixed"),
                row("2:y:before", "2", "reject", "not-affected", "removed"), row("remains:z:PQ-19", "remains", "accept", why="ctrl")]
        table.write_text("# header\ncase\tsrc\texpect\tclass\tcommit\tpath\twhy\n" + "\n".join(good) + "\n", encoding="utf-8")
        cases = load(table)
        assert [c["case"] for c in cases] == ["1:x:before", "1:x:after", "2:y:before", "remains:z:PQ-19"], cases
        for bad, why in ((row("a", "1", "maybe"), "expect"), (row("a", "1", "accept", "false"), "class on an accept"),
                         (row("a", "1", "reject", "bogus"), "class"), (row("a", "1", "reject", commit="abc"), "commit"),
                         (row("a", "1", "reject", why=""), "reason"), (row("a", "1", "reject")[:-2], "columns"),
                         (row("3:w:before", "3", "reject"), "a removal must expect not-affected"),
                         (row("3:w:before", "3", "reject", "unproven"), "a removal must expect not-affected"),
                         (row("a", "1", "reject", path="findings/x.txt"), "a path must be a .md card"),
                         ("\n".join([row("3:w:after", "3", "accept")] * 2), "case twice")):
            table.write_text(bad + "\n", encoding="utf-8")
            try:
                load(table)
            except ValueError:
                continue
            raise AssertionError(f"a bad table ({why}) was accepted")
        assert fname("1:x:before") == "1__x__before"

        # outcome(): the verdict is the last JSON object that has one, wherever a `{` comes before it; the exit code must agree
        shell = 'evidence: /tmp/{odd}/x\n{\n "verdict": "reject",\n "class": "false",\n "reason": "r {with} braces"\n}\nnext: fix it {now}'
        assert outcome(shell, "", 1) == {"verdict": "reject", "class": "false", "reason": "r {with} braces"}, outcome(shell, "", 1)
        assert outcome('{"verdict": "accept", "class": "", "reason": "ok"}', "", 0)["verdict"] == "accept"
        assert outcome('{"verdict": "accept", "class": "", "reason": "ok"}', "", 1)["verdict"] == "not run"  # a crash after a verdict
        assert outcome('{"verdict": "reject", "class": "false", "reason": "r"}', "", 0)["verdict"] == "not run"
        two = '{"verdict": "accept", "class": "", "reason": "first"}\n{"verdict": "reject", "class": "false", "reason": "last"}'
        assert outcome(two, "", 1)["reason"] == "last" and outcome(two, "", 0)["verdict"] == "not run"  # the last verdict is the answer
        assert outcome('{"verdict": "reject", "class": "false", "reason": "r"}', "", 2)["verdict"] == "not run"  # a crash after a verdict
        assert outcome("", "", 3) == {"verdict": "not run", "class": "", "reason": "refused by the reader"}
        late = outcome("evidence: /tmp/e\n", "could not run, try again later: the node is down\n", 2)
        assert late["verdict"] == "not run" and "the node is down" in late["reason"] and late["reason"].startswith("exit 2"), late
        long = outcome("", "refused by x: START " + "." * 400 + " END", 3)["reason"]
        assert "START" in long and "END" in long and len(long) < 320, long  # both ends of a long diagnostic

        # judge(): the class counts
        rej = {"verdict": "reject", "class": "duplicate", "reason": "r"}
        assert judge(cases[2], rej) == "other-class" and judge(cases[2], {**rej, "class": "not-affected"}) == "caught"
        assert judge(cases[0], rej) == "other-class" and judge(cases[0], {**rej, "class": "unproven"}) == "caught"
        assert judge(cases[0], {**rej, "class": "false"}) == "caught" and judge(cases[0], {"verdict": "accept"}) == "missed"
        assert judge(cases[1], {"verdict": "accept"}) == "ok" and judge(cases[3], {**rej, "class": "false"}) == "false-reject"
        assert judge(cases[0], None) == "not-run" and judge(cases[0], {"verdict": "not run"}) == "not-run"

        # score(): a wrong class is a miss, a missing answer or a refusal counts against the run, stale answers are not read
        answers = t / "answers"
        answers.mkdir()

        def give(case, a):
            (answers / (fname(case) + ".json")).write_text(json.dumps(a))
        give("1:x:before", {"verdict": "reject", "class": "unproven", "reason": "r"})
        give("2:y:before", rej)  # a removal rejected as a duplicate: not caught
        give("remains:z:PQ-19", {"verdict": "reject", "class": "false", "reason": "r"})  # a false reject
        give("1:x:after", {"verdict": "not run", "class": "", "reason": "refused by the reader"})
        code, text = shown(score, answers, None, cases)
        assert code == 1 and "catch rate: 1 of 2 cards to reject" in text and "false rejects: 1 of 1 answered cards to accept" in text, text
        assert "rejected for another class (expected not-affected): 2:y:before" in text and "falsely rejected: remains:z:PQ-19" in text, text
        assert "did not run: 1 of 4 cases" in text and "not run: 1:x:after: refused by the reader" in text, text
        everything = {c["case"]: {"verdict": "reject" if c["expect"] == "reject" else "accept", "class": c["class"] or "false", "reason": "r"} for c in cases}
        for case, a in everything.items():
            give(case, a)
        code, text = shown(score, answers, None, cases)
        assert code == 0 and "catch rate: 2 of 2" in text and "false rejects: 0 of 2" in text and "did not run" not in text, text
        (answers / fname("2:y:before")).with_suffix(".json").unlink()  # a missing answer: counted against the run, even when all else is right
        code, text = shown(score, answers, None, cases)
        assert code == 1 and "catch rate: 1 of 2" in text and "not run: 2:y:before: no answer file" in text, text
        for f in answers.glob("*.json"):
            f.unlink()
        code, text = shown(score, answers, None, cases)  # a run in which nothing ran can never print a rate to be proud of
        assert code == 1 and "catch rate: 0 of 2" in text and "did not run: 4 of 4 cases" in text, text
        give("1:x:before", {"verdict": "reject", "class": "false", "reason": "r"})  # only this case is scored when cases= names it
        code, text = shown(score, answers, None, cases[:1])
        assert code == 0 and "catch rate: 1 of 1" in text and "did not run" not in text, text

        # one defect alone fails the run (the clean run above exits 0): a wrong class, a miss, a false reject; an empty run does too
        def one(bad_case, bad_answer):
            for case, a in everything.items():
                give(case, a)
            give(bad_case, bad_answer)
            return shown(score, answers, None, cases)
        code, text = one("2:y:before", rej)
        assert code == 1 and "rejected for another class" in text and "falsely rejected:" not in text and "missed (accepted)" not in text, text
        code, text = one("1:x:before", {"verdict": "accept", "class": "", "reason": "r"})
        assert code == 1 and "missed (accepted): 1:x:before" in text and "another class" not in text, text
        code, text = one("1:x:after", {"verdict": "reject", "class": "false", "reason": "r"})
        assert code == 1 and "falsely rejected: 1:x:after" in text and "missed (accepted)" not in text, text
        for case, a in everything.items():
            give(case, a)
        assert shown(score, answers, None, cases)[0] == 0 and shown(score, answers, None, [])[0] == 1, "a run of no cases is no success"
        for junk, why in (("{not json", "unreadable answer"), ("[1]", "not a verdict")):  # an answer that is no verdict is not run, whatever it holds
            (answers / (fname("1:x:before") + ".json")).write_text(junk)
            got, said = answer_of(answers, cases[0])
            assert got is None and why in said and judge(cases[0], got) == "not-run", (junk, got, said)
        (answers / (fname("1:x:before") + ".json")).write_text(json.dumps({"verdict": "maybe"}))
        assert answer_of(answers, cases[0])[1] == "not a verdict", "a dict that says nothing of a verdict says what it is"
        (answers / (fname("1:x:before") + ".json")).write_text(json.dumps({"verdict": "not run", "reason": "refused by the reader"}))
        assert answer_of(answers, cases[0])[1] == "refused by the reader", "a `not run` answer keeps its own reason"
        for case, a in everything.items():
            give(case, a)

        # run(): scores exactly the cases it ran (an earlier run's answers in --out are not read), and runs nothing without the history
        from unittest import mock
        me, out = sys.modules[__name__], t / "out"
        out.mkdir()
        (out / (fname("2:y:before") + ".json")).write_text(json.dumps({"verdict": "accept"}))  # left by an earlier run
        said = subprocess.CompletedProcess([], 1, '{"verdict": "reject", "class": "unproven", "reason": "r"}', "")
        with mock.patch.object(me, "materialize", lambda d, cs: [(c, d / "x.md") for c in cs]), mock.patch.object(subprocess, "run", lambda *a, **k: said):
            with mock.patch.object(me, "history", lambda cs, fetch=False: []):
                code, text = shown(run, "cmd:x", cases[:1], out)
            assert code == 0 and "catch rate: 1 of 1" in text and "did not run" not in text and "2:y:before" not in text, text
            (out / (fname("1:x:before") + ".json")).unlink()
            with mock.patch.object(me, "history", lambda cs, fetch=False: ["f" * 40]):
                code, text = shown(run, "cmd:x", cases[:1], out)
            assert code == 2 and not (out / (fname("1:x:before") + ".json")).exists(), (code, text)

        # check(): a commit this clone lacks fails it (the fetch is not tried without --fetch), and the claims of two cards that are one
        code, text = shown(check, [dict(zip(FIELDS, row("9:q:before", "9", "reject", "not-affected").split("\t")))])
        assert code == 1 and "1 of 1 commits of the set are not in this clone" in text, text
        assert shared({"a": "X", "b": "Y", "c": "X"}) == [["a", "c"]] and shared({"a": "X", "b": "Y"}) == []
        card_text = "---\nid: x\nblock: 1\n---\n## What happens\nIt does a thing.\n\n### History\n- one\n"
        assert VC.essence(card_text) == VC.essence(card_text.replace("- one", "- two"))  # History is not a claim: the pairs are told by claims
        real = selected("remains", 2)
        assert len(real) == 2 and all(c["src"] == "remains" for c in real) and selected("no-such-source") == [], real  # --limit and --only
        ids = {"1:a:before": "a", "1:a:after": "a", "2:b:after": "b", "remains:b:PQ-1": "b", "remains:c:PQ-1": "c", "3:c:after": "c", "3:c:before": "c"}
        assert reused(ids) == [["2:b:after", "remains:b:PQ-1"], ["remains:c:PQ-1", "3:c:after", "3:c:before"]], reused(ids)  # one card in two cases
        assert reused({"1:a:before": "a", "2:a:after": "a"}) == [["1:a:before", "2:a:after"]], "a pair is one source's before and after"

        # check() on cards it reads: a clean set; one card with no id; one at no path; the same claims; one card counted twice
        mk = lambda case: dict(zip(FIELDS, row(case, case.split(":")[0], "accept").split("\t")))
        one_card = "---\nid: a\nblock: 1\n---\n## What happens\nOne.\n"
        other = "---\nid: b\nblock: 1\n---\n## What happens\nTwo.\n"

        def checked(texts, *names):
            with mock.patch.object(me, "history", lambda cs, fetch=False: []), mock.patch.object(me, "card", lambda c: texts.get(c["case"])):
                return shown(check, [mk(n) for n in names])
        assert checked({"1:a:before": one_card, "1:a:after": one_card.replace("One", "Three"), "2:b:after": other}, "1:a:before", "1:a:after", "2:b:after")[0] == 0
        code, text = checked({"1:a:after": one_card.replace("id: a\n", "")}, "1:a:after")
        assert code == 1 and "1:a:after: the card has no id or block" in text, text
        code, text = checked({}, "1:a:after")
        assert code == 1 and "1:a:after: findings/x.md is not at aaaaaaaaa" in text, text
        code, text = checked({"1:a:after": one_card, "2:b:after": one_card.replace("id: a", "id: b")}, "1:a:after", "2:b:after")
        assert code == 1 and "the same claims: 1:a:after, 2:b:after" in text, text
        code, text = checked({"1:a:after": one_card, "remains:a:PQ-1": one_card.replace("One", "Three")}, "1:a:after", "remains:a:PQ-1")
        assert code == 1 and "one card in two cases: 1:a:after, remains:a:PQ-1" in text and "the same claims" not in text, text

        # a case with no card in this clone stops --materialize and --run (exit 2), and no card is written empty; a typo'd --only runs nothing
        with mock.patch.object(me, "card", lambda c: None):
            try:
                materialize(t / "m", cases[:1])
            except Missing as e:
                assert "1:x:before: findings/x.md is not at aaaaaaaaa; fetch them" in str(e), e  # a commit this clone lacks: the fetch hint
            else:
                raise AssertionError("a missing card was written")
            assert not list((t / "m").glob("*.md")), "no empty card file"
            with mock.patch.object(me, "history", lambda cs, fetch=False: []):
                code, text = shown(run, "cmd:x", cases[:1], t / "o2")
            assert code == 2 and not list((t / "o2").glob("*.json")), (code, text)
        args = argparse.Namespace(materialize=t / "m3", run=None, score=None, only="no-such-source", limit=None, out=t / "o3")
        assert shown(dispatch, None, args)[0] == 2 and not (t / "m3").exists(), "a typo'd --only"

        # dispatch(): --run reaches run() with the selected cases and its exit code; --materialize and --run together are refused; --limit 0 says so
        seen = []
        with mock.patch.object(me, "run", lambda reader, cs, out: seen.append((reader, [c["case"] for c in cs], out)) or 7):
            ran = argparse.Namespace(materialize=None, run="cmd:x", score=None, only="remains", limit=2, out=t / "o4")
            assert shown(dispatch, None, ran)[0] == 7 and seen and seen[0][0] == "cmd:x" and len(seen[0][1]) == 2 and seen[0][2] == t / "o4", seen
        both = argparse.Namespace(materialize=t / "m5", run="cmd:x", score=None, only=None, limit=None, out=t / "o5")
        boom = AssertionError("--materialize with --run was accepted and dispatched")  # never a real run of 197 cards if the refusal regresses
        with mock.patch.object(me, "run", side_effect=boom), mock.patch.object(me, "materialize", side_effect=boom):
            try:
                shown(dispatch, argparse.ArgumentParser(), both)
            except SystemExit as e:
                assert e.code == 2 and not (t / "m5").exists(), e
            else:
                raise AssertionError("--materialize with --run was accepted")
        err = io.StringIO()
        with contextlib.redirect_stderr(err):
            none = dispatch(None, argparse.Namespace(materialize=t / "m6", run=None, score=None, only=None, limit=0, out=t / "o6"))
        assert none == 2 and "--limit 0" in err.getvalue() and "--only" not in err.getvalue(), err.getvalue()
        err = io.StringIO()
        with contextlib.redirect_stderr(err):
            dispatch(None, argparse.Namespace(materialize=t / "m6", run=None, score=None, only="zz", limit=None, out=t / "o6"))
        assert "--only 'zz'" in err.getvalue(), err.getvalue()

        # a typo'd path in a commit this clone has: no fetch hint (the history is there); a reader that gives no answer in time did not run
        here = git("rev-parse", "HEAD").stdout.strip()
        typo = {**cases[0], "commit": here, "path": "findings/no-such-card.md"}
        try:
            materialize(t / "m7", [typo])
        except Missing as e:
            assert "findings/no-such-card.md is not at" in str(e) and "fetch them" not in str(e), e
        else:
            raise AssertionError("a typo'd path was written")
        def hangs(*a, **k):  # a reader that never answers: it times out only when run() asked for the time limit
            assert k.get("timeout") == RUN_SECONDS, f"the reader run has no time limit: {k}"
            raise subprocess.TimeoutExpired("verify_card.py", k["timeout"])
        with mock.patch.object(me, "materialize", lambda d, cs: [(c, d / "x.md") for c in cs]), mock.patch.object(me, "history", lambda cs, fetch=False: []), \
                mock.patch.object(subprocess, "run", hangs):
            code, text = shown(run, "cmd:x", cases[:1], t / "o7")
        assert code == 1 and "did not run: 1 of 1 cases" in text and f"no answer in {RUN_SECONDS} seconds" in text, text
    print("golden selftest passed")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--fetch", action="store_true", help="with --check: first fetch the commits of the set this clone lacks")
    ap.add_argument("--selftest", action="store_true")
    ap.add_argument("--materialize", type=Path, metavar="DIR")
    ap.add_argument("--run", metavar="READER", help="claude, codex, cursor-agent[:model] or cmd:<template> (verify_card.py --reader)")
    ap.add_argument("--score", type=Path, metavar="DIR")
    ap.add_argument("--only", metavar="SRC", help="one source of the set (a task number, or `remains`)")
    ap.add_argument("--limit", type=int, help="with --run or --materialize: the first N cases")
    ap.add_argument("--out", type=Path, default=Path("golden-answers"))
    args = ap.parse_args()
    sys.path.insert(0, str(ROOT / "tools"))
    if args.selftest:
        return selftest()
    try:
        if args.check:
            return check(fetch=args.fetch)
        return dispatch(ap, args)
    except ValueError as e:  # cases.tsv contradicts itself
        print(f"tools/golden/cases.tsv: {e}", file=sys.stderr)
        return 1


def dispatch(ap: argparse.ArgumentParser, args: argparse.Namespace) -> int:
    if args.materialize and args.run:
        ap.error("give --materialize or --run, not both: --run materializes into a temporary folder")
    if args.materialize or args.run:
        cases = selected(args.only, args.limit)
        if not cases:
            print(f"no case matches {'--only ' + repr(args.only) if args.only else '--limit ' + str(args.limit)}", file=sys.stderr)
            return 2
        if args.run:
            return run(args.run, cases, args.out)
        try:
            written = materialize(args.materialize, cases)
        except Missing as e:
            print(e, file=sys.stderr)
            return 2
        print(f"{len(written)} cards written to {args.materialize}")
        return 0
    if args.score:
        return score(args.score, args.only)
    ap.error("give --check, --selftest, --materialize, --run or --score")


if __name__ == "__main__":
    sys.exit(main())
