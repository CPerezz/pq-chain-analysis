# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml", "eth-abi", "pycryptodome"]
# ///
"""Merge an approved participant's pull request once its files are sound: the gate CI runs after the `check` job
(.github/workflows/gate.yml). No model judges here: whoever files a card has checked it first (SWARM.md, "Acceptance
rules"; tools/verify_card.py).

    uv run tools/gate.py PR [--dry]     check the pull request, then merge it or say why not (--dry: print, change nothing)
    uv run tools/gate.py --selftest     the merge rules on made-up pull requests

A pull request is merged when all of these hold; otherwise its comment says what does not, and the owner decides:
- it is open, not a draft, and not labeled `no-merge`;
- its author is listed in .github/swarm-workers on main;
- it changes only cards (findings/), the queue (triage/, review/state/, review/ledger/, review/added/, review/held/)
  and decompiled code (code/*.sol);
- it removes no card from findings/ without a new card for the same contract;
- every card it adds to findings/ comes from the queue: it replaces a triage entry that is on main, or its contract is
  a row of the study's queue (review/data/rows.jsonl.gz, review/added/); a discovery reaches findings/ only via triage/;
- every card and triage entry it adds or changes passes tools/verify.py on the archive node (its facts and checks
  re-read at its block); a check that could not run is tried 3 times, 5 minutes apart;
- main's tools/build.py passes on main as it is now with the pull request merged in (GitHub's test merge);
- the `check` and `site` jobs passed on its head commit.
Then it is approved and merged, and the site is published (pages.yml); check.yml runs on the new main. The pull
request's files are data: nothing from them runs. A comment `/verify` by its author or a maintainer runs the gate again.
"""

import argparse
import gzip
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import new_finding as nf  # noqa: E402
import verify  # noqa: E402
from verify_card import FLAKY, TRANSIENT, split  # noqa: E402

WORK = Path(os.environ.get("RUNNER_TEMP") or tempfile.gettempdir()) / "pq-gate"
# what a pull request may change and still merge without the owner: cards, the queue, decompiled code
ALLOWED = re.compile(r"^(findings/[^/]+\.md|triage/[^/]+\.md|code/[^/]+\.sol|review/(state|ledger)/[^/]+\.tsv|review/added/[^/]+\.jsonl"
                     r"|review/held/.+)$")
TRIES, PAUSE = 3, 300  # a node or a site that does not answer: 3 tries, 5 minutes apart
NODE = "127.0.0.1:8545"  # the archive node, through gate.yml's SSH forward
MAINTAINERS = [m for m in os.environ.get("MAINTAINERS", "").split(",") if m]
MARK = "<!-- pq-gate -->"


def gh(*args: str, body: dict | None = None) -> str:
    return subprocess.run(["gh", *args] + (["--input", "-"] if body is not None else []), check=True, capture_output=True,
                          text=True, input=json.dumps(body) if body is not None else None).stdout


def gh_list(path: str, jq: str) -> list:
    """Every item of a paginated list, through a jq projection."""
    return [json.loads(x) for x in gh("api", path, "--paginate", "--jq", f".[] | {jq} | @json").splitlines() if x]


def git(*args: str) -> str:
    return subprocess.run(["git", "-C", str(ROOT), *args], check=True, capture_output=True, text=True).stdout


def workers(text: str) -> set[str]:
    """The logins of .github/swarm-workers, lowercased: one per line, `#` starts a comment."""
    return {re.sub(r"#.*", "", x).strip().lower() for x in text.splitlines()} - {""}


def address(text: str) -> str:
    return str((split(text)[0].get("contract") or {}).get("address") or "").lower()


def queue(extra: list[str]) -> set[str]:
    """The addresses of the study's queue: the rows of review/data/rows.jsonl.gz and those added in review on main
    (review/added.jsonl and each lane's review/added/), with EXTRA, the added-row files as the pull request leaves them."""
    texts = [gzip.decompress((ROOT / "review/data/rows.jsonl.gz").read_bytes()).decode()]
    texts += [p.read_text(encoding="utf-8") for p in [ROOT / "review/added.jsonl", *sorted(ROOT.glob("review/added/*.jsonl"))] if p.exists()]
    texts += extra
    return {json.loads(x)["address"].lower() for t in texts for x in t.splitlines() if x.strip()}


def blockers(author: str, draft: bool, labels: set[str], files: list[dict], new: dict[str, str], old: dict[str, str],
             allowed: set[str], rows: set[str]) -> list[str]:
    """Why the gate must not merge, from the pull request's files alone. FILES as GitHub lists them (status, filename,
    previous_filename); NEW: path -> text as the pull request leaves it, for every card and triage entry it adds or
    changes; OLD: path -> text on main, for every card and triage entry it removes, renames or changes; ROWS: the
    addresses of the study's queue (queue())."""
    why = []
    if draft:
        why.append("it is a draft")
    if "no-merge" in labels:
        why.append("it is labeled `no-merge`")
    if author.lower() not in allowed:
        why.append(f"@{author} is not in `.github/swarm-workers` (SWARM.md, \"Joining\")")
    outside = sorted({p for f in files for p in (f["filename"], f.get("previous_filename")) if p and not ALLOWED.match(p)})
    if outside:
        why.append("it changes files only the owner merges: " + ", ".join(f"`{p}`" for p in outside[:10]) + (" and more" if len(outside) > 10 else ""))
    cards = {p: t for p, t in new.items() if p.startswith("findings/")}
    kept = {address(t) for t in cards.values()}
    gone = {f.get("previous_filename") or f["filename"] for f in files if f["status"] in ("removed", "renamed")}
    orphans = sorted(p for p in gone if p.startswith("findings/") and address(old.get(p, "")) not in kept)
    if orphans:
        why.append("it removes cards with no new card for their contract: " + ", ".join(f"`{p}`" for p in orphans[:10]))
    from_triage = {Path(p).stem for p in gone if p.startswith("triage/") and p in old}
    direct = sorted(p for p, t in cards.items() if p not in old and Path(p).stem not in from_triage and address(t) not in rows)
    if direct:
        why.append("a card enters findings/ only from the queue (a triage entry already on main, or a row of review/): "
                   + ", ".join(f"`{p}`" for p in direct[:10]))
    return why


def forward() -> None:
    """Open the SSH forward to the archive node through devops' Warpgate bastion (gate.yml leaves the key in
    NODE_SSH_KEY_FILE); a no-op when open. Only that key is offered: failed logins can lock the bastion's CI user."""
    if os.environ.get("NODE_SSH_KEY_FILE"):
        subprocess.run(["ssh", "-i", os.environ["NODE_SSH_KEY_FILE"], "-o", "IdentitiesOnly=yes", "-o", "BatchMode=yes",
                        "-o", "ExitOnForwardFailure=yes", "-o", "ServerAliveInterval=30", "-f", "-N", "-L",
                        f"{NODE}:127.0.0.1:8545", os.environ["NODE_SSH"]],
                       capture_output=True, timeout=60)


def health(blocks: list[int], address_: str) -> str | None:
    """None when the node is mainnet, synced, past every file's block and keeps state at the oldest; else what failed."""
    try:
        if nf.rpc("eth_chainId", []) != "0x1":
            return "the node is not on mainnet"
        if nf.rpc("eth_syncing", []) is not False:
            return "the node is syncing"
        head = int(nf.rpc("eth_blockNumber", []), 16)
        if head < max(blocks):
            return f"the node is at block {head:,}, behind block {max(blocks):,}"
        nf.rpc("eth_getBalance", [address_, hex(min(blocks))])
    except BaseException as e:  # new_finding.rpc exits on a node it cannot reach
        return f"{type(e).__name__}: {str(e)[:200]}"
    return None


def facts(new: dict[str, str]) -> dict[str, str]:
    """Path -> why, for every card and triage entry whose facts or checks the node contradicts, or that could still not
    be checked after TRIES tries (the reason then starts with "not checked")."""
    folder = WORK / "files"
    shutil.rmtree(folder, ignore_errors=True)
    folder.mkdir(parents=True)
    ctx = {"value": False, "names": True, "no_facts": False, "sources": WORK / "sources", "replays": {}}
    out = {}
    for path, text in sorted(new.items()):
        f = folder / Path(path).name
        f.write_text(text, encoding="utf-8")
        for attempt in range(TRIES):
            rows = verify.verify_file(f, ctx)
            fails = [f"{w}: {x}" for w, s, x in rows if s == verify.FAIL]
            stuck = [x for x in fails if TRANSIENT.search(x.split(": ", 1)[1]) or x.split(": ", 1)[0] in FLAKY]
            if not stuck or attempt + 1 == TRIES:
                break
            print(f"{path}: {stuck[0]}; trying again in {PAUSE // 60} minutes", flush=True)
            time.sleep(PAUSE)
            forward()
        if stuck:
            out[path] = f"not checked after {TRIES} tries, {PAUSE // 60} minutes apart: {stuck[0]}"
        elif fails:
            out[path] = fails[0]
    return out


def merged(repo: str, n: int, head: str) -> tuple[str | None, list[str]]:
    """(why not, problems): what main's tools/build.py finds in GitHub's test merge of the pull request into main as it
    is now. `why not` when GitHub has no such merge: it conflicts, or main moved and the merge is not ready yet."""
    for _ in range(20):
        pr = json.loads(gh("api", f"repos/{repo}/pulls/{n}"))
        main = gh("api", f"repos/{repo}/branches/main", "--jq", ".commit.sha").strip()
        if pr["mergeable"] is False:
            return "it conflicts with main", []
        if pr["mergeable"] and pr["head"]["sha"] == head and pr.get("merge_commit_sha"):
            git("fetch", "--quiet", "--no-tags", "--depth", "1", "origin", f"refs/pull/{n}/merge")
            sha = git("rev-parse", "FETCH_HEAD").strip()
            parents = re.findall(r"^parent (\w+)$", git("cat-file", "-p", sha), re.M)
            if parents[:1] == [main]:
                break
        time.sleep(15)
    else:
        return "GitHub has no merge of it into the current main yet: comment `/verify` in a few minutes", []
    tree = WORK / "tree"
    shutil.rmtree(tree, ignore_errors=True)
    tree.mkdir(parents=True)
    tar = subprocess.run(["git", "-C", str(ROOT), "archive", sha, "findings", "triage", "studies", "code", "patterns.md", "templates"],
                         check=True, capture_output=True).stdout
    subprocess.run(["tar", "-x", "-C", str(tree)], input=tar, check=True)
    shutil.copytree(ROOT / "tools", tree / "tools")
    r = subprocess.run([sys.executable, str(tree / "tools" / "build.py")], cwd=tree, capture_output=True, text=True, timeout=1200)
    return None, ([x for x in r.stdout.splitlines() if ": " in x] or [r.stdout.strip()[-300:] or r.stderr.strip()[-300:]]) if r.returncode else []


def wait_checks(repo: str, head: str, names=("check", "site"), minutes: int = 90) -> str | None:
    """None once each required job has passed on the head commit, else what is wrong."""
    for _ in range(minutes * 2):
        out = gh("api", f"repos/{repo}/commits/{head}/check-runs", "--paginate", "--jq", ".check_runs[] | [.name, .status, .conclusion] | @json")
        runs = [json.loads(x) for x in out.splitlines() if x]
        if all(any(nm == x and c == "success" for nm, _, c in runs) for x in names):
            return None
        bad = [x for x in names if any(nm == x for nm, _, _ in runs) and all(nm != x or (st == "completed" and c != "success") for nm, st, c in runs)]
        if bad:
            return f"the {', '.join(bad)} job failed"
        time.sleep(30)
    return f"the {', '.join(names)} jobs did not finish within {minutes} minutes"


def run(n: int, dry: bool) -> int:
    repo = os.environ.get("GITHUB_REPOSITORY") or gh("repo", "view", "--json", "nameWithOwner", "-q", ".nameWithOwner").strip()
    pr = json.loads(gh("api", f"repos/{repo}/pulls/{n}"))
    author, head = pr["user"]["login"], pr["head"]["sha"]
    said, by = os.environ.get("COMMENT", "").split(), os.environ.get("COMMENT_BY", "")
    if said and not (said[0] == "/verify" and (by == author or by in MAINTAINERS)):
        return 0
    if pr["state"] != "open":
        return 0
    if said and os.environ.get("COMMENT_ID"):
        subprocess.run(["gh", "api", "-X", "POST", f"repos/{repo}/issues/comments/{os.environ['COMMENT_ID']}/reactions",
                        "-f", "content=eyes"], capture_output=True)
    files = gh_list(f"repos/{repo}/pulls/{n}/files", "{status, filename, previous_filename}")
    git("fetch", "--quiet", "--no-tags", "--depth", "1", "origin", f"pull/{n}/head")
    show = lambda ref, p: git("show", f"{ref}:{p}")
    new, old = {}, {}
    for f in files:
        path, prev = f["filename"], f.get("previous_filename")
        for p in (prev, path) if f["status"] in ("removed", "renamed", "modified") else ():
            if p and p.startswith(("findings/", "triage/")):
                try:
                    old[p] = show("HEAD", p)
                except subprocess.CalledProcessError:
                    pass
        if f["status"] != "removed" and path.startswith(("findings/", "triage/")) and path.endswith(".md"):
            new[path] = show("FETCH_HEAD", path)
    added = [show("FETCH_HEAD", f["filename"]) for f in files if f["status"] != "removed" and f["filename"].startswith("review/added/")]
    labels = {x["name"] for x in pr.get("labels") or []}
    why = blockers(author, pr["draft"], labels, files, new, old, workers((ROOT / ".github" / "swarm-workers").read_text(encoding="utf-8")),
                   queue(added))
    if not why:
        late = wait_checks(repo, head)  # gate.yml starts when the check workflow ends: both jobs have a result by then
        why += [late] if late else []
    if not why and new:
        blocks = [b for b in (split(t)[0].get("block") for t in new.values()) if isinstance(b, int)] or [0]
        for attempt in range(TRIES):
            forward()
            down = health(blocks, address(next(iter(new.values()))) or "0x" + "0" * 40)
            if not down or attempt + 1 == TRIES:
                break
            time.sleep(PAUSE)
        if down:
            why.append(f"the archive node did not answer ({TRIES} tries, {PAUSE // 60} minutes apart): {down}; comment `/verify` once it is back")
        else:
            why += [f"`{p}`: {x}" for p, x in sorted(facts(new).items())]
    if not why:
        conflict, problems = merged(repo, n, head)
        why += [conflict] if conflict else [f"tools/build.py on main with this merged in: {x[:300]}" for x in problems[:10]]
    checked = f"{len(new)} card{'s' if len(new) != 1 else ''} or triage entr{'ies' if len(new) != 1 else 'y'}"
    body = (f"{MARK}\n**Gate:** {checked}: every fact and check holds on the node, and tools/build.py passes on main with this "
            "merged in. Merging." if not why else
            "\n".join([MARK, "**Gate:** not merged.", ""] + [f"- {x}" for x in why] +
                      ["", "Fix it and push, or comment `/verify` to run the gate again. What the gate cannot merge waits for the owner."]))
    if dry:
        print(body)
        return 0
    ids = [c["id"] for c in gh_list(f"repos/{repo}/issues/{n}/comments", "{id, login: .user.login, body}")
           if c["login"] == "github-actions[bot]" and MARK in c["body"]][:1]

    def post(text: str) -> None:  # one comment of the gate per pull request, updated on every run
        if ids:
            gh("api", "-X", "PATCH", f"repos/{repo}/issues/comments/{ids[0]}", body={"body": text})
        else:
            ids.append(json.loads(gh("api", "-X", "POST", f"repos/{repo}/issues/{n}/comments", body={"body": text}))["id"])

    post(body)
    gh("api", "-X", "POST", f"repos/{repo}/statuses/{head}", body={"state": "failure" if why else "success", "context": "gate",
                                                                    "description": (why[0] if why else "merging")[:140]})
    if why:
        return 0
    gh("pr", "review", str(n), "-R", repo, "--approve", "--body", "The gate's checks hold: see its comment.")
    try:
        gh("pr", "merge", str(n), "-R", repo, "--merge", "--match-head-commit", head)
    except subprocess.CalledProcessError as e:
        post(f"{MARK}\n**Gate:** every check holds, but GitHub refused the merge: {e.stderr.strip()[:300]}. "
             "Comment `/verify` to try again.")
        return 1
    for wf in ("pages.yml", "check.yml"):  # a merge by the workflow's token starts no workflow
        gh("workflow", "run", wf, "-R", repo, "--ref", "main")
    return 0


def selftest() -> int:
    """The merge rules (blockers) on made-up pull requests."""
    card = (ROOT / "templates/examples/findings/etherdelta-8d12a197-order-signature.md").read_text(encoding="utf-8")
    row = "0x8d12a197cb00d4747a1fe03395095ce2a5cc6819"  # the example card's contract, a row of the queue here
    other = card.replace(row, "0x" + "1" * 40)  # a card of a study, for a contract that is no row
    alone = other.replace("\nstudy: top-callers-classification\n", "\nstudy:\n")  # a discovery
    ok = {"someone"}
    f = lambda status, path, prev=None: {"status": status, "filename": path, "previous_filename": prev}
    cases = [
        ("a lane's filing", [f("added", "findings/a.md"), f("modified", "review/state/reader-10.tsv"), f("modified", "review/ledger/reader-10.tsv")],
         {"findings/a.md": card}, {}, None),
        ("an author not in the list", [f("added", "findings/a.md")], {"findings/a.md": card}, {}, "not in `.github/swarm-workers`"),
        ("a change of the tools", [f("modified", "tools/build.py")], {}, {}, "only the owner merges"),
        ("a change of patterns.md", [f("modified", "patterns.md"), f("added", "triage/x.md")], {"triage/x.md": alone}, {}, "only the owner merges"),
        ("the allowlist itself", [f("modified", ".github/swarm-workers")], {}, {}, "only the owner merges"),
        ("the lanes", [f("modified", "review/lanes.tsv")], {}, {}, "only the owner merges"),
        ("a discovery filed in the queue", [f("added", "triage/x.md")], {"triage/x.md": alone}, {}, None),
        ("a discovery moved from the queue", [f("renamed", "findings/x.md", "triage/x.md")], {"findings/x.md": alone}, {"triage/x.md": alone}, None),
        ("a discovery moved and rewritten", [f("removed", "triage/x.md"), f("added", "findings/x.md")],
         {"findings/x.md": alone}, {"triage/x.md": alone}, None),
        ("a discovery straight into findings/", [f("added", "findings/x.md")], {"findings/x.md": alone}, {}, "only from the queue"),
        ("a study's card for a contract that is no row", [f("added", "findings/y.md")], {"findings/y.md": other}, {}, "only from the queue"),
        ("a discovery from a triage entry not on main", [f("added", "triage/x.md"), f("added", "findings/x.md")],
         {"triage/x.md": alone, "findings/x.md": alone}, {}, "only from the queue"),
        ("a card removed, its contract left without one", [f("removed", "findings/a.md")], {}, {"findings/a.md": card}, "removes cards"),
        ("a card replaced by one for the same contract", [f("removed", "findings/a.md"), f("added", "findings/b.md")],
         {"findings/b.md": card}, {"findings/a.md": card}, None),
        ("a card replaced by one for another contract", [f("removed", "findings/a.md"), f("added", "findings/b.md")],
         {"findings/b.md": other}, {"findings/a.md": card}, "removes cards"),
        ("decompiled code and a held row's work", [f("added", "code/abc.sol"), f("added", "review/held/0xab-x/out/draft.json")], {}, {}, None),
    ]
    wrong = []
    for name, files, new, old, expect in cases:
        why = blockers("someone" if "not in the list" not in name else "stranger", False, set(), files, new, old, ok, {row})
        if (expect is None and why) or (expect is not None and not any(expect in w for w in why)):
            wrong.append(f"{name}: {why}")
    if not blockers("someone", True, set(), [], {}, {}, ok, set()) or not blockers("someone", False, {"no-merge"}, [], {}, {}, ok, set()):
        wrong.append("a draft or a no-merge pull request is not stopped")
    if workers("# who\nAlice  # first\n\nbob\n") != {"alice", "bob"}:
        wrong.append("workers() misreads the list")
    first = json.loads(gzip.decompress((ROOT / "review/data/rows.jsonl.gz").read_bytes()).split(b"\n", 1)[0])["address"]
    if first not in queue([]) or "0x" + "1" * 40 in queue([]) or "0x" + "2" * 40 not in queue(['{"address": "0x' + "2" * 40 + '"}']):
        wrong.append("queue() misreads the study's rows")
    print("\n".join(wrong) if wrong else "selftest passed")
    return 1 if wrong else 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("pr", nargs="?", type=int)
    ap.add_argument("--dry", action="store_true")
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()
    if args.selftest:
        return selftest()
    if args.pr is None:
        ap.error("give a pull request number, or --selftest")
    return run(args.pr, args.dry)


if __name__ == "__main__":
    sys.exit(main())
