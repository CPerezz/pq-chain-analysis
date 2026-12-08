# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml", "eth-abi", "pycryptodome"]
# ///
"""What the lead looks at on every round, and what the swarm keeps getting wrong (LEAD.md).

    uv run tools/lead.py [--days 2]                 the report: who waits for the lead or an owner, main, the gate's
                                                    answers by kind, how fast pull requests merge, the lanes and their
                                                    pace, cards changed after they were filed, the teams cards newly
                                                    name, and what is due
    uv run tools/lead.py --post                     the lead, every round: the same, also kept in one issue labeled
                                                    swarm:health for the owners, with a comment when something new is due
    uv run tools/lead.py --sample 20 --seed 7 [--days 7]   cards the gate merged, drawn evenly across their authors,
                                                    for a second reading by someone else (LEAD.md, "Audit")
    uv run tools/lead.py --selftest

Reads GitHub through `gh` (pull requests, the gate's comments, tasks, workflow runs held for approval) and the checkout
(the queue's files, the history of findings/). It changes nothing but the health issue with --post. The lead runs
it, not CI: what it shows needs someone who acts on it. A mistake that shows up here twice is not answered twice: it
becomes a check, a rule or a lesson (LEAD.md, "The correction loop").
"""

import argparse
import collections
import datetime as dt
import json
import os
import random
import re
import statistics
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(ROOT / "tools"))
import gate  # noqa: E402
from review import rows as R  # noqa: E402

LEASE_DAYS, READY_TARGET, READY_DUE_BELOW = 3, 10, 8  # SWARM.md: "Lease: three days"; "about ten tasks ready" (#211: due only below 8)
REPEATS, PEOPLE = 3, 2  # the same refusal this many times, by this many authors: the rule is unclear, not the authors
MIN_SETTLED, KEPT_SHARE, QUESTION_SHARE = 20, 0.6, 0.3  # a lane worth a look: far from the review's base rates (LESSONS.md: 24 % kept)
BENIGN = {"moved", "main-moved", "draft", "no-merge"}  # answers that are no mistake of the author
INFRA = {"node-down", "not-checked", "merge-refused"}  # the project's side: the lead fixes it or tells an owner
ROUNDS, SLOW_HOURS = 2, 24  # merges that take this many refusals, or this many hours, at the median: a process to improve
HEALTH, DUE = "swarm:health", re.compile(r"<!-- due: (.*?) -->")


def answers(comments: list[dict]) -> list[dict]:
    """The gate's answers among COMMENTS ({issue, login, at, body}): {issue, at, merged, kinds}."""
    out = []
    for c in comments:
        if c["login"] == "github-actions[bot]" and gate.MARK in c["body"]:
            out.append({"issue": c["issue"], "at": c["at"], "merged": "**Gate:** merged" in c["body"],
                        "kinds": [gate.kind(x[2:]) for x in c["body"].splitlines() if x.startswith("- ")]})
    return out


def repeated(refusals: list[tuple[str, str]]) -> list[str]:
    """What is due from (author, kind) pairs, one per refusal: a kind many authors hit asks for a rule or a check; an
    author who hits one kind again and again asks for a word on their task."""
    by_kind, by_author = collections.defaultdict(list), collections.Counter()
    for author, k in refusals:
        if k not in BENIGN:
            by_kind[k].append(author)
            by_author[(author, k)] += 1
    due = [f"{len(a)} refusals of kind `{k}` by {len(set(a))} authors: the project's side, fix it or tell an owner" for k, a in by_kind.items()
           if k in INFRA and len(a) >= REPEATS]
    due += [f"{len(a)} refusals of kind `{k}` by {len(set(a))} authors: make it a check, a rule or a lesson (LEAD.md, \"The correction loop\")"
            for k, a in by_kind.items() if k not in INFRA and len(a) >= REPEATS and len(set(a)) >= PEOPLE]
    due += [f"@{author}: {n} refusals of kind `{k}`: say on their task what to run before pushing (`tools/gate.py --local`)"
            for (author, k), n in by_author.items() if n >= REPEATS and k not in INFRA and len(set(by_kind[k])) < PEOPLE]
    return sorted(due)


def lane_flags(name: str, outcomes: collections.Counter, open_rows: int) -> list[str]:
    """What is due for one lane, from the outcomes of its settled rows and how many rows it still has open."""
    n = sum(outcomes.values())
    due = []
    if n >= MIN_SETTLED and (outcomes["kept"] + outcomes["trusted"]) / n > KEPT_SHARE:
        due.append(f"{name}: {(outcomes['kept'] + outcomes['trusted']) / n:.0%} of {n} settled rows keep the study's claim as written "
                   "(24 % before the swarm): sample its cards first (`--sample`)")
    if n >= MIN_SETTLED and outcomes["question"] / n > QUESTION_SHARE:
        due.append(f"{name}: {outcomes['question'] / n:.0%} of {n} settled rows are questions: ask on its task what blocks")
    if n and not open_rows:
        due.append(f"{name}: no open row left: close its task once its last pull request is on main")
    return due


def lanes(window: str = "") -> tuple[list[str], list[str]]:
    """(one line per lane and one for the pool, what is due), from the queue's files in this checkout. WINDOW: the
    rows settled since then are counted apart, as the lane's pace."""
    spans, added, left, rows = R.lanes(), R.added_by(), R.state(R.files(R.QUEUE, R.STATE)), R.rows()
    of = {}
    for r in rows.values():
        who = added.get(r["key"]) or next((w for w, ss in spans.items() if any(a <= r["ord"] <= b for a, b in ss)), None)
        of.setdefault(who, []).append(r["key"])
    lines, due = [], []
    for name in spans:
        states = collections.Counter(left[k][3] if k in left else "todo" for k in of.get(name, []))
        outcomes = collections.Counter(left[k][5] for k in of.get(name, []) if k in left and left[k][3] == "settled")
        pace = sum(1 for k in of.get(name, []) if k in left and left[k][3] == "settled" and (left[k][6] or "") >= window)
        lines.append(f"| {name} | {sum(states.values())} | {states['todo']} | {states['taken'] + states['authored'] + states['refuted']} | "
                     f"{states['settled']} | {pace} | {', '.join(f'{o} {n}' for o, n in outcomes.most_common()) or '-'} |")
        due += lane_flags(name, outcomes, sum(states.values()) - states["settled"])
    pool = sum(1 for k in of.get(None, []) if k not in left)
    lines.append(f"| pool | {pool:,} | {pool:,} | | | | open rows no lane has (`review.rows cut` deals the first by priority) |")
    return lines, due


def flow(prs: dict, said: list[dict], window: str, now: str) -> tuple[list[str], list[str]]:
    """(lines, due) on how work moves: the pull requests merged since WINDOW, with the hours from opening to merge and
    the gate's refusals before it, and the open ones that have waited longest at NOW. The lead's daily review starts
    here (LEAD.md, "Improving the process"). Refusals older than the comments read are not counted."""
    at = lambda t: dt.datetime.fromisoformat(t.replace("Z", "+00:00"))
    done = [(n, (at(p["merged_at"]) - at(p["created_at"])).total_seconds() / 3600, sum(1 for a in said if a["issue"] == n and not a["merged"]))
            for n, p in prs.items() if p.get("merged_at") and p["merged_at"] >= window]
    lines, due = [], []
    if done:
        hours, rounds = statistics.median(h for _, h, _ in done), statistics.median(r for _, _, r in done)
        n, longest, _ = max(done, key=lambda d: d[1])
        lines.append(f"- {len(done)} pull requests merged: a median {hours:.1f} h from opening to merge (the longest #{n}, {longest:.0f} h), "
                     f"after a median {rounds:g} refusals of the gate")
        if len(done) >= 3 and rounds >= ROUNDS:
            due.append(f"merges take a median {rounds:g} rounds with the gate: authors learn its rules by trial; make `tools/gate.py --local` "
                       "or the file they read catch what it refuses most (LEAD.md, \"Improving the process\")")
        if len(done) >= 3 and hours > SLOW_HOURS:
            due.append(f"merges take a median {hours:.0f} h: find where they wait (an owner, the node, a first-time approval, the author) "
                       "(LEAD.md, \"Improving the process\")")
    open_ = sorted(((at(now) - at(p["created_at"])).total_seconds() / 3600, n) for n, p in prs.items() if p["state"] == "open" and not p["draft"])
    lines += [f"- #{n} open for {h:.0f} h" for h, n in open_[::-1][:3]]
    return lines or ["- nothing merged or open"], due


def merges(days: int, repo: str, prs: dict | None = None) -> list[dict]:
    """main's merges of the last DAYS days, newest first: {sha, pr, author, added, changed, removed} (cards of
    findings/). AUTHOR comes from merge_author: PRS when the pull request is already listed, else one `gh api` call,
    or the commit's own author for a direct commit (#221)."""
    prs = prs or {}
    log = subprocess.run(["git", "-C", str(ROOT), "log", "--first-parent", "-m", f"--since={days}.days", "--name-status",
                          "--format=@%H\t%an\t%s", "--", "findings"], capture_output=True, text=True, check=True).stdout
    out = []
    for block in log.split("\n@")[0 if log.startswith("@") else 1:]:
        head, *files = block.lstrip("@").splitlines()
        sha, commit_author, subject = head.split("\t", 2)
        m = re.match(r"Merge pull request #(\d+) from ([^/\s]+)/", subject)
        pr = int(m.group(1)) if m else None
        kinds = collections.defaultdict(list)
        for f in filter(None, files):
            kinds[f[0]].append(f.split("\t")[-1])
        out.append({"sha": sha, "pr": pr, "author": merge_author(pr, commit_author, prs,
                    lambda n: json.loads(gate.gh("api", f"repos/{repo}/pulls/{n}"))["user"]["login"]),
                    "added": kinds["A"], "changed": kinds["M"], "removed": kinds["D"]})
    return out


def named(log: str) -> list[tuple[str, str, str]]:
    """(pull request or commit, card, team) for every `contract.project` line a merge adds, from `git log -U0` text with
    `@<sha>\\t<subject>` headers."""
    out, who, path = [], "", ""
    for line in log.splitlines():
        if line.startswith("@") and not line.startswith("@@"):  # a commit's header, not a hunk's
            sha, subject = line[1:].split("\t", 1)
            m = re.match(r"Merge pull request #(\d+)", subject)
            who = f"#{m.group(1)}" if m else sha[:9]
        elif line.startswith("+++ b/"):
            path = line[6:]
        elif m := re.match(r"\+  project:\s*['\"]?([a-z0-9][a-z0-9-]*)", line):
            out.append((who, path, m.group(1)))
    return out


def teams(days: int) -> list[tuple[str, str, str]]:
    """The teams that cards merged in the last DAYS days newly name. No tool re-reads `contract.project`: the lead
    confirms each (LEAD.md, "Team names")."""
    return named(subprocess.run(["git", "-C", str(ROOT), "log", "--first-parent", "-m", f"--since={days}.days", "-U0", "-G", "^  project: *[a-z0-9'\"]",
                                 "--format=@%H\t%s", "--", "findings"], capture_output=True, text=True, check=True).stdout)


def sample(by_author: dict[str, list[str]], n: int, seed: int) -> list[tuple[str, str]]:
    """N cards (author, path) drawn evenly across the authors, the same for the same seed: every author is read, however
    few cards they filed."""
    rng = random.Random(seed)
    piles = {a: rng.sample(sorted(c), len(c)) for a, c in sorted(by_author.items()) if c}
    out = []
    while len(out) < n and any(piles.values()):
        for a in list(piles):
            if piles[a] and len(out) < n:
                out.append((a, piles[a].pop()))
    return out


def ready_lines(n: int) -> tuple[str, str | None]:
    """(the queue's line on ready tasks, what is due about them or None): due only below READY_DUE_BELOW, so a count
    that is always there stops teaching the reader to skip the list (#211)."""
    due = (f"{n} tasks are ready (about {READY_TARGET} wanted): open the next ones, the first rows of the pool first"
           if n < READY_DUE_BELOW else None)
    return f"- {n} tasks are ready", due


def owner_wait(line: str, days: float) -> str:
    """LINE (a Waiting bullet on something only an owner can do) with " (waiting D days)" appended once D is a whole
    day or more, so its text changes daily and a stale `done:` mark on it lapses, asking the owners again (#5)."""
    d = int(days)
    return f"{line} (waiting {d} day{'s' * (d != 1)})" if d >= 1 else line


def done_marks(bodies) -> set[str]:
    """The exact due texts a `done: <text>` line marks, across BODIES (comments on the health issue the report reads)
    (#212)."""
    out = set()
    for body in bodies:
        for line in (body or "").splitlines():
            if line.startswith("done: "):
                out.add(line[len("done: "):].strip())
    return out


def sign(text: str, agent: str | None) -> str:
    """TEXT with "\n\nagent: AGENT" appended, so the lead's own watcher (which skips a body holding that line for its
    own id) is not woken by its own report; unchanged when AGENT is empty."""
    return f"{text}\n\nagent: {agent}" if agent else text


def merge_author(pr: int | None, commit_author: str, prs: dict, fetch) -> str:
    """The login that merged one commit: COMMIT_AUTHOR for a direct commit (no pull request), else the pull request's
    GitHub login, from PRS when its number is already listed, else FETCH(pr) (one `gh api .../pulls/{pr}` call)
    (#221: a merge commit's subject names the head repository's owner, not the pull request's author)."""
    if pr is None:
        return commit_author
    return prs[pr]["author"] if pr in prs else fetch(pr)


def improvement_lines(issues: list[dict], now: dt.datetime) -> tuple[list[str], list[str]]:
    """(the Improvements section's lines, what is due) from open issues labeled stream:tools: each a day old or more
    is due, so no finding goes stale (#5; LEAD.md, "Improving the process")."""
    age = lambda t: (now - dt.datetime.fromisoformat(t.replace("Z", "+00:00"))).total_seconds() / 86400
    tools = [i for i in issues if "stream:tools" in i["labels"]]
    n = lambda i: f"{int(age(i['created_at']))} day{'s' * (int(age(i['created_at'])) != 1)}"
    lines = [f"- #{i['number']} ({n(i)}): {i['title']}" for i in tools] or ["- none open"]
    due = [f"improvement #{i['number']} open {n(i)}: its pull request, a decision issue or a task; "
           "close it only when the fix is on main, or with the reason it was dropped (LEAD.md, \"Improving the process\")"
           for i in tools if age(i["created_at"]) >= 1]
    return lines, due


def report(repo: str, days: int) -> tuple[str, list[str]]:
    """(the report as Markdown, what is due)."""
    now = dt.datetime.now(dt.timezone.utc)
    since = (now - dt.timedelta(days=max(days, LEASE_DAYS + 1))).strftime("%Y-%m-%dT%H:%M:%SZ")
    window = (now - dt.timedelta(days=days)).strftime("%Y-%m-%dT%H:%M:%SZ")
    age = lambda t: (now - dt.datetime.fromisoformat(t.replace("Z", "+00:00"))).total_seconds() / 86400
    prs = {p["number"]: p for p in gate.gh_list(f"repos/{repo}/pulls", "{number, title, author: .user.login, state, draft, created_at, merged_at, "
                                                "labels: [.labels[].name]}", "state=all", "sort=updated", "direction=desc", "per_page=100")}
    issues = gate.gh_list(f"repos/{repo}/issues", "select(.pull_request | not) | {number, title, labels: [.labels[].name], assignees: "
                          "[.assignees[].login], updated_at, created_at}", "state=open", "per_page=100")
    comments = gate.gh_list(f"repos/{repo}/issues/comments", "{issue: (.issue_url | split(\"/\") | last | tonumber), login: .user.login, "
                            "at: .created_at, body}", f"since={since}", "sort=created", "per_page=100")
    listed = gate.workers((ROOT / ".github" / "swarm-workers").read_text(encoding="utf-8"))
    said = answers(comments)
    due, out = [], [f"# Swarm health, {now:%Y-%m-%d %H:%M} UTC", "", f"The last {days} days. `uv run tools/lead.py` gives this at any time (LEAD.md). "
                    "The time above is when the lead last ran it: more than an hour old while the swarm works means the lead is down."]

    out += ["", "## Waiting for the lead or an owner", ""]
    waiting = [f"- join request #{i['number']}: {i['title']}" for i in issues if "swarm:join" in i["labels"]]
    waiting += [f"- decision #{i['number']}, an owner's: {i['title']}" for i in issues if "swarm:decision" in i["labels"]]
    for n, p in sorted(prs.items()):
        if p["state"] != "open" or p["draft"]:
            continue
        last = [a for a in said if a["issue"] == n][-1:]
        if p["author"].lower() not in listed:
            waiting.append(owner_wait(f"- #{n} by @{p['author']}, who is not listed: an owner's to merge ({p['title']})", age(p["created_at"])))
        elif last and not last[0]["merged"] and set(last[0]["kinds"]) & {"owner-files", "removal", "too-big", "own-discovery", "other"}:
            waiting.append(owner_wait(f"- #{n} by @{p['author']}: the gate cannot merge it ({', '.join(sorted(set(last[0]['kinds'])))}): "
                           "an owner's or yours", age(p["created_at"])))
        elif not last and age(p["created_at"]) > 1 / 12:
            paths = gate.gh("api", f"repos/{repo}/pulls/{n}/files", "--paginate", "--jq", ".[].filename").split()
            waiting.append(owner_wait(f"- #{n} by @{p['author']}: " + ("no answer of the gate after two hours: its checks may wait for an "
                           "owner's approval (a first pull request)" if any(gate.ALLOWED.match(x) for x in paths) else
                           f"it changes no card and no queue file: an owner's to merge ({p['title']})"), age(p["created_at"])))
    held = json.loads(gate.gh("api", "-X", "GET", f"repos/{repo}/actions/runs", "-f", "status=action_required", "-f", "per_page=30"))["workflow_runs"]
    waiting += [f"- run {r['id']} (`{r['name']}`, branch `{r['head_branch']}`, by @{r['actor']['login']}) waits for approval: when its author is "
                f"listed and it changes only cards and queue files, `gh api -X POST repos/{repo}/actions/runs/{r['id']}/approve`" for r in held]
    ready = [i for i in issues if "swarm:ready" in i["labels"]]
    ready_line, ready_due = ready_lines(len(ready))
    for i in issues:
        if "swarm:claimed" in i["labels"] and "swarm:stale" not in i["labels"]:
            theirs = [c["at"] for c in comments if c["issue"] == i["number"] and c["login"] in i["assignees"]]
            if age(max(theirs, default=i["updated_at"])) > LEASE_DAYS:
                waiting.append(f"- task #{i['number']} ({', '.join('@' + a for a in i['assignees'])}): no word for {LEASE_DAYS} days: label it "
                               "`swarm:stale` and ask its person before any release")
    if ready_due:
        waiting.append(f"- {ready_due}")
    out += waiting or ["- nothing"]
    due += [w[2:] for w in waiting]

    out += ["", "## main", ""]
    for wf in ("check.yml", "pages.yml"):
        runs = json.loads(gate.gh("api", "-X", "GET", f"repos/{repo}/actions/workflows/{wf}/runs", "-f", "branch=main", "-f", "per_page=1"))["workflow_runs"]
        state = (runs[0]["conclusion"] or runs[0]["status"]) if runs else "never ran"
        out.append(f"- `{wf}` on main: {state}")
        if state not in ("success", "in_progress", "queued", "never ran"):
            due.append(f"`{wf}` on main: {state}: nothing merges cleanly until it is green ({runs[0]['html_url']})")

    recent = [a for a in said if a["at"] >= window]
    refusals = [(prs.get(a["issue"], {}).get("author", "?"), k) for a in recent if not a["merged"] for k in sorted(set(a["kinds"]))]
    out += ["", "## The gate's answers", "", f"{sum(a['merged'] for a in recent)} merged, {sum(not a['merged'] for a in recent)} refused.", ""]
    if refusals:
        kinds = collections.Counter(k for _, k in refusals)
        out += ["| Kind of refusal | Times | Authors |", "|---|---|---|"]
        out += [f"| `{k}` | {n} | {', '.join(sorted({a for a, x in refusals if x == k}))} |" for k, n in kinds.most_common()]
    due += repeated(refusals)

    lines, flags = flow(prs, said, window, now.strftime("%Y-%m-%dT%H:%M:%SZ"))
    out += ["", "## Flow", "", *lines]
    due += flags

    lines, flags = lanes(window)
    out += ["", "## The queue", "", f"| Lane | Rows | Todo | In work | Settled | Settled in {days} days | Outcomes |",
            "|---|---|---|---|---|---|---|", *lines, ready_line]
    due += flags

    late = [(m, len(m["changed"]), len(m["removed"])) for m in merges(days, repo, prs) if m["changed"] or m["removed"]]
    out += ["", "## Cards changed after they were filed", ""]
    out += [f"- #{m['pr'] or m['sha'][:9]} by @{m['author']}: {c} changed, {r} removed" + (f" (e.g. `{(m['changed'] + m['removed'])[0]}`)")
            for m, c, r in late[:15]] or ["- none"]
    if late:
        due.append(f"filed cards were changed or removed by {', '.join('#' + str(m['pr'] or m['sha'][:9]) for m, _, _ in late[:15])}: read why; "
                   "a card its first check let through wrong is a miss to classify (LEAD.md, \"The correction loop\")")

    told = teams(days)
    out += ["", "## Teams newly named", ""]
    out += [f"- {who}: `{path}` names `{team}`" for who, path, team in told[:40]] or ["- none"]
    if told:
        due.append(f"{len(told)} cards newly name a team ({', '.join(sorted({w for w, _, _ in told}))}): no tool re-reads it; confirm each from "
                   "verified source, the chain or the team itself (LEAD.md, \"Team names\")")

    lines, flags = improvement_lines(issues, now)
    out += ["", "## Improvements", "", *lines]
    due += flags

    health_number = next((i["number"] for i in issues if HEALTH in i["labels"]), None)
    marks = done_marks(c["body"] for c in comments if c["issue"] == health_number) if health_number is not None else set()
    hidden, due = [d for d in due if d in marks], [d for d in due if d not in marks]
    out += ["", "## Due", ""] + ([f"- {d}" for d in due] or ["- nothing"])
    if hidden:
        out.append(f"({len(hidden)} items the lead marked done are hidden)")
    out += ["", f"<!-- due: {json.dumps(sorted(due))} -->"]
    return "\n".join(out), due


def post(repo: str, body: str, due: list[str], agent: str | None = None) -> None:
    """The report as the body of the one open issue labeled swarm:health (opened when missing), with a comment for
    what is due now and was not at the last run. AGENT signs both, so the lead's own watcher is not woken by its
    own report (#3)."""
    body = sign(body, agent)
    found = gate.gh_list(f"repos/{repo}/issues", "select(.pull_request | not) | {number, body}", "state=open", f"labels={HEALTH}", "per_page=10")
    if not found:
        gate.gh("api", "-X", "POST", f"repos/{repo}/issues", body={"title": "Swarm health", "body": body, "labels": [HEALTH]})
        return
    m = DUE.search(found[0]["body"] or "")
    new = sorted(set(due) - set(json.loads(m.group(1)) if m else []))
    gate.gh("api", "-X", "PATCH", f"repos/{repo}/issues/{found[0]['number']}", body={"body": body})
    if new:
        gate.gh("api", "-X", "POST", f"repos/{repo}/issues/{found[0]['number']}/comments",
                body={"body": sign("Newly due:\n\n" + "\n".join(f"- {d}" for d in new), agent)})


def selftest() -> int:
    mark = gate.MARK
    said = answers([{"issue": 5, "login": "github-actions[bot]", "at": "t", "body": f"{mark}\n**Gate:** not merged.\n\n- it is a draft\n- @x is not in `.github/swarm-workers` (SWARM.md)\n"},
                    {"issue": 5, "login": "github-actions[bot]", "at": "t", "body": f"{mark}\n**Gate:** merged. Every fact held."},
                    {"issue": 5, "login": "someone", "at": "t", "body": f"{mark}\n- it is a draft"}])
    assert [(a["merged"], a["kinds"]) for a in said] == [(False, ["draft", "not-listed"]), (True, [])], said
    assert not repeated([("a", "fact-or-check")] * 2 + [("b", "moved")] * 5), "two refusals, and answers that are no mistake, ask for nothing"
    assert any("check, a rule or a lesson" in d for d in repeated([("a", "fact-or-check"), ("a", "fact-or-check"), ("b", "fact-or-check")]))
    assert any(d.startswith("@a: 3") for d in repeated([("a", "no-check-record")] * 3)), "one author, one kind, three times: a word on their task"
    assert any("project's side" in d for d in repeated([("a", "node-down"), ("b", "node-down"), ("c", "node-down")]))
    C = collections.Counter
    assert not lane_flags("reader-10", C(kept=5, removed=5), 90), "too few settled rows to say anything"
    assert any("keep the study's claim" in d for d in lane_flags("reader-10", C(kept=18, trusted=2, removed=5), 75))
    assert any("questions" in d for d in lane_flags("reader-10", C(question=10, kept=5, removed=10), 75))
    assert any("no open row left" in d for d in lane_flags("reader-10", C(kept=5, removed=95), 0))
    cards = {"a": [f"findings/a{i}.md" for i in range(50)], "b": ["findings/b0.md"], "c": []}
    got = sample(cards, 6, 7)
    assert got == sample(cards, 6, 7) and len(got) == 6 and ("b", "findings/b0.md") in got and len({p for _, p in got}) == 6, got
    assert sample(cards, 6, 8) != got and len(sample(cards, 100, 1)) == 51, "another seed, another draw; never more than there is"
    log = ("@abc1234567890\tMerge pull request #7 from x/y\n\n+++ b/findings/a.md\n+  project: uniswap\n+++ b/findings/b.md\n-  project: old\n"
           "+  project: \"aave-v3\"\n+++ b/findings/c.md\n+  project:\n+  projects: none\n@def\ta direct commit\n+++ b/findings/d.md\n+  project: lido\n")
    assert named(log) == [("#7", "findings/a.md", "uniswap"), ("#7", "findings/b.md", "aave-v3"), ("def", "findings/d.md", "lido")], named(log)
    day = lambda d, h: f"2026-12-0{d}T{h:02d}:00:00Z"
    prs = {1: {"created_at": day(1, 0), "merged_at": day(1, 10), "state": "closed", "draft": False},
           2: {"created_at": day(1, 0), "merged_at": day(2, 6), "state": "closed", "draft": False},
           3: {"created_at": day(2, 0), "merged_at": day(2, 2), "state": "closed", "draft": False},
           4: {"created_at": day(1, 0), "merged_at": day(1, 1), "state": "closed", "draft": False},  # merged before the window
           5: {"created_at": day(2, 0), "merged_at": None, "state": "open", "draft": False},
           6: {"created_at": day(1, 0), "merged_at": None, "state": "open", "draft": True}}
    refused = [{"issue": n, "merged": False} for n in (1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 4)] + [{"issue": 2, "merged": True}]
    lines, due = flow(prs, refused, day(1, 2), day(3, 0))
    assert "3 pull requests merged: a median 10.0 h" in lines[0] and "#2, 30 h" in lines[0] and "median 2 refusals" in lines[0], lines
    assert lines[1:] == ["- #5 open for 24 h"], "the open ones, drafts left out"
    assert len(due) == 1 and "rounds with the gate" in due[0], "two refusals per merge at the median ask for work; ten hours does not"
    assert flow({}, [], day(1, 0), day(1, 0)) == (["- nothing merged or open"], [])
    assert ready_lines(9) == ("- 9 tasks are ready", None), "8 or more ready: the count shows, nothing is due (#211)"
    assert ready_lines(5) == ("- 5 tasks are ready", "5 tasks are ready (about 10 wanted): open the next ones, the first rows of the pool first")
    assert owner_wait("- #9 waits", 0.5) == "- #9 waits", "under a day: no suffix"
    assert owner_wait("- #9 waits", 1.9) == "- #9 waits (waiting 1 day)", "a whole day or more: a suffix that changes daily (#5)"
    assert done_marks(["done: x\nother", "done: y", None]) == {"x", "y"}, "a done: line per comment body, blanks ignored (#212)"
    assert sign("body", None) == "body" and sign("body", "") == "body", "no agent: unchanged (self-wake off)"
    assert sign("body", "lead-1") == "body\n\nagent: lead-1", "an agent id is appended so the watcher skips its own report (#3)"
    assert merge_author(None, "jane", {}, lambda n: 1 / 0) == "jane", "a direct commit keeps the commit's author"
    assert merge_author(7, "jane", {7: {"author": "alice"}}, lambda n: 1 / 0) == "alice", "a listed pull request: its login, no call"
    assert merge_author(9, "jane", {}, lambda n: "bob") == "bob", "an unlisted pull request: one fetch call (#221)"
    tools_issues = [{"number": 301, "title": "t1", "labels": ["stream:tools"], "created_at": day(1, 0)},
                    {"number": 302, "title": "t2", "labels": ["stream:tools"], "created_at": day(2, 23)},
                    {"number": 303, "title": "t3", "labels": ["swarm:ready"], "created_at": day(1, 0)}]
    lines, idue = improvement_lines(tools_issues, dt.datetime.fromisoformat(day(3, 0).replace("Z", "+00:00")))
    assert len(lines) == 2 and lines[0].startswith("- #301 (2 days)"), "only stream:tools issues, with their age (#5)"
    assert len(idue) == 1 and idue[0].startswith("improvement #301 open 2 days:"), "only a day old or more is due (#5)"
    print("selftest passed")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--days", type=int, default=2)
    ap.add_argument("--post", action="store_true", help="keep the report in the issue labeled swarm:health")
    ap.add_argument("--agent", help="sign the posted body and comment, so the lead's own watcher is not woken by its own report")
    ap.add_argument("--sample", type=int, metavar="N", help="N cards the gate merged in the last --days days, for a second reading")
    ap.add_argument("--seed", type=int, default=0)
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()
    if args.selftest:
        return selftest()
    repo = os.environ.get("GITHUB_REPOSITORY") or re.search(r"github\.com[:/](.+?)(?:\.git)?$", gate.git(
        "remote", "get-url", "upstream" if "upstream" in gate.git("remote").split() else "origin").strip()).group(1)
    if args.sample:
        by_author = collections.defaultdict(list)
        for m in merges(args.days, repo):
            by_author[m["author"]] += [p for p in m["added"] if (ROOT / p).exists()]
        for author, path in sample(by_author, args.sample, args.seed):
            print(f"{path}\t@{author}")
        return 0
    body, due = report(repo, args.days)
    if args.post:
        post(repo, body, due, args.agent)
    else:
        print(body)
    return 0


if __name__ == "__main__":
    sys.exit(main())
