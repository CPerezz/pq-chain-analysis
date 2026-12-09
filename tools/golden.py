# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml", "eth-abi", "pycryptodome"]
# ///
"""The golden set for tools/verify_card.py: cards a reader must reject, and cards it must not, with the right verdict of each.
    uv run tools/golden.py --check                       offline: the table parses and each card is where it says (CI runs this)
    uv run tools/golden.py --selftest                    offline: the scoring and the parsing (CI runs this)
    uv run tools/golden.py --materialize DIR [--only SRC]   write each case's card to DIR/<case>.md, for any reader
    uv run tools/golden.py --run READER [--only SRC] [--limit N] [--out DIR]
                                                         run `verify_card.py --card FILE --reader READER` on each case (an
                                                         archive node in ETH_RPC_URL) and print the catch rate and every miss
    uv run tools/golden.py --score DIR [--only SRC]      score answers a reader gave elsewhere: DIR/<case>.json holds
                                                         {"verdict", "class", "reason"} as `verify_card.py --answer` takes it

tools/golden/cases.tsv is the set; tools/golden/README.md says how it was drawn and when to run it. A case names a commit and a
path: the card is read from git (`git show COMMIT:PATH`), so the set holds no copy of a card. A `before` case is a card as a
recorded check let it in (the parent of the merge that corrected it): expected reject. An `after` case is the corrected card:
expected accept. A `remains` case is a card that must not be rejected for what its pattern says remains (#567, #591).
The catch rate is the rejects among the cases that expect one; a false reject is a reject of a case that expects an accept.
"""
import argparse
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CASES = ROOT / "tools" / "golden" / "cases.tsv"
CLASSES = {"false", "unproven", "not-affected", "duplicate", "sensitive"}
EXPECT = {"accept", "reject"}
FIELDS = ("case", "src", "expect", "class", "commit", "path", "why")


def git(*args: str) -> subprocess.CompletedProcess:
    return subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True)


def load(path: Path | None = None) -> list[dict]:
    """The cases of PATH: a dict per line; ValueError on a line that is not one."""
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
    return out


def fname(case: str) -> str:
    return case.replace(":", "__")


def card(c: dict) -> str | None:
    """The card of case C from git, or None when its commit is not in this clone (a shallow one)."""
    p = git("show", f"{c['commit']}:{c['path']}")
    return p.stdout if p.returncode == 0 else None


def check() -> int:
    """Offline: the table parses; each card is in git when its commit is, parses, and each before/after pair differs in claims."""
    import verify_card as VC
    cases = load()
    absent, bad, texts = 0, [], {}
    for c in cases:
        if git("cat-file", "-e", f"{c['commit']}^{{commit}}").returncode != 0:
            absent += 1
            continue
        t = card(c)
        if t is None:
            bad.append(f"{c['case']}: {c['path']} is not at {c['commit'][:9]}")
            continue
        head = VC.split(t)[0]
        if not head.get("id") or not head.get("block"):
            bad.append(f"{c['case']}: the card has no id or block")
        texts[c["case"]] = t
    for case, t in texts.items():
        if case.endswith(":before") and case[:-7] + ":after" in texts and VC.essence(t) == VC.essence(texts[case[:-7] + ":after"]):
            bad.append(f"{case}: its claims equal the corrected card's")
    n = summary(cases)
    print(f"{len(cases)} cases ({n}); {len(cases) - absent} with their commit in this clone" + (f", {absent} not (a shallow clone: fetch the history to check them)" if absent else ""))
    for b in bad:
        print("  " + b)
    return 1 if bad else 0


def summary(cases: list[dict]) -> str:
    rej, acc = sum(c["expect"] == "reject" for c in cases), sum(c["expect"] == "accept" for c in cases)
    return f"{rej} to reject, {acc} to accept; {len({c['src'] for c in cases})} sources"


def materialize(dest: Path, only: str | None = None) -> list[tuple[dict, Path]]:
    dest.mkdir(parents=True, exist_ok=True)
    out = []
    for c in load():
        if only and c["src"] != only:
            continue
        t = card(c)
        if t is None:
            print(f"skipped {c['case']}: commit {c['commit'][:9]} is not in this clone", file=sys.stderr)
            continue
        f = dest / (fname(c["case"]) + ".md")
        f.write_text(t, encoding="utf-8")
        out.append((c, f))
    return out


def outcome(stdout: str, code: int) -> dict:
    """A reader run's answer from `verify_card.py --card`'s output and exit code: 0 accept, 1 reject, 3 refused, else not run."""
    i = stdout.find("{")
    if code in (0, 1) and i >= 0:
        try:
            v, _ = json.JSONDecoder().raw_decode(stdout[i:])
            if v.get("verdict") in EXPECT:
                return {"verdict": v["verdict"], "class": v.get("class") or "", "reason": v.get("reason") or ""}
        except json.JSONDecodeError:
            pass
    return {"verdict": "not run", "class": "", "reason": "refused by the reader" if code == 3 else f"exit {code}: {stdout.strip()[-160:]}"}


def run(reader: str, only: str | None, limit: int | None, out: Path) -> int:
    with tempfile.TemporaryDirectory() as tmp:
        done = materialize(Path(tmp), only)
        out.mkdir(parents=True, exist_ok=True)
        for c, f in done[:limit]:
            p = subprocess.run([sys.executable, str(ROOT / "tools" / "verify_card.py"), "--card", str(f), "--reader", reader],
                               cwd=ROOT, capture_output=True, text=True)
            (out / (fname(c["case"]) + ".json")).write_text(json.dumps(outcome(p.stdout, p.returncode)), encoding="utf-8")
            print(f"{c['case']}: {outcome(p.stdout, p.returncode)['verdict']}", file=sys.stderr)
    return score(out, only)


def score(dir_: Path, only: str | None = None) -> int:
    """Print the catch rate, the false rejects and every miss of the answers in DIR_; 1 when one case was missed."""
    rows = {"reject": [0, 0], "accept": [0, 0]}  # expected -> [rejected by the reader, scored]
    by, misses, notrun = {}, [], []
    for c in load():
        if only and c["src"] != only:
            continue
        f = dir_ / (fname(c["case"]) + ".json")
        if not f.exists():
            continue
        a = json.loads(f.read_text(encoding="utf-8"))
        if a.get("verdict") not in EXPECT:
            notrun.append(f"{c['case']}: {a.get('reason', '')[:120]}")
            continue
        got_reject = a["verdict"] == "reject"
        rows[c["expect"]][1] += 1
        rows[c["expect"]][0] += got_reject
        s = by.setdefault(c["src"], {"reject": [0, 0], "accept": [0, 0]})
        s[c["expect"]][1] += 1
        s[c["expect"]][0] += got_reject
        if got_reject != (c["expect"] == "reject"):
            misses.append((c, a))
    caught, total = rows["reject"]
    fr, accepts = rows["accept"]
    print(f"catch rate: {caught} of {total} cards to reject" + (f" ({caught / total:.0%})" if total else ""))
    print(f"false rejects: {fr} of {accepts} cards to accept" + (f" ({fr / accepts:.0%})" if accepts else ""))
    for src, s in sorted(by.items()):
        print(f"  {src:>8}: caught {s['reject'][0]}/{s['reject'][1]}, falsely rejected {s['accept'][0]}/{s['accept'][1]}")
    for c, a in misses:
        what = "missed (accepted)" if c["expect"] == "reject" else "falsely rejected"
        print(f"  {what}: {c['case']}: {c['why'][:110]}" + (f" | the reader: {a.get('class', '')} {a.get('reason', '')[:110]}" if a["verdict"] == "reject" else ""))
    for n in notrun:
        print(f"  not run: {n}")
    return 1 if misses else 0


def selftest() -> int:
    import verify_card as VC  # noqa: F401  (the check's import, so a broken import shows here)
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        table = t / "cases.tsv"
        h = "a" * 40
        table.write_text("# header\ncase\tsrc\texpect\tclass\tcommit\tpath\twhy\n"
                         f"1:x:before\t1\treject\t\t{h}\tfindings/x.md\twrong\n1:x:after\t1\taccept\t\t{h}\tfindings/x.md\tfixed\n"
                         f"2:y:before\t2\treject\tnot-affected\t{h}\tfindings/y.md\tremoved\nremains:z:PQ-19\tremains\taccept\t\t{h}\tfindings/z.md\tctrl\n",
                         encoding="utf-8")
        got = load(table)
        assert [c["case"] for c in got] == ["1:x:before", "1:x:after", "2:y:before", "remains:z:PQ-19"], got
        for bad, why in ((f"a\t1\tmaybe\t\t{h}\tf.md\twhy", "expect"), (f"a\t1\taccept\tfalse\t{h}\tf.md\twhy", "class"),
                         (f"a\t1\treject\tbogus\t{h}\tf.md\twhy", "class"), ("a\t1\treject\t\tabc\tf.md\twhy", "commit"), (f"a\t1\treject\t\t{h}\tf.md\t", "reason"),
                         (f"a\t1\treject\t\t{h}\tf.md", "columns")):
            table.write_text(bad + "\n", encoding="utf-8")
            try:
                load(table)
            except ValueError:
                continue
            raise AssertionError(f"a bad line ({why}) was accepted")
        assert fname("1:x:before") == "1__x__before"
        assert outcome('evidence: /tmp/e\n{\n "verdict": "reject",\n "class": "false",\n "reason": "r"\n}\nnext: fix it', 1) == {"verdict": "reject", "class": "false", "reason": "r"}
        assert outcome('{"verdict": "accept", "class": "", "reason": "ok"}', 0)["verdict"] == "accept"
        assert outcome("", 3)["verdict"] == "not run" and outcome("boom", 2)["verdict"] == "not run"
        # scoring: a reader that rejects 1:x:before and accepts 2:y:before (a miss) and 1:x:after (right) and rejects the control (a false reject)
        table.write_text(f"1:x:before\t1\treject\t\t{h}\tfindings/x.md\twrong\n1:x:after\t1\taccept\t\t{h}\tfindings/x.md\tfixed\n"
                         f"2:y:before\t2\treject\tnot-affected\t{h}\tfindings/y.md\tremoved\nremains:z:PQ-19\tremains\taccept\t\t{h}\tfindings/z.md\tctrl\n", encoding="utf-8")
        answers = t / "answers"
        answers.mkdir()
        for case, v in (("1:x:before", "reject"), ("1:x:after", "accept"), ("2:y:before", "accept"), ("remains:z:PQ-19", "reject")):
            (answers / (fname(case) + ".json")).write_text(json.dumps({"verdict": v, "class": "false" if v == "reject" else "", "reason": "r"}))
        global CASES
        saved, CASES = CASES, table
        try:
            import contextlib
            import io
            buf = io.StringIO()
            with contextlib.redirect_stdout(buf):
                code = score(answers)
            text = buf.getvalue()
        finally:
            CASES = saved
        assert code == 1 and "catch rate: 1 of 2" in text and "false rejects: 1 of 2" in text, text
        assert "missed (accepted): 2:y:before" in text and "falsely rejected: remains:z:PQ-19" in text, text
    print("golden selftest passed")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--selftest", action="store_true")
    ap.add_argument("--materialize", type=Path, metavar="DIR")
    ap.add_argument("--run", metavar="READER", help="claude, codex, cursor-agent[:model] or cmd:<template> (verify_card.py --reader)")
    ap.add_argument("--score", type=Path, metavar="DIR")
    ap.add_argument("--only", metavar="SRC", help="one source of the set (a task number, or `remains`)")
    ap.add_argument("--limit", type=int)
    ap.add_argument("--out", type=Path, default=Path("golden-answers"))
    args = ap.parse_args()
    sys.path.insert(0, str(ROOT / "tools"))
    if args.selftest:
        return selftest()
    if args.check:
        return check()
    if args.materialize:
        print(f"{len(materialize(args.materialize, args.only))} cards written to {args.materialize}")
        return 0
    if args.run:
        return run(args.run, args.only, args.limit, args.out)
    if args.score:
        return score(args.score, args.only)
    ap.error("give --check, --selftest, --materialize, --run or --score")


if __name__ == "__main__":
    sys.exit(main())
