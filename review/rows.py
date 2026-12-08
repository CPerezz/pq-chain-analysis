"""The queue: the open rows, who holds which, and every step taken on them.

    ... -m review.rows status                          counts by old rating and state, and who holds what
    ... -m review.rows lanes                           each reader's lane (lanes.tsv) and the state of its rows
    ... -m review.rows cut --from NAME [--n 100] [--to reader-N]   the lead: a new lane of N todo rows from the end of
                                                       NAME's lane, and its lane issue's body (SWARM.md)
    ... -m review.rows take --who NAME [--n 5] [--wave N]   claim the next rows of your lane: CRITICAL first, then HIGH,
                                                       MEDIUM, LOW; copies (wave 5) only with --wave 5
    ... -m review.rows take --who NAME --keys KEY,KEY  claim these rows, if they are yours to claim
    ... -m review.rows release KEY --who NAME          give back a row you hold that has no draft in this clone
    ... -m review.rows requeue KEY[,KEY] --who NAME --note TEXT   a settled row back to todo for a full review; its
                                                       filed card stays until the review files the row again
    ... -m review.rows show KEY                        the row (its old claim), its state and its steps
    ... -m review.rows add KEY --who NAME --note TEXT [--from KEY]   a row found in review: a copy in use, or another
                                                       issue of an address; NAME claims it once the addition is on main
    ... -m review.rows copies --who NAME [--dry]       rows for the copies of filed cards in data/copies.tsv.gz (wave 5)
    ... -m review.rows sync --who NAME [--ref origin/main]   after merging main: the other readers' rows and steps from
                                                       REF, yours as this clone has them; then save
    ... -m review.rows save                            write queue.tsv and ledger.tsv (run before every commit)

A row is one contract under one root issue; its key is <issue>|<address> (for a first-study row, first/<finding id>).
The rows are in data/rows.jsonl.gz (the open rows when the review was handed over) and added.jsonl (rows added since).
The working database is work/state.db. It is built from those files, queue.tsv and ledger.tsv when it is missing, so
that a fresh clone continues where the last commit left off: commit queue.tsv and ledger.tsv with every filing.
No row can be claimed by two readers, in one clone or in several: lanes.tsv gives each queue position (`ord`) to at
most one reader, a reader claims only todo rows of its own lane and rows it added in review, and a row another reader
holds stays theirs in every clone.
"""

import argparse
import csv
import gzip
import json
import re
import shutil
import sqlite3
import subprocess
import sys
from datetime import datetime, timezone

from . import DATA, HERE, ISSUES, REGISTRY, WORK, key_dir

STATES = ("todo", "taken", "authored", "refuted", "settled")
RANK = {"CRITICAL": 0, "HIGH": 1, "MEDIUM": 2, "LOW": 3}
COPY_WAVE = 5  # the copies' wave: `take --wave 5` takes only them
SCHEMA = """CREATE TABLE IF NOT EXISTS rows (key TEXT PRIMARY KEY, src TEXT, issue TEXT, address TEXT, wave INT, ord INT,
    state TEXT DEFAULT 'todo', who TEXT, taken_at TEXT, settled_at TEXT, outcome TEXT, reason TEXT, rank INT);
CREATE TABLE IF NOT EXISTS ledger (key TEXT, at TEXT, who TEXT, step TEXT, outcome TEXT, detail TEXT);
CREATE INDEX IF NOT EXISTS ledger_key ON ledger (key);
CREATE TABLE IF NOT EXISTS adders (key TEXT PRIMARY KEY, who TEXT);"""
QUEUE, LEDGER, ADDED, HELD, LANES = HERE / "queue.tsv", HERE / "ledger.tsv", HERE / "added.jsonl", HERE / "held", HERE / "lanes.tsv"
_ROWS: dict = {}


def now() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def num(v) -> float:
    try:
        return float(v or 0)
    except (TypeError, ValueError):
        return 0.0


def rows() -> dict[str, dict]:
    """Every row's data (its old claim, untrusted), by key."""
    if not _ROWS:
        with gzip.open(DATA / "rows.jsonl.gz", "rt") as f:
            _ROWS.update((r["key"], r) for r in map(json.loads, f))
        if ADDED.exists():
            _ROWS.update((r["key"], r) for r in map(json.loads, filter(str.strip, ADDED.read_text().splitlines())))
    return _ROWS


def row(key: str) -> dict:
    r = rows().get(key)
    if r is None:
        sys.exit(f"no row {key}")
    return r


def flat(v) -> str:
    return re.sub(r"[\t\r\n]+", " ", str(v)) if v is not None else ""


def load(c: sqlite3.Connection) -> None:
    """A new database: every row as todo, then the state and the steps of the last commit."""
    c.execute("BEGIN IMMEDIATE")
    c.executemany("INSERT INTO rows (key, src, issue, address, wave, ord, rank) VALUES (?, ?, ?, ?, ?, ?, ?)",
                  [(r["key"], r["src"], r["issue"], r["address"], r["wave"], r["ord"], RANK.get(r.get("old_sev"), 4)) for r in rows().values()])
    if HELD.exists():  # rows settled and not yet filed (a removal waiting for its second refuter): their work comes back
        for folder in HELD.iterdir():
            for sub in ("out", "refute1"):
                if (folder / sub).exists() and not (WORK / sub / folder.name).exists():
                    shutil.copytree(folder / sub, WORK / sub / folder.name)
    if QUEUE.exists():
        lines = QUEUE.read_text().splitlines()[1:]
        for key, wave, ord_, state, who, outcome, settled_at, reason in (x.split("\t") for x in lines if x):
            # a row another reader holds stays theirs here too; a row of yours whose work is not in this clone comes back
            # as yours, and `release` gives it back to your lane
            c.execute("UPDATE rows SET wave = ?, ord = ?, state = ?, who = ?, outcome = ?, settled_at = ?, reason = ? WHERE key = ?",
                      (int(wave), int(ord_), state, who or None, outcome or None, settled_at or None, reason or None, key))
    if LEDGER.exists():
        c.executemany("INSERT INTO ledger VALUES (?, ?, ?, ?, ?, ?)",
                      [(k, at, who, step, outcome or None, detail or None) for at, k, who, step, outcome, detail in
                       (x.split("\t") for x in LEDGER.read_text().splitlines()[1:] if x)])
    c.execute("COMMIT")


def db() -> sqlite3.Connection:
    WORK.mkdir(parents=True, exist_ok=True)
    new = not (WORK / "state.db").exists()
    c = sqlite3.connect(WORK / "state.db", timeout=60, isolation_level=None)
    c.executescript(SCHEMA)
    if new:
        load(c)
    return c


# What the committed queue never says, whatever a reader's database still holds: where a private lead was written, or the
# owner's name. Both were scrubbed from main on 2026-12-06; a database built before that still has the old text, and save
# writes the whole ledger from it. The patterns match the old notes as they were written.
PRIVATE = [(re.compile(a), b) for a, b in (
    (r"Held for the owner: see review/work/disclosures/[\w.-]+-lead\.md(?: and review/work/disclosures/[\w.-]+-lead\.md)* \(reader-2's clone\)\.",
     "Held for the owner (reader-2's clone)."),
    (r"Held with its PQ-14 row for a private lead ;", "Held with its PQ-14 row;"),
    (r"Held (?:with its PQ-14 row )?for a private lead[^.]*\.\s*", "Held. "),
    (r"Held for the owner: the same address is held under the private lead file a private note; ", "Held for the owner; "),
    (r"PR #59's verifier withheld this card \(sensitive\)\.", "PR #59's verifier held this card back."),
    (r"\s*A separate private lead is filed for the owner \.", ""),
    (r";?\s*a fault usable today needs the owner's attention; not investigated or described[^;.]*", ""),
    (r"\s*Author of 0x83434336 wrote review/work/disclosures/[\w.-]+-lead\.md about it: hold as a question if it applies\.", ""),
    (r"; lead noted in review/work/disclosures/[\w.-]+-lead\.md, reader-2's clone, attacker infrastructure", ": attacker infrastructure"),
    (r" \(a refuter's disclosure lead on it is in review/work/disclosures/[\w.-]+-lead\.md\)", ""),
    (r"review/work/disclosures/\S+", "a private note"),
    (r"\bAnon's\b", "the study lead's"))]
# a note that described a wallet's fault, published for a few hours on 2026-12-06: its line keeps only the step
REWORDED = {("2026-12-02T22:25:05Z", "wallets-fixed-signers|0xa062a9056e358c03527bb4ceec3b2ae430cd77ec", "reader-1", "reader"):
            "Sent back to the author (2026-12-02)."}


def clean(note: str | None) -> str | None:
    """A note as the committed queue may carry it (PRIVATE)."""
    if not note:
        return note
    out = note
    for rx, sub in PRIVATE:
        out = rx.sub(sub, out)
    out = re.sub(r"(^|[.:;!?]\s+|\()Anon\b", lambda m: m.group(1) + ("The study lead" if m.group(1).strip() in ("", ".", "!", "?") else "the study lead"), out)
    out = re.sub(r"\bAnon\b", "the study lead", out)
    return out.rstrip() if out != note else note


def save() -> str:
    """queue.tsv, ledger.tsv, and in held/ the files a settled row needs to be filed from another clone."""
    c = db()
    with open(QUEUE, "w") as f:
        f.write("key\twave\tord\tstate\twho\toutcome\tsettled_at\treason\n")
        # ties broken by key, and the ledger's by key then insertion (one row's steps come from one clone): every clone
        # writes the same lines in the same order, so readers' pull requests differ only by their own lines
        for r in c.execute("SELECT key, wave, ord, state, who, outcome, settled_at, reason FROM rows WHERE state != 'todo' ORDER BY ord, key"):
            f.write("\t".join(flat(x) for x in r[:7] + (clean(r[7]),)) + "\n")
    with open(LEDGER, "w") as f:
        f.write("at\tkey\twho\tstep\toutcome\tdetail\n")
        for r in c.execute("SELECT at, key, who, step, outcome, detail FROM ledger ORDER BY at, key, rowid"):
            f.write("\t".join(flat(x) for x in r[:5] + (REWORDED.get(r[:4], clean(r[5])),)) + "\n")
    shutil.rmtree(HELD, ignore_errors=True)
    # a question is never filed, and a question held for a private lead must never reach this public repository: only
    # rows that will be filed keep their work in held/
    waiting = [k for (k,) in c.execute("""
        WITH last AS (SELECT key, step, row_number() OVER (PARTITION BY key ORDER BY at DESC, rowid DESC) AS n FROM ledger)
        SELECT r.key FROM rows r JOIN last l ON l.key = r.key AND l.n = 1
        WHERE r.state = 'settled' AND l.step != 'file' AND COALESCE(r.outcome, '') != 'question'""")]
    for k in waiting:
        for sub in ("out", "refute1"):
            src = WORK / sub / key_dir(k)
            if src.exists():
                shutil.copytree(src, HELD / key_dir(k) / sub, ignore=shutil.ignore_patterns("*.reopened-*"))
    return f"wrote {QUEUE.name} and {LEDGER.name}; {len(waiting)} settled row(s) not filed yet kept in {HELD.name}/"


def log(c: sqlite3.Connection, key: str, who: str, step: str, outcome: str | None = None, detail: str | None = None) -> None:
    c.execute("INSERT INTO ledger VALUES (?, ?, ?, ?, ?, ?)", (key, now(), who, step, outcome, detail))


def lanes() -> dict[str, list[tuple[int, int]]]:
    """Each reader's queue positions, from lanes.tsv: one inclusive `ord` range per line (who, first, last). A file
    that gives one position to two readers stops every claim."""
    out, spans = {}, []
    for line in LANES.read_text().splitlines()[1:] if LANES.exists() else []:
        if not line.strip():
            continue
        who, first, last = line.split("\t")
        first, last = int(first), int(last)
        clash = next((s for s in spans if s[0] != who and first <= s[2] and s[1] <= last), None)
        if first > last or clash:
            sys.exit(f"lanes.tsv: {who} {first}-{last} " + (f"overlaps {clash[0]} {clash[1]}-{clash[2]}" if clash else "is empty")
                     + ": no position may belong to two readers; nobody claims until the file is fixed")
        spans.append((who, first, last))
        out.setdefault(who, []).append((first, last))
    return out


def claimable(who: str) -> tuple[str, list]:
    """The SQL condition, with its parameters, for the rows WHO may claim: todo rows of its lane, and rows it added whose
    addition reached main (`adders`, written by sync): two readers who add the same row in their clones claim neither until
    one of the two additions is merged, and then only its adder does."""
    spans = lanes().get(who, [])
    return (f"state = 'todo' AND ({'ord BETWEEN ? AND ? OR ' * len(spans)}key IN (SELECT key FROM adders WHERE who = ?))",
            [x for span in spans for x in span] + [who])


def hold(c: sqlite3.Connection, key: str, who: str) -> bool:
    """Whether WHO holds KEY (claimed and not settled), claiming it first when it is a todo row WHO may claim."""
    where, params = claimable(who)
    if c.execute(f"UPDATE rows SET state = 'taken', who = ?, taken_at = ? WHERE key = ? AND {where}", [who, now(), key] + params).rowcount:
        log(c, key, who, "take")
    return c.execute("SELECT 1 FROM rows WHERE key = ? AND who = ? AND state != 'settled'", (key, who)).fetchone() is not None


def advance(key: str, state: str, who: str, step: str, outcome: str | None = None, detail: str | None = None) -> None:
    """Move a row forward and write its step. Called by the submit, refute and sheet tools."""
    c = db()
    c.execute("BEGIN IMMEDIATE")
    c.execute("UPDATE rows SET state = ?, outcome = COALESCE(?, outcome), reason = COALESCE(?, reason), settled_at = ? WHERE key = ?",
              (state, outcome if state == "settled" else None, detail if state == "settled" else None, now() if state == "settled" else None, key))
    log(c, key, who, step, outcome, detail)
    c.execute("COMMIT")


def cmd_status(_):
    c = db()
    names = {v: k for k, v in RANK.items()} | {4: "other"}
    print("old rating  " + "  ".join(f"{s:>8}" for s in STATES))
    for (rk,) in c.execute("SELECT DISTINCT rank FROM rows ORDER BY rank"):
        n = dict(c.execute("SELECT state, count(*) FROM rows WHERE rank = ? GROUP BY state", (rk,)).fetchall())
        print(f"{names[rk]:>10}  " + "  ".join(f"{n.get(s, 0):>8,}" for s in STATES))
    for who, state, n in c.execute("SELECT who, state, count(*) FROM rows WHERE who IS NOT NULL AND state != 'settled' GROUP BY 1, 2 ORDER BY 1, 2"):
        print(f"  {who}: {n:,} {state}")
    for outcome, n in c.execute("SELECT outcome, count(*) FROM rows WHERE state = 'settled' GROUP BY 1 ORDER BY 2 DESC"):
        print(f"  settled as {outcome}: {n:,}")


def cmd_take(args):
    where, params = claimable(args.who)
    c = db()
    c.execute("BEGIN IMMEDIATE")
    if args.keys:
        asked = args.keys.split(",")
        keys = [k for k in asked if c.execute(f"SELECT 1 FROM rows WHERE key = ? AND {where}", [k] + params).fetchone()]
        for k in sorted(set(asked) - set(keys)):
            print(f"not taken: {k} is not a todo row of your lane or one you added", file=sys.stderr)
    else:
        wave = " AND wave = ?" if args.wave else f" AND wave != {COPY_WAVE}"  # copies get one author: their own run
        keys = [k for (k,) in c.execute(f"SELECT key FROM rows WHERE {where}{wave} ORDER BY rank, ord LIMIT ?",
                                        params + ([args.wave] if args.wave else []) + [args.n])]
    for k in keys:
        c.execute("UPDATE rows SET state = 'taken', who = ?, taken_at = ? WHERE key = ?", (args.who, now(), k))
        log(c, k, args.who, "take")
    c.execute("COMMIT")
    print("\n".join(keys) if keys else f"nothing to take: {args.who} has no todo row in its lane (review/lanes.tsv) or among the rows it added")


def cmd_release(args):
    if (WORK / "out" / key_dir(args.key) / "draft.json").exists():
        sys.exit("it has a draft: settle it, or send it back with sheet settle --as redo")
    c = db()
    # only its holder gives a row back: one claimed in this clone, or one whose work is not here (a fresh clone)
    if not c.execute("UPDATE rows SET state = 'todo', who = NULL, taken_at = NULL WHERE key = ? AND who = ? AND state IN ('taken', 'authored', 'refuted')",
                     (args.key, args.who)).rowcount:
        sys.exit(f"{args.key} is not a row {args.who} holds")
    log(c, args.key, args.who, "release")
    print(f"released {args.key}")

def cmd_requeue(args):
    c = db()
    for key in args.keys.split(","):
        n = c.execute("UPDATE rows SET state = 'todo', who = NULL, taken_at = NULL, outcome = NULL, reason = NULL, settled_at = NULL"
                      " WHERE key = ? AND state = 'settled' AND who = ?", (key, args.who)).rowcount
        if not n:
            sys.exit(f"{key} is not a row {args.who} settled: only the reader who settled a row requeues it")
        log(c, key, args.who, "requeue", None, args.note[:500])
        print(f"requeued {key}")



def cmd_show(args):
    print(json.dumps(row(args.key), indent=1))
    c = db()
    print(c.execute("SELECT state, who, taken_at, outcome, reason FROM rows WHERE key = ?", (args.key,)).fetchone())
    for line in c.execute("SELECT at, who, step, outcome, detail FROM ledger WHERE key = ? ORDER BY at", (args.key,)):
        print("  ", line)


def cmd_add(args):
    """A row found in review: a copy of a row's code in use at another address, or another issue of an address."""
    issue, address = args.key.split("|")
    if not (issue in ISSUES or issue.startswith("first/")) or not re.fullmatch(r"0x[0-9a-f]{40}", address):
        sys.exit("KEY is <root issue>|<lowercase address>, with a root issue of review/__init__.py ISSUES or first/<finding id>")
    c = db()
    if c.execute("SELECT 1 FROM rows WHERE key = ?", (args.key,)).fetchone():
        sys.exit(f"{args.key} is already a row")
    parent = row(args.src) if args.src else {}
    copy = issue == parent.get("issue")  # a copy keeps its parent's study and finders; a new issue is the EIP-8151 study's
    last = c.execute("SELECT COALESCE(MAX(ord), 0) FROM rows").fetchone()[0]
    r = {"key": args.key, "src": "review", "issue": issue, "pattern": ISSUES.get(issue) or parent.get("pattern"), "address": address,
         "study": (parent.get("study") if copy else None) or "eip-8151-impact", "family": parent.get("family") if copy else None,
         "copies": 1, "old_sev": parent.get("old_sev"), "sources": parent.get("sources") if copy else None, "old_note": f"Added in review: {args.note}",
         "wave": parent.get("wave") or 1, "ord": last + 1, "who": args.who}
    c.execute("INSERT INTO rows (key, src, issue, address, wave, ord, rank) VALUES (?, ?, ?, ?, ?, ?, ?)",
              (args.key, "review", issue, address, r["wave"], last + 1, RANK.get(r["old_sev"], 4)))
    log(c, args.key, args.who, "add", None, args.note[:500])
    with open(ADDED, "a") as f:
        f.write(json.dumps(r) + "\n")
    _ROWS.clear()
    print(f"added {args.key}")


def cmd_copies(args):
    """Rows for the copies of filed cards (the owner's rule of 2026-11-24): each address of data/copies.tsv.gz (board/value.py
    export: over $1,000, no card or row of its own, not a Safe, an EIP-7702 account or a pair of Uniswap V2 or a fork)
    whose code family has a format 2 card gets a row per card of that family, naming it in `copy_of`. A copy whose family
    has no card yet waits for one: run this again after filing."""
    import yaml
    cards, carded = {}, set()
    for p in sorted((REGISTRY / "findings").glob("*.md")):
        text = p.read_text()
        if not re.search(r"^format: 2$", text, re.M):
            continue
        carded.add(re.search(r"^  address: ['\"]?(0x[0-9a-fA-F]{40})", text, re.M).group(1).lower())
        if re.search(r"^  family: ", text, re.M):
            head = yaml.safe_load(text.split("\n---", 1)[0])
            cards.setdefault(head["contract"]["family"], []).append((p.stem, head))
    c = db()
    held = {k.split("|")[1] for (k,) in c.execute("SELECT key FROM rows")}  # addresses with a row of their own
    last = c.execute("SELECT COALESCE(MAX(ord), 0) FROM rows").fetchone()[0]
    new, waiting, seen = [], set(), set()
    with gzip.open(DATA / "copies.tsv.gz", "rt") as f:
        for line in csv.DictReader(f, delimiter="\t"):
            address, family, usd = line["address"], line["family"], int(line["usd"])
            if address in carded or address in held:
                continue
            if family not in cards:
                waiting.add(address)
                continue
            for cid, head in sorted(cards[family], key=lambda ch: RANK.get(ch[1].get("severity"), 4)):  # one row per issue: its most severe card
                own = str(head["contract"]["address"]).lower()
                issue = re.split(rf"-{own[2:10]}[0-9a-f]*-", cid, maxsplit=1)[-1]
                key = f"first/{cid}|{address}" if head.get("study") != "eip-8151-impact" else f"{issue}|{address}"
                if key in seen:
                    continue
                seen.add(key)
                copies = head["contract"].get("copies") or 1
                new.append({"key": key, "src": "review", "issue": key.split("|")[0], "pattern": head.get("pattern"), "address": address,
                            "study": head.get("study"), "family": family, "copies": copies, "old_sev": head.get("severity"),
                            "sources": head.get("sources"), "copy_of": cid, "wave": COPY_WAVE, "ord": last + len(new) + 1, "who": args.who,
                            "old_note": f"Copy of findings/{cid}.md: this address runs the same code, one of {copies:,}, and holds "
                                        f"${usd:,} (board/value.py, 2026-11-20). Read that card first: it describes the code's fault; "
                                        "this card is this address's own."})
    print(f"{len(new)} rows for {len({r['address'] for r in new})} copies; {len(waiting)} copies wait for their family's card")
    if args.dry:
        return
    for r in new:
        c.execute("INSERT INTO rows (key, src, issue, address, wave, ord, rank) VALUES (?, ?, ?, ?, ?, ?, ?)",
                  (r["key"], "review", r["issue"], r["address"], COPY_WAVE, r["ord"], RANK.get(r["old_sev"], 4)))
        log(c, r["key"], args.who, "add", None, f"copy of {r['copy_of']}")
    with open(ADDED, "a") as f:
        f.writelines(json.dumps(r, default=str) + "\n" for r in new)
    _ROWS.clear()


def cmd_lanes(_):
    c = db()
    for who, spans in lanes().items():
        n = {}
        for first, last in spans:
            for state, k in c.execute("SELECT state, count(*) FROM rows WHERE ord BETWEEN ? AND ? GROUP BY state", (first, last)):
                n[state] = n.get(state, 0) + k
        print(f"{who:>10}  " + "  ".join(f"{s} {n.get(s, 0):>6,}" for s in STATES) + f"   ords {', '.join(f'{a}-{b}' for a, b in spans)}")


def cmd_cut(args):
    """A new lane of about N todo rows, cut from the end of one span of FROM's lane: the lead's step before opening a lane
    issue (SWARM.md). The new lane holds only todo and settled rows, so its holder can settle every row in it; a row some
    reader holds stops the cut below it. Rewrites lanes.tsv and writes the lane issue's body to work/lanes/<name>.md."""
    spans = lanes()
    if args.src not in spans:
        sys.exit(f"lanes.tsv has no reader {args.src}")
    numbered = [int(w.split("-")[1]) for w in spans if re.fullmatch(r"reader-\d+", w)]
    name = args.to or f"reader-{max(numbered, default=0) + 1}"
    if name in spans or not re.fullmatch(r"reader-\d+", name):
        sys.exit(f"{name}: the new lane needs a reader-N name that lanes.tsv does not use")
    c = db()
    for first, last in sorted(spans[args.src], reverse=True):
        held = c.execute("SELECT MAX(ord) FROM rows WHERE ord BETWEEN ? AND ? AND state NOT IN ('todo', 'settled')", (first, last)).fetchone()[0]
        low = first if held is None else held + 1
        todo = [o for (o,) in c.execute("SELECT ord FROM rows WHERE ord BETWEEN ? AND ? AND state = 'todo' ORDER BY ord DESC LIMIT ?",
                                        (low, last, args.n))]
        if todo:
            break
    else:
        sys.exit(f"{args.src} has no todo row that no reader holds below it in a span")
    cut = todo[-1] if len(todo) == args.n else low
    lines = [ln for ln in LANES.read_text().splitlines()[1:] if ln.strip() and ln != f"{args.src}\t{first}\t{last}"]
    lines += ([f"{args.src}\t{first}\t{cut - 1}"] if cut > first else []) + [f"{name}\t{cut}\t{last}"]
    LANES.write_text("who\tfirst\tlast\n" + "".join(ln + "\n" for ln in lines))
    lanes()  # refuse a file that gives a position to two readers
    n = dict(c.execute("SELECT state, count(*) FROM rows WHERE ord BETWEEN ? AND ? GROUP BY state", (cut, last)).fetchall())
    ranks = dict(c.execute("SELECT rank, count(*) FROM rows WHERE ord BETWEEN ? AND ? AND state = 'todo' GROUP BY rank", (cut, last)).fetchall())
    mix = ", ".join(f"{ranks[r]:,} {label}" for r, label in sorted({**{v: k for k, v in RANK.items()}, 4: "other"}.items()) if ranks.get(r))
    out = WORK / "lanes" / f"{name}.md"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(f"""### Goal

Every row of lane `{name}` (queue positions {cut}-{last}) is settled and filed: {n.get('todo', 0):,} todo rows ({mix}), \
each a reviewed card, a removal, or a question for the owner, as `review/README.md` says.

### Scope owned

```text
review rows at queue positions {cut}-{last} (lane {name} in review/lanes.tsv)
rows added in review under {name}
```

### Out of scope

```text
every other lane's rows
cards filed before the hand-over (list any you believe wrong for the owner)
tools/, review/*.py, AGENTS.md, patterns.md, lanes.tsv
```

### Done when

On `main`, after `$R review.rows sync --who {name}`: `$R review.rows lanes` shows `{name}` with todo, taken, authored and \
refuted all 0, and `$R review.rows status` lists no row held by `{name}`.

### Base branch or SHA

main

### Size

M

### Context and links

Work as `{name}` (your `--who` and gateway name) in `review/README.md`; file in batches, one open pull request at a time. \
Needs an Ethereum mainnet archive node. Before starting, read SWARM.md and LESSONS.md.
""")
    print(f"{args.src} {first}-{last} -> {name} {cut}-{last}: {n.get('todo', 0):,} todo, {n.get('settled', 0):,} settled; "
          f"lanes.tsv rewritten, issue body in {out.relative_to(REGISTRY)}")


def cmd_sync(args):
    """After pulling or merging main: what other clones did, from REF. A row's state follows whichever side took its latest
    step (the ledger's times), so a reader's own work stays and another's arrives; a row added on both sides keeps REF's
    record, the one that reached main first, and belongs to the reader named there (`adders`). Then save. Run it after every
    pull or merge of main, before review.file, so that saving neither drops nor reverts another reader's lines."""
    def show(name):
        return subprocess.run(["git", "-C", str(REGISTRY), "show", f"{args.ref}:review/{name}"], capture_output=True, text=True,
                              check=True).stdout.splitlines()
    c = db()
    ref_ledger = [x.split("\t") for x in show("ledger.tsv")[1:] if x]
    seen = set(c.execute("SELECT at, key, who, step FROM ledger"))
    new = [x for x in ref_ledger if tuple(x[:4]) not in seen]
    foreign = [x for x in new if x[2] == args.who]
    if foreign and not args.adopt:
        sys.exit(f"{args.ref} has {len(foreign)} steps under {args.who} that this clone never took (first: {foreign[0][1]}, "
                 f"{foreign[0][3]} at {foreign[0][0]}): another session uses your name. Stop and tell the owner. (A database "
                 "rebuilt from an older commit than your last merged pull request does this too: then run sync --adopt.)")
    ref_added = {json.loads(x)["key"]: x for x in show("added.jsonl") if x.strip()}
    ours = [x for x in (ADDED.read_text().splitlines() if ADDED.exists() else []) if x.strip()]
    ADDED.write_text("".join(x + "\n" for x in list(ref_added.values()) + [x for x in ours if json.loads(x)["key"] not in ref_added]))
    _ROWS.clear()
    known = {k for (k,) in c.execute("SELECT key FROM rows")}
    missing = [r for k, r in rows().items() if k not in known]
    last = dict(c.execute("SELECT key, MAX(at) FROM ledger GROUP BY key"))
    theirs = {}
    for at, k, *_ in new:
        theirs[k] = max(theirs.get(k, ""), at)
    later = {k for k, at in theirs.items() if at > (last.get(k) or "")}  # REF took this row's latest step
    ref_queue = {x.split("\t")[0]: x.split("\t") for x in show("queue.tsv")[1:] if x}
    c.execute("BEGIN IMMEDIATE")
    c.executemany("INSERT INTO rows (key, src, issue, address, wave, ord, rank) VALUES (?, ?, ?, ?, ?, ?, ?)",
                  [(r["key"], r["src"], r["issue"], r["address"], r["wave"], r["ord"], RANK.get(r.get("old_sev"), 4)) for r in missing])
    c.executemany("INSERT INTO ledger VALUES (?, ?, ?, ?, ?, ?)", [(k, at, who, step, o or None, d or None) for at, k, who, step, o, d in new])
    for k in later:
        if k in ref_queue:
            _, wave, ord_, state, who, outcome, settled_at, reason = ref_queue[k]
            c.execute("UPDATE rows SET wave = ?, ord = ?, state = ?, who = ?, outcome = ?, settled_at = ?, reason = ? WHERE key = ?",
                      (int(wave), int(ord_), state, who or None, outcome or None, settled_at or None, reason or None, k))
        else:  # released or requeued there
            c.execute("UPDATE rows SET state = 'todo', who = NULL, taken_at = NULL, outcome = NULL, reason = NULL, settled_at = NULL WHERE key = ?", (k,))
    c.execute("DELETE FROM adders")
    c.executemany("INSERT INTO adders VALUES (?, ?)", [(k, json.loads(x)["who"]) for k, x in ref_added.items() if json.loads(x).get("who")])
    c.execute("COMMIT")
    # save() rewrites held/ from this clone's work folders: bring in the held work of other readers' rows first
    for d in HELD.iterdir() if HELD.exists() else []:
        for sub in ("out", "refute1"):
            if (d / sub).is_dir() and not (WORK / sub / d.name).exists():
                shutil.copytree(d / sub, WORK / sub / d.name)
    print(f"from {args.ref}: {len(missing)} added rows, {len(new)} steps, {len(later)} rows whose latest step is there; {save()}")


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("status")
    sub.add_parser("lanes")
    t = sub.add_parser("take")
    t.add_argument("--who", required=True)
    t.add_argument("--n", type=int, default=5)
    t.add_argument("--wave", type=int)
    t.add_argument("--keys")
    r = sub.add_parser("release")
    r.add_argument("key")
    r.add_argument("--who", required=True)
    q = sub.add_parser("requeue")
    q.add_argument("keys")
    q.add_argument("--who", required=True)
    q.add_argument("--note", required=True)
    s = sub.add_parser("show")
    s.add_argument("key")
    a = sub.add_parser("add")
    a.add_argument("key")
    a.add_argument("--note", required=True)
    a.add_argument("--from", dest="src")
    a.add_argument("--who", required=True)
    sub.add_parser("save")
    cu = sub.add_parser("cut")
    cu.add_argument("--from", dest="src", required=True)
    cu.add_argument("--n", type=int, default=100)
    cu.add_argument("--to")
    cp = sub.add_parser("copies")
    cp.add_argument("--who", required=True)
    cp.add_argument("--dry", action="store_true")
    sy = sub.add_parser("sync")
    sy.add_argument("--who", required=True)
    sy.add_argument("--ref", default="origin/main")
    sy.add_argument("--adopt", action="store_true", help="take REF's steps under your name: only for a database rebuilt from an older commit")
    args = ap.parse_args()
    if args.cmd == "save":
        return print(save())
    {"status": cmd_status, "lanes": cmd_lanes, "cut": cmd_cut, "take": cmd_take, "release": cmd_release, "requeue": cmd_requeue,
     "show": cmd_show, "add": cmd_add, "copies": cmd_copies, "sync": cmd_sync}[args.cmd](args)


if __name__ == "__main__":
    main()
