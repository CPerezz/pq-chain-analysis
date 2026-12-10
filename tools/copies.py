# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml", "eth-abi", "pycryptodome"]
# ///
"""Copy cards: the cards of a code family's copies, written by script from the family's one reviewed card.

    ETH_RPC_URL=<node> uv run tools/copies.py PARENT --accounts FILE [--codes FILE] [--map FILE] [--write] [--list-only] [--only ADDRESS ...]
    uv run tools/copies.py --selftest
    uv run tools/copies.py --check-lists     the lists of copies against the cards (CI runs it)

PARENT is the id of a card in findings/ with a `contract.family`: a study family (code_family.csv.gz), or a 0x code
hash for code no study scanned; for a study family that code_family.csv.gz lacks, --codes FILE gives its code hashes
(one 0x hash per line, from the scan's flagged-codes table). FILE lists every address that ran the family's code at the parent's block, the
parent's own among them (one per line, or a TSV with an `address` column), as the study's account table or the
factories' creation logs give them. Every copy is read at the parent's block: an address created later gets no copy card.

  in use     its code, or its EIP-1167 target's, at the block is one of the family's codes
  asked      every check of the parent: a check on the parent's address is asked of the copy; an address the parent
             read from its own contract (a storage word, a call that answers an address) and its ETH balance are read
             from the copy at the same place, and every check that names them is asked with the copy's values;
             checks on other addresses are asked unchanged. --map gives a copy's own values that no read of the
             parent's finds (keys a factory stored under their own address): a TSV of address, card_value,
             copy_value, how; the card's checks that name them are asked with the copy's
  card       the parent's judgment and the checks that give the parent's result. A check that differs is left out
             with what rests on it, when that is the action, `whose`, notes or an Evidence bullet (a copy card may
             say less than its parent, never more); triage/<id>.md, a candidate, `related` naming the parent
  no card    when What happens, the justification or a header fact rests on a check that differs: the reason goes to
             results/copies/no-card.tsv, for a hand reading

Without --write nothing is written. --write writes the cards, the family's list
(studies/<study>/results/copies/<family>.txt: exactly the in-use addresses, whose count must be the parent's `copies`)
and the family's lines of no-card.tsv. --list-only writes the list, and a no-card line for each copy not yet asked.
"""

import argparse
import copy
import csv
import gzip
import json
import re
import sys
import tempfile
from datetime import date, datetime, timezone
from decimal import ROUND_DOWN, ROUND_HALF_UP, Decimal, localcontext
from pathlib import Path

import yaml

sys.path.insert(0, str(Path(__file__).resolve().parent))
import build  # noqa: E402
import new_finding as nf  # noqa: E402
import verify  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
MARK = "Written by script from the reviewed card of the same code"  # in the History of every copy card
MULTICALL = "0xca11bde05977b3631167028862be2a173976ca11"
# the parent's judgment, which a copy card repeats exactly (dotted: inside `contract` or `value`); `action` and `whose`
# too, or nothing when a check they rest on differs at the copy
SAME = ("severity", "justification", "category", "pattern", "study", "as_of", "block", "impact", "evidence_level", "sources",
        "contract.copies", "contract.family", "value.basis")
DROPPABLE = {"action", "whose", "notes"}  # parts a copy card leaves out when a check they rest on differs there
PENDING = "no copy card yet: tools/copies.py has not asked this copy the card's checks"


def kind_of(c: dict) -> str:
    return next(k for k in build.CHECK_KINDS if k in c)


def addr_of(v) -> str | None:
    """The address a word or an address string holds, when it looks like one (12 zero bytes, then a real address)."""
    try:
        x = verify.to_int(v)
    except (ValueError, TypeError):
        return None
    return "0x%040x" % x if x >> 160 == 0 and x >> 100 else None


def swap(v, m: dict):
    """V with every mapped address (0x form or bare hex, as in calldata) and every mapped amount replaced."""
    if isinstance(v, dict):
        return {k: (x if k in ("says", "for", "id", "file", "has", "fn") else swap(x, m)) for k, x in v.items()}
    if isinstance(v, list):
        return [swap(x, m) for x in v]
    if isinstance(v, bool):
        return v
    if isinstance(v, int):
        return m.get(("n", v), v)
    if isinstance(v, str):
        if v.isdigit() and ("n", int(v)) in m:
            return str(m[("n", int(v))])
        for old, new in m.items():
            if isinstance(old, str):
                v = re.sub(re.escape(old[2:]), new[2:], v, flags=re.I)
        return v
    return v


def short(a: str) -> str:
    return f"{a[:6]}…{a[-4:]}"


def eth_text(wei: int) -> str:
    """1.29, 0.005, 0.146: two decimals from 1 ETH up, else three significant digits."""
    d = Decimal(wei) / Decimal(10 ** 18)
    places = 2 if d >= 1 else 2 - d.adjusted()
    return format(d.quantize(Decimal(1).scaleb(-places), rounding=ROUND_HALF_UP).normalize(), "f")


def mapped_read(c0: dict, P: str) -> bool:
    """Is this check of the parent a read of a value the copy holds for itself (an address or its balance)?"""
    k = kind_of(c0)
    if k == "storage" and c0[k].lower() == P:
        return addr_of(c0["is"]) not in (None, P)
    if k == "call" and c0[k].lower() == P and str(c0.get("fn", "")).endswith("(address)") and "is" in c0:
        return addr_of(c0["is"]) not in (None, P)
    if k == "call" and c0[k].lower() == MULTICALL and "getEthBalance" in str(c0.get("fn", "")) and [a.lower() for a in c0.get("args") or []] == [P]:
        return True
    return False


def ask(head: dict, a: str, ctx: dict, want: dict, given: dict | None = None) -> tuple[list[dict], dict, dict]:
    """(the parent's checks as asked of copy A, the map parent value -> copy value, the checks whose result differs
    from WANT, the parent's own results by check id: {id: what it gave here})."""
    P, block = head["contract"]["address"].lower(), head["block"]
    m: dict = {P: a} | (given or {})

    def run(c):
        try:
            return verify.run_check(c, block, ctx)
        except Exception as e:  # noqa: BLE001 - a check that cannot run has not given the parent's result
            return verify.FAIL, f"could not run: {type(e).__name__}: {str(e)[:100]}"

    for c0 in head["checks"]:  # first the values the copy holds for itself, so that every other check can use them
        if mapped_read(c0, P):
            status, found = run(swap(c0, m))
            if status in (verify.OK, verify.FAIL) and not found.startswith("reverted"):
                if "getEthBalance" in str(c0.get("fn", "")):
                    was, now = verify.to_int(c0["is"]), int(found)
                    if was != now:
                        m[("n", was)] = now
                elif (old := addr_of(c0["is"])) and (new := addr_of(found)) and old != new:
                    m[old] = new
    asked, lost, shifts = [], {}, set()  # shifts: (file, lines moved) of the card's source texts found in the copy
    for c0 in head["checks"]:
        c = swap(c0, m)
        status, found = run(c)
        if mapped_read(c0, P) and status in (verify.OK, verify.FAIL) and not found.startswith("reverted"):
            k = kind_of(c0)
            if k == "call" and "getEthBalance" in str(c0["fn"]):
                c["is"] = int(found) if isinstance(c0["is"], int) else found
                c["says"] = f"ETH held at the block: {eth_text(int(found))} ETH" if int(found) else "it holds no ETH at the block"
                if int(found) != verify.to_int(c0["is"]) and "whose" in (c0.get("for") or []):
                    lost[("whose",)] = f"its balance, {eth_text(int(found))} ETH, is not the card's, on which whose money it is was judged"
            else:
                c["is"] = (addr_of(found) if len(str(c0["is"])) == 42 else found) if k == "call" else found
            status = verify.OK
        elif kind_of(c0) == "source" and status != want[c0["id"]] and (moved := relocate(c, ctx, shifts)):
            c = moved
            status, found = run(c)
            if status == want[c0["id"]]:
                shifts.add((c["file"], (c.get("line") or c["lines"][0]) - (c0.get("line") or c0["lines"][0])))
        if status != want[c0["id"]]:
            lost[c0["id"]] = f"{status}: {found}"
            if any(p not in DROPPABLE and not p.startswith("evidence-") for p in c0.get("for") or []):
                return asked, m, lost  # no card without this part: the remaining checks need not be asked
        asked.append(c)
    return asked, m, lost


def fatal(head: dict, lost: dict) -> list[str]:
    """Why no copy card can be written, from the checks that differ: each one a card's part other than those a copy
    card may leave out rests on."""
    by_id = {k["id"]: k for k in head["checks"]}
    return [f"check {i} gives {found[:60]} here, and the card's {', '.join(parts)} rest on it" for i, found in lost.items()
            if not isinstance(i, tuple) and (parts := [p for p in by_id[i].get("for") or [] if p not in DROPPABLE and not p.startswith("evidence-")])]


def relocate(c: dict, ctx: dict, shifts: set = frozenset()) -> dict | None:
    """The source check C pointed at the one place of the copy's own verified source that holds its text (a copy
    verified from another layout or file name), or None when no single place does. When the text stands in several
    places, the one moved by the same number of lines as another text of the card already found (SHIFTS: file, shift)."""
    files = verify.sources_of(c["source"], ctx.get("sources"))
    first, last = (c["line"], c["line"]) if c.get("line") is not None else c["lines"]
    n, want = last - first + 1, " ".join(str(c["has"]).split())
    split = {name: text.split("\n") for name, text in files.items()}
    within = lambda lines, i, k: want in " ".join(" ".join(lines[i:i + k]).split())  # noqa: E731
    # a place is the first window that holds the text: a window of n lines whose last n-1 lines do not hold it alone
    hits = [(name, i + 1) for name, lines in split.items() for i in range(len(lines)) if within(lines, i, n) and not within(lines, i + 1, n - 1)]
    if len(hits) > 1:  # a window's first line may sit up to a few lines above its text: the same layout, within 5 lines
        hits = [(name, start) for name, start in hits if any(f == name and abs(start - first - s) <= 5 for f, s in shifts)]
    if len(hits) != 1:
        return None
    name, start = hits[0]
    return {**c, "file": name, **({"line": start} if c.get("line") is not None else {"lines": [start, start + n - 1]})}


ETH_IN_TEXT = re.compile(r"(?<![\d.,])(\d{1,3}(?:,\d{3})+|\d+)(\.\d+)? ETH\b")


def shows(mt: re.Match, wei: int, loose: bool = True) -> bool:
    """Does the ETH amount MT of a text show WEI, as a card writes an amount: the exact value, or the value rounded
    (half up) or cut to the decimals written, with or without thousands separators and trailing zeros ("1.0", "0.50",
    "20,205.93")? LOOSE finds every such amount; otherwise (to replace it without touching other amounts) only the
    exact value and writings with two significant digits or more."""
    whole, frac = mt.group(1).replace(",", ""), (mt.group(2) or "")[1:]
    with localcontext() as ctx:
        ctx.prec = 80
        return _shows(whole, frac, wei, loose)


def _shows(whole: str, frac: str, wei: int, loose: bool) -> bool:
    x, d = Decimal(f"{whole}.{frac}" if frac else whole), Decimal(wei).scaleb(-18)
    if wei and x == 0:
        return False
    if x != d:
        if len(frac) > 18:  # a wei amount has at most 18 decimals: a longer text cannot be a rounding of it
            return False
        step = Decimal(1).scaleb(-len(frac))
        if x not in (d.quantize(step, rounding=ROUND_HALF_UP), d.quantize(step, rounding=ROUND_DOWN)):
            return False
    return loose or x == d or len((whole + frac).lstrip("0")) >= 2


def names_eth(t: str, wei: int, loose: bool = True) -> bool:
    return any(shows(mt, wei, loose) for mt in ETH_IN_TEXT.finditer(t))


def swap_eth(t: str, wei: int, new_wei: int) -> str:
    """T with every amount that shows WEI written as the copy's own, in the form eth_text gives."""
    return ETH_IN_TEXT.sub(lambda mt: f"{eth_text(new_wei)} ETH" if shows(mt, wei, loose=False) else mt.group(0), t)


def stale(t: str, m: dict, P: str) -> list[str]:
    """What T names of the parent that this copy holds differently, as prose or a link would show it."""
    out = []
    for old in m:
        if isinstance(old, str) and old != P:
            if re.search(rf"{re.escape(old[2:])}|{re.escape(old[:6])}(?:…|\.\.\.){re.escape(old[-4:])}", t, re.I):
                out.append(f"the card's {old}")
        elif isinstance(old, tuple) and (names_eth(t, old[1]) or re.search(rf"\b{old[1]}\b", t)):
            out.append(f"the card's balance ({eth_text(old[1])} ETH)")
    return out


def get(h: dict, dotted: str):
    v = h
    for part in dotted.split("."):
        v = (v or {}).get(part)
    return v


def follows(parent: dict, card: dict) -> list[str]:
    """How a copy card claims more than its parent: empty when it repeats the parent's judgment exactly."""
    out = [f"{k} differs" for k in SAME if get(card, k) != get(parent, k)]
    out += [f"{k} differs" for k in ("action", "value.whose") if get(card, k) not in (get(parent, k), None)]
    pc, cc = parent["contract"], card["contract"]
    title = card.get("title") or ""
    if cc.get("name") and pc.get("name"):
        title = title.replace(cc["name"], pc["name"])
    if title != parent.get("title"):
        out.append("title differs")
    if card.get("status") != "candidate":
        out.append("status is not candidate")
    if cc.get("upgradeable") != pc.get("upgradeable"):
        out.append("contract.upgradeable differs")
    if (cc.get("code") == "verified") != (pc.get("code") == "verified") or (cc.get("code") == "decompiled" and cc.get("code_url") != pc.get("code_url")):
        out.append("contract.code differs")
    theirs = {c["id"]: (kind_of(c), set(c.get("for") or [])) for c in parent.get("checks") or []}
    if any(c["id"] not in theirs or theirs[c["id"]][0] != kind_of(c) or not set(c.get("for") or []) <= theirs[c["id"]][1]
           for c in card.get("checks") or []):
        out.append("a check that is not the parent's (id, kind, or a part the parent's does not back)")
    if card.get("related") != [parent["id"]] or card.get("reviews"):
        out.append("related must name only the parent, and reviews stay empty")
    return out


def slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", str(text).lower()).strip("-") or "contract"


def dated(v, key: str = ""):
    """The header with its dates as YAML dates (build.py wants a date, not text)."""
    if isinstance(v, dict):
        return {k: dated(x, k) for k, x in v.items()}
    if isinstance(v, list):
        return [dated(x, key) for x in v]
    if key in ("as_of", "last", "date") and isinstance(v, str) and re.fullmatch(r"\d{4}-\d\d-\d\d", v):
        return date.fromisoformat(v)
    return v


def card(parent: dict, body: str, a: str, f: dict, parent_facts: dict, asked: list[dict], m: dict, h: str, today: str,
         lost: dict | None = None, how: str = "") -> tuple[str | None, str, list[str]]:
    """(id, file text, []) of copy A's card, or (None, "", what stops it). LOST: the parent's checks that give another
    result here, by id, with what they gave; the card leaves out every part that rests on one of them."""
    lost = lost or {}
    P, pc = parent["contract"]["address"].lower(), parent["contract"]
    c = copy.deepcopy(parent)
    cc, why = c["contract"], []
    backed = {x for k in parent["checks"] for x in k.get("for") or []}
    for key in ("name", "proxy_of", "upgradeable", "admin"):  # the tool's reading, as at the parent, else the card's mapped
        file_v, tool_v = pc.get(key) or "", parent_facts.get(key) or ""
        if str(file_v).lower() == str(tool_v).lower() or (key == "admin" and file_v == "none" and not tool_v):
            cc[key] = f.get(key) or (file_v if file_v == "none" else None)
        elif key in backed:
            cc[key] = swap(file_v, m)
        else:
            why.append(f"contract.{key}: the card says {file_v!r}, the tool reads {tool_v!r} at the card and nothing backs it")
    if cc.get("upgradeable") != pc.get("upgradeable"):
        why.append(f"upgradeable {cc.get('upgradeable')!r}, the card {pc.get('upgradeable')!r}")
    if bool(cc.get("admin") not in (None, "", "none")) != bool(pc.get("admin") not in (None, "", "none")):
        why.append(f"admin {cc.get('admin')!r}, the card {pc.get('admin')!r}")
    if bool(f["verified"]) != (pc["code"] == "verified"):
        why.append(f"its code is {'verified' if f['verified'] else 'not verified'}, the card's {pc['code']}")
    if pc["code"] == "decompiled" and Path(pc["code_url"]).stem.lower() not in (h.lower(), h[2:].lower()):
        why.append(f"code hash {h}, the decompiled code is {Path(pc['code_url']).stem}")
    if (parent.get("value") or {}).get("basis") != "held":
        why.append("the card's value is not what it holds")
    by_id = {k["id"]: k for k in parent["checks"]} | {k: {"for": list(k)} for k in lost if isinstance(k, tuple)}  # (part,): that part only
    gone = {p for i in lost for p in by_id[i].get("for") or []}
    why += fatal(parent, lost)
    if why:
        return None, "", why
    cc["address"] = a
    if pc["code"] != "decompiled":
        cc["code_url"] = f"https://etherscan.io/address/{a}#code"
    if cc.get("name") and pc.get("name"):
        c["title"] = parent["title"].replace(pc["name"], cc["name"])
    issue = parent["id"].split(f"-{P[2:10]}-", 1)[-1]
    c["id"] = f"{slug(cc.get('name') or 'contract')}-{a[2:10]}-{issue}"
    c["status"] = "candidate"
    c["value"]["usd"] = f["value_usd"]
    c["activity"] = {"txs_90d": None, "last": None}
    c["checks"], c["reviews"], c["related"] = [k for k in asked if k["id"] not in lost], [], [parent["id"]]
    for key in ("proxy_of", "admin"):
        if key not in pc and not cc.get(key):
            cc.pop(key, None)
    for k in ("repro", "duplicate_of"):
        c.pop(k, None)
    if "action" in gone:
        c["action"] = None
    if "whose" in gone:
        c["value"]["whose"] = None

    shown = body.split("\n## Reviewer notes\n", 1)[0]
    what, evidence = shown.split("\n## Evidence\n", 1)
    bullets = re.split(r"\n(?=- )", evidence.strip("\n"))
    kept = [b for n, b in enumerate(bullets, 1) if f"evidence-{n}" not in gone]
    if not kept:
        return None, "", [f"every Evidence bullet rests on a check that differs here ({', '.join(lost)})"]
    shown = what + "\n## Evidence\n\n" + "\n".join(kept) + "\n"

    def own(t: str) -> str:
        """T with the copy's values where the card states its own: its address, what it read from its contract, its ETH."""
        for old, new in m.items():
            if isinstance(old, str):
                t = re.sub(re.escape(old), new, t, flags=re.I).replace(short(old), short(new))
            else:
                t = swap_eth(t, old[1], new)
        return t
    shown = own(shown)
    if c.get("action") and stale(c["action"], m, P):
        c["action"] = None  # it names the card's own values: the copy's card says less
        gone.add("action")
        lost[("action",)] = "it names what the card's address holds, which this copy holds differently"
    for k in c["checks"]:
        if "says" in k:
            k["says"] = own(str(k["says"]))
        if k.get("for"):
            k["for"] = [p for p in k["for"] if p not in gone]
    c["checks"] = [k for k in c["checks"] if k.get("for") or not by_id[k["id"]].get("for")]
    texts = [shown, c["title"], c.get("justification") or "", c.get("action") or ""] + [str(k.get("says", "")) for k in c["checks"]]
    for what in dict.fromkeys(w for t in texts for w in stale(t, m, P)):
        why.append(f"its text names {what}, which this copy holds differently")
    for i in (x for x in lost if not isinstance(x, tuple)):  # a value only a dropped check read must not stay in what the card says
        v = by_id[i].get("is")
        wei = verify.to_int(v) if isinstance(v, (int, str)) and str(v).isdigit() and int(v) >= 10 ** 15 else None
        if (len(str(v)) >= 4 and any(re.search(rf"(?<![\w.]){re.escape(str(v))}(?![\w])", t) for t in texts)) or \
                (wei is not None and any(names_eth(t, wei) for t in texts)):
            why.append(f"its text states what check {i} read on the card, which differs here")
    if re.search(re.escape(P[2:10]), shown, re.I):
        why.append("its text still names the card's address in a form the script does not replace")
    why += follows(parent, c)
    if why:
        return None, "", why
    kept_ids = {k["id"] for k in c["checks"]}
    own = [k for k in parent["checks"] if mapped_read(k, P) and k["id"] in kept_ids]
    for k in c["checks"]:  # the registry's loader reads true/false as text; write them back as YAML booleans, as the card has them
        for key in ("absent", "reverts", "ok"):
            if k.get(key) in ("true", "false"):
                k[key] = k[key] == "true"
    notes = f"""
### Mechanism

The same code family as {P} ({"the same code" if h == parent_facts.get("code_hash") else f"code hash {h}"}), whose reviewed card ({parent["id"]}) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block {parent["block"]:,} and gave the card's result: those on the card's address of this address{f", the values it read from its contract ({', '.join(k['id'] for k in own)}) from this one" if own else ""}, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.{f"{chr(10)}- Given to the script for this address and asked through the card's checks that name them: {how}." if how else ""}{"".join(f"{chr(10)}- Left out here: " + (f"{i[0]}, because {found}." if isinstance(i, tuple) else f"check {i} and what rests on it ({', '.join(by_id[i].get('for') or [])}), because it gives {found[:80]}.") for i, found in lost.items())}{"".join(f"{chr(10)}- Left out with those parts: check {i}." for i in by_id if not isinstance(i, tuple) and i not in lost and i not in kept_ids)}

### History

- {today}: {MARK} ({parent["id"]}), by tools/copies.py; no reader has read this address.
"""
    head = yaml.safe_dump(dated(c), sort_keys=False, allow_unicode=True, width=110, default_flow_style=False)
    text = "---\n" + head + "---\n" + shown + "\n## Reviewer notes\n" + notes
    long = too_long(shown + "\n## Reviewer notes\n" + notes, c["title"])
    return (None, "", [f"with this copy's own values, {long}"]) if long else (c["id"], text, [])


def too_long(body: str, title: str) -> str:
    """What breaks the format's lengths (tools/build.py: a title 20 to 80, What happens 300, an Evidence bullet 200,
    the notes 3,000), or ""."""
    texts = {h: t.strip() for h, t in build.section_texts(body)[1]}
    bullets = re.findall(r"^- (.+(?:\n[ \t]+.+)*)", texts.get("Evidence", ""), re.M)
    out = [f"the title is {len(title)} characters"] if not 20 <= len(title) <= 80 else []
    out += [f"What happens is {len(texts['What happens'])} characters"] if len(texts.get("What happens", "")) > 300 else []
    out += [f"an Evidence bullet is {n} characters" for b in bullets if (n := len(" ".join(build.LINK.sub(r"\1", b).split()))) > 200]
    out += [f"the Reviewer notes are {len(texts['Reviewer notes'])} characters"] if len(texts.get("Reviewer notes", "")) > 3000 else []
    return "; ".join(out)


def facts_for(a: str, block: int, valuer) -> dict:
    """What tools/new_finding.py reads at copy A: its own code, proxy, owner and value, and whether Sourcify or
    Blockscout hold verified source for A itself. Never cached by code hash: copies of one code differ in the last."""
    return nf.read_facts(a, block, valuer=valuer)[0]


def family_codes(family: str, codes_file: Path | None = None) -> set[str]:
    """The code hashes of a family: those of CODES_FILE (one 0x hash per line: a family the study's table does not list, from the
    scan's own table of flagged codes), a study family's (code_family.csv.gz), or the one code hash it names."""
    if codes_file:
        return {x.lower() for x in codes_file.read_text().split() if re.fullmatch(r"0x[0-9a-fA-F]{64}", x)}
    if re.fullmatch(r"0x[0-9a-fA-F]{64}", family):
        return {family.lower()}
    with gzip.open(ROOT / "studies" / "eip-8151-impact" / "results" / "code_family.csv.gz", "rt") as fh:
        return {r["code_hash"].lower() for r in csv.DictReader(fh) if r["family"] == family}


def lists_dir(head: dict) -> Path:
    """Where a card's list of copies is published: under its study, or results/copies/ for a card no study flagged."""
    return ROOT / "studies" / head["study"] / "results" / "copies" if head.get("study") else ROOT / "results" / "copies"


def check_lists(root: Path = ROOT) -> tuple[list[str], list[str]]:
    """COPIES-LISTED, for CI: (problems, missing). A problem fails the check: a published list of copies
    (studies/*/results/copies/<family>.txt, or results/copies/) that is not a sorted list of distinct lowercase addresses, an
    address in two lists, a list whose count differs from its card's `copies` or lacks the card's own address, a list no card
    names. A missing list is only reported: once any list is published, a PQ-14 card of findings/ with copies above 1 and no
    list. Building one needs the study's alive table, which a lane reader does not have."""
    lists, seen, problems, missing = {}, {}, [], []
    for path in sorted(root.glob("studies/*/results/copies/*.txt")) + sorted(root.glob("results/copies/*.txt")):
        family, lines = path.stem, path.read_text().split("\n")
        if lines[-1] != "" or lines[:-1] != sorted(set(lines[:-1])) or not all(re.fullmatch(r"0x[0-9a-f]{40}", a) for a in lines[:-1]):
            problems.append(f"{path.relative_to(root)}: not a sorted list of distinct lowercase addresses")
        lists[family] = set(lines[:-1])
        for a in lists[family]:
            if seen.setdefault(a, family) != family:
                problems.append(f"{a} stands in the lists of {seen[a]} and {family}")
    used = set()
    for path in sorted(root.glob("findings/*.md")):
        head = path.read_text().split("\n---", 1)[0]
        get = lambda key: (re.search(rf"^  {key}: ['\"]?([^'\"\n]+)", head, re.M) or [None, None])[1]
        family, copies, address = get("family"), int(get("copies") or 1), (get("address") or "").lower()
        if family in lists:
            used.add(family)
            if len(lists[family]) != copies:
                problems.append(f"findings/{path.name}: copies is {copies}, its list has {len(lists[family])} addresses")
            if address not in lists[family]:
                problems.append(f"findings/{path.name}: its own address is not in its list")
        elif lists and copies > 1 and re.search(r"^pattern: PQ-14$", head, re.M):
            missing.append(f"findings/{path.name}: a PQ-14 card with {copies} copies and no list. Publish it: ETH_RPC_URL=<node> uv run "
                            f"tools/copies.py {path.stem} --accounts FILE --list-only --write (FILE: every address that runs the family's "
                            f"code at the card's block, the card's own included; add --codes FILE for a family code_family.csv.gz lacks)")
    problems += [f"list {f}: no card names this family" for f in sorted(set(lists) - used)]
    return problems, missing


def in_use(a: str, block: int, codes: set[str]) -> str | None:
    """The family's code hash that A runs at BLOCK (itself, or its EIP-1167 target), or None."""
    code = bytes.fromhex(nf.rpc("eth_getCode", [a, hex(block)])[2:])
    h = "0x" + nf.k256(code).hex() if code else ""
    if h in codes:
        return h
    clone = nf.CLONE.fullmatch(code.hex())
    if clone:
        target = bytes.fromhex(nf.rpc("eth_getCode", ["0x" + clone.group(1), hex(block)])[2:])
        th = "0x" + nf.k256(target).hex() if target else ""
        return th if th in codes else None
    return None


def accounts(path: Path) -> list[str]:
    text = path.read_text()
    headed = text.split("\n", 1)[0].split("\t")[0].strip() == "address"  # a TSV, or a one-column list headed "address"
    rows = list(csv.DictReader(text.splitlines(), delimiter="\t")) if headed else [{"address": x} for x in text.split()]
    return sorted({r["address"].strip().lower() for r in rows if r["address"].strip()})


def write_lists(out: Path, family: str, listed: list[str], no_card: dict[str, str]) -> None:
    out.mkdir(parents=True, exist_ok=True)
    (out / f"{family}.txt").write_text("".join(x + "\n" for x in listed))
    path, keep = out / "no-card.tsv", []
    if path.exists():
        keep = [line for line in path.read_text().split("\n")[1:] if line and line.split("\t")[0] != family]
    keep += [f"{family}\t{x}\t{no_card[x]}" for x in sorted(no_card)]
    path.write_text("family\taddress\twhy\n" + "".join(line + "\n" for line in sorted(keep)))


def main() -> int:
    if sys.argv[1:] == ["--selftest"]:
        return selftest()
    if sys.argv[1:] == ["--check-lists"]:
        problems, missing = check_lists()
        print("\n".join(problems + [f"not failing: {m}" for m in missing]) if problems or missing else "copies lists: ok")
        return 1 if problems else 0
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("parent")
    ap.add_argument("--accounts", type=Path, required=True)
    ap.add_argument("--codes", type=Path, help="the family's code hashes, one 0x hash per line, for a family code_family.csv.gz lacks")
    ap.add_argument("--write", action="store_true")
    ap.add_argument("--list-only", action="store_true")
    ap.add_argument("--only", nargs="*", help="ask only these addresses (the list still needs every one)")
    ap.add_argument("--map", type=Path, help="TSV address, card_value, copy_value, how: a copy's own values no read finds")
    args = ap.parse_args()
    head, body = build.split(ROOT / "findings" / f"{args.parent}.md", build.Problems())
    if head is None:
        sys.exit(f"no card findings/{args.parent}.md")
    pc, block = head["contract"], head["block"]
    P, family = pc["address"].lower(), pc.get("family")
    if not family:
        sys.exit("the card names no code family")
    codes = family_codes(family, args.codes)
    if not codes:
        sys.exit(f"no code hash is known for the family {family}: give them with --codes FILE")
    runs = {a: in_use(a, block, codes) for a in accounts(args.accounts)}
    listed = sorted(a for a, h in runs.items() if h)
    dropped = sorted(a for a, h in runs.items() if not h)
    print(f"{len(listed):,} in use at block {block:,}, {len(dropped):,} not" + "".join(f"\n  not in use: {x}" for x in dropped[:10]))
    if P not in listed or len(listed) != (pc.get("copies") or 1):
        sys.exit(f"the card's copies is {pc.get('copies')}, the in-use list has {len(listed)}" + ("" if P in listed else " and not the card's own address"))
    out = lists_dir(head)
    have = {line.split("\t")[1]: line.split("\t")[2] for line in (out / "no-card.tsv").read_text().split("\n")[1:] if line} \
        if (out / "no-card.tsv").exists() else {}
    mine = [t for p in ROOT.glob("triage/*.md") if MARK in (t := p.read_text()) and f"({head['id']})" in t]
    have_card = {m_.group(1) for t in mine if (m_ := re.search(r"\n  address: ['\"]?(0x[0-9a-f]{40})['\"]?\n", t))}
    carded = {x for x in listed if x in have_card}
    todo = [] if args.list_only else [x for x in listed if x != P and x not in carded and (not args.only or x in args.only)]
    no_card, written = {}, []
    if todo:
        ctx = {"sources": Path(tempfile.gettempdir()) / "pq-sources", "replays": {}}
        want = {c["id"]: verify.run_check(c, block, ctx)[0] for c in head["checks"]}
        if verify.FAIL in want.values():
            sys.exit(f"the card's own checks fail: {[k for k, v in want.items() if v == verify.FAIL]}")
        valuer = nf.Value(hex(block), nf.block_time(block)[1])
        # verified or not is asked of each address itself: copies of one code can differ (a source page is per address)
        parent_facts, _ = nf.read_facts(P, block)
        today = datetime.now(timezone.utc).date().isoformat()
    maps: dict[str, list] = {}
    for r in csv.DictReader(args.map.read_text().splitlines(), delimiter="\t") if args.map else []:
        maps.setdefault(r["address"].lower(), []).append((r["card_value"].lower(), r["copy_value"].lower(), r["how"]))
    for a in todo:
        given = {old: new for old, new, _ in maps.get(a, [])}
        asked, m, lost = ask(head, a, ctx, want, given)
        why = fatal(head, lost)
        if not why:
            f = facts_for(a, block, valuer)
            cid, text, why = card(head, body, a, f, parent_facts, asked, m, runs[a], today, lost, "; ".join(sorted({h_ for *_, h_ in maps.get(a, [])})))
        else:
            cid = None
        print(f"{a}: {'card ' + cid if cid else 'no card: ' + '; '.join(why)}", flush=True)
        if cid and args.write:
            path = ROOT / "triage" / f"{cid}.md"
            if path.exists() or (ROOT / "findings" / f"{cid}.md").exists():
                sys.exit(f"refusing to overwrite {cid}")
            path.write_text(text)
            written.append(cid)
        elif not cid:
            no_card[a] = "; ".join(why)[:300]
    if args.write:
        rest = {x: have.get(x, PENDING) for x in listed if x != P and x not in carded and x not in todo}
        write_lists(out, family, listed, rest | no_card)
    print(f"{len(written)} cards written, {len(no_card)} copies for a hand reading, {len(carded)} carded before")
    return 0


def selftest() -> int:
    """A copy card of the example PQ-14 card, from a copy that answers like the parent; then every field a copy could
    claim beyond its parent, changed one at a time: follows() must name each."""
    head, body = build.split(ROOT / "templates" / "examples" / "findings" / "contract-6880f6fd-fixed-gas-recovery.md", build.Problems())
    head["id"], head["contract"]["copies"], head["contract"]["family"] = "contract-6880f6fd-fixed-gas-recovery", 3, "0" * 32
    P, a = head["contract"]["address"], "0x" + "ab" * 20
    facts = {"name": "", "proxy_of": None, "upgradeable": "no", "admin": "", "verified": False, "value_usd": 7, "code_hash": "0x" + "11" * 32}
    asked = [swap(c, {P: a}) for c in head["checks"]]
    bad = []
    cid, text, why = card(head, body, a, facts, facts, asked, {P: a}, facts["code_hash"], "2026-12-09")
    if why or cid != "contract-abababab-fixed-gas-recovery" or P[2:] in text.split("\n## Reviewer notes\n")[0] or MARK not in text:
        bad.append(f"a faithful copy is refused or keeps the parent's address: {why}")
    got = yaml.load(text[4:text.find("\n---\n", 4)], Loader=build.Loader) if cid else {}
    mutations = {"severity": ("severity", "LOW"), "justification": ("justification", "x"), "category": ("category", "quantum-exposure"),
                 "pattern": ("pattern", "PQ-15"), "study": ("study", "other"), "block": ("block", 1), "impact": ("impact", "liveness"),
                 "action": ("action", "Do nothing."), "evidence": ("evidence_level", "source"), "sources": ("sources", []),
                 "copies": ("contract.copies", 4), "family": ("contract.family", "1" * 32), "whose": ("value.whose", "users"),
                 "basis": ("value.basis", "escrow"), "title": ("title", "Another title"), "status": ("status", "confirmed"),
                 "upgradeable": ("contract.upgradeable", "yes"), "code": ("contract.code", "verified"),
                 "related": ("related", []), "reviews": ("reviews", [{"who": "x"}])}
    for name, (field, value) in mutations.items():
        g = copy.deepcopy(got)
        *path, last = field.split(".")
        (g[path[0]] if path else g)[last] = value
        if not follows(head, g):
            bad.append(f"follows() missed a changed {name}")
    def degraded(for_, lose, extra_body=""):
        h2 = copy.deepcopy(head)
        h2["checks"].append({"id": "n", "nonce": P, "is": 123456, "says": "the card's nonce", "for": for_})
        return card(h2, body.replace("## Evidence", extra_body + "## Evidence", 1), a, facts, facts, asked + [{"id": "n", "nonce": a, "is": 123456}],
                    {P: a}, facts["code_hash"], "2026-12-09", {"n": "FAIL: 7"} if lose else {})
    cid, text, why = degraded(["action", "whose"], True)
    g = yaml.load(text[4:text.find("\n---\n", 4)], Loader=build.Loader) if cid else {}
    if why or g.get("action") is not None or any(k["id"] == "n" for k in g.get("checks") or []):
        bad.append(f"a copy whose check behind the action differs keeps the action or the check: {why}")
    if not degraded(["what"], True)[2]:
        bad.append("a copy whose check behind What happens differs got a card")
    if not degraded(["notes"], True, "Its nonce is 123456.\n\n")[2]:
        bad.append("a copy card states a value that only a differing check read")
    cid, text, _ = degraded(["evidence-1"], True)
    if not cid or text.split("\n## Evidence\n")[1].split("\n## Reviewer notes\n")[0].count("\n- ") != body.split("\n## Evidence\n")[1].split("\n## Reviewer notes\n")[0].count("\n- ") - 1:
        bad.append("a copy whose check behind an Evidence bullet differs keeps the bullet")
    for name, change in (("an extra check", lambda g: g["checks"].append({"id": "x", "nonce": a, "is": 1})),
                         ("a check of another kind", lambda g: g["checks"].__setitem__(0, {"id": g["checks"][0]["id"], "code": a, "is": "contract",
                                                                                            "for": g["checks"][0].get("for")}))):
        g = copy.deepcopy(got)
        change(g)
        if not follows(head, g):
            bad.append(f"follows() missed {name}")
    owner, other = "0x" + "12" * 20, "0x" + "34" * 20
    cid, text, why = card(head, body.replace("bridge", f"bridge run by {short(owner)}", 1), a, facts, facts, asked, {P: a, owner: other},
                          facts["code_hash"], "2026-12-09")
    if not cid or short(other) not in text or short(owner) in text:
        bad.append(f"a value the copy read for itself is not put in place of the card's in what it says: {why}")
    h3, bal = copy.deepcopy(head), {"id": "bal", "call": MULTICALL, "fn": "getEthBalance(address)(uint256)", "args": [P], "is": "546000000000000000",
                                    "says": "it holds 0.546 ETH", "for": ["action"]}
    h3["checks"].append(bal)
    h3["action"] = "Withdraw its 0.55 ETH before EIP-8151 activates."
    cid, text, why = card(h3, body.replace("## Evidence", "It holds 0.546 ETH.\n\n## Evidence", 1), a, facts, facts,
                          asked + [bal | {"args": [a], "is": "72441510303053600"}], {P: a, ("n", 546 * 10 ** 15): 72441510303053600},
                          facts["code_hash"], "2026-12-09")
    if not cid or "0.55 ETH" in text or "0.546 ETH" in text or "0.0724 ETH" not in text:
        bad.append(f"a copy card states the card's balance, in some rounding, as its own: {why}")
    amount = lambda wei, text_: [mt.group(0) for mt in ETH_IN_TEXT.finditer(text_) if shows(mt, wei)]  # noqa: E731
    for wei, text_ in ((999999870000000000, "it holds 1.0 ETH"), (499207954877667560, "it holds 0.50 ETH"),
                       (20205930730000000483328, "it holds 20,205.93 ETH"), (1000 * 10 ** 18, "it holds 1,000 ETH"),
                       (546123450000000000, "It holds 0.54612345 ETH."), (123456789123456789, "about 0.12345679 ETH"),
                       (123456789123456789, "exactly 0.123456789123456789 ETH"), (740000000000000000, "it holds 0.74 ETH, or 0.7 ETH")):
        if not amount(wei, text_):
            bad.append(f"a parent balance of {wei} wei, written as {text_!r}, is not found in a copy's text")
    if amount(499207954877667560, "it holds 0.2 ETH and 3 ETH and 0 ETH") or amount(546 * 10 ** 15, "546 ETH, 5,460 ETH"):
        bad.append("another amount is taken for the parent's balance")
    if swap_eth("it holds 0.50 ETH and 0.2 ETH; 20,205.93 ETH", 499207954877667560, 5 * 10 ** 16) != "it holds 0.05 ETH and 0.2 ETH; 20,205.93 ETH":
        bad.append("a rounded balance is not replaced by the copy's own, or another amount is touched")
    if swap_eth("its 0.02 ETH stays; 0.5 ETH", 2 * 10 ** 16, 0) != "its 0 ETH stays; 0.5 ETH":
        bad.append("an exact balance of one significant digit is not replaced, or other text is touched")
    cid, _, why = card(h3, body.replace("## Evidence", "It holds 0.546 ETH." + " x" * 120 + "\n\n## Evidence", 1), a, facts, facts,
                       asked + [bal | {"args": [a], "is": "899000000"}], {P: a, ("n", 546 * 10 ** 15): 899000000}, facts["code_hash"], "2026-12-09")
    if cid or not any("characters" in w for w in why):
        bad.append("a copy card whose own values make What happens longer than the format allows was written")
    th = copy.deepcopy(head)
    th["title"] = "A" * 74 + " Wallet"  # with the copy's own name in place of the card's: over 80 characters
    th["contract"]["name"] = "Wallet"
    cid, _, why = card(th, body, a, facts | {"name": "WalletWithAVeryLongName"}, facts | {"name": "Wallet"}, asked, {P: a},
                       facts["code_hash"], "2026-12-09")
    if cid or not any("title" in w for w in why):
        bad.append(f"a copy card whose title, with the copy's own name, is over 80 characters was written: {why}")
    # the per-address read: two copies of one code, only one of which has a source page of its own
    real = (nf.rpc, nf.verification, nf.storage, nf.call)
    nf.rpc = lambda method, params: "0x" + "60" * 4 if method == "eth_getCode" else "0x0"
    nf.storage, nf.call, nf.verification = lambda *_: bytes(32), lambda *_: None, lambda x: (x == a, "Seen" if x == a else "")
    try:
        got = [facts_for(x, 26438999, None) for x in (a, "0x" + "cd" * 20)]
    finally:
        nf.rpc, nf.verification, nf.storage, nf.call = real
    if got[0]["code_hash"] != got[1]["code_hash"] or [bool(g["verified"]) for g in got] != [True, False]:
        bad.append("two copies of one code did not each get their own verified status")
    h2 = copy.deepcopy(head)
    h2["justification"] += f" Its owner is {owner}."
    _, _, why = card(h2, body, a, facts, facts, asked, {P: a, owner: other}, facts["code_hash"], "2026-12-09")
    if not any("names the card's" in w for w in why):
        bad.append("a card whose justification names a value the copy holds differently was written")
    _, _, why = card(head, body, a, facts | {"verified": True}, facts, asked, {P: a}, facts["code_hash"], "2026-12-09")
    if not why:
        bad.append("a verified copy of an unverified card was written")
    hv = copy.deepcopy(head)
    hv["contract"]["code"] = "verified"
    _, _, why = card(hv, body, a, facts, facts | {"verified": True}, asked, {P: a}, facts["code_hash"], "2026-12-09")
    if not why:
        bad.append("a copy with no verified source of its own was written as verified, like its card")
    if swap({"call": P, "args": [P], "data": "0x1234" + P[2:].upper()}, {P: a}) != {"call": a, "args": [a], "data": "0x1234" + a[2:]}:
        bad.append("swap() missed an address")
    fetch = verify.sources_of
    verify.sources_of = lambda *_: {"flat/W.sol": "x\nrequire(ok);\ny\nfoo(a,\n  b);\nz"}
    try:
        one = relocate({"id": "s", "source": a, "file": "W.sol", "line": 90, "has": "require(ok);"}, {})
        two = relocate({"id": "s", "source": a, "file": "W.sol", "lines": [90, 91], "has": "foo(a, b);"}, {})
        moved = relocate({"id": "s", "source": a, "file": "W.sol", "lines": [90, 91], "has": "require(ok);"}, {})
        twice = {"id": "s", "source": a, "file": "W.sol", "line": 40, "has": "require(ok);"}
        verify.sources_of = lambda *_: {"W.sol": "require(ok);\n" + "x\n" * 30 + "require(ok);\nz"}
        blind, seen = relocate(twice, {}), relocate(twice, {}, {("W.sol", -8)})
    finally:
        verify.sources_of = fetch
    if (one or {}).get("line") != 2 or (one or {}).get("file") != "flat/W.sol" or (two or {}).get("lines") != [4, 5] or (moved or {}).get("lines") != [2, 3]:
        bad.append(f"relocate() did not find the one place of a moved source text: {one}, {two}, {moved}")
    if blind is not None or (seen or {}).get("line") != 32:
        bad.append(f"relocate() picked one of two places blindly, or not the one moved like the card's other texts: {blind}, {seen}")
    h = "0x" + "Ab" * 32
    if family_codes(h) != {h.lower()}:
        bad.append("a family given as a code hash does not mean that one code")
    with tempfile.TemporaryDirectory() as d:
        r = Path(d)
        (r / "findings").mkdir()
        (r / "studies" / "s" / "results" / "copies").mkdir(parents=True)
        (r / "results" / "copies").mkdir(parents=True)
        card_ = lambda name, fam, n, pat: (r / "findings" / f"{name}.md").write_text(
            f"---\nid: {name}\npattern: {pat}\ncontract:\n  address: '0x{name[-1] * 40}'\n  copies: {n}\n  family: {fam}\n---\nbody\n")
        card_("a-1", "f1", 2, "PQ-14")
        card_("b-2", "f2", 2, "PQ-14")
        (r / "studies" / "s" / "results" / "copies" / "f1.txt").write_text("0x" + "2" * 40 + "\n0x" + "9" * 40 + "\n")
        found, missing = check_lists(r)
        if not any("a-1.md" in x and "own address" in x for x in found) or found and len(found) != 1:
            bad.append(f"check_lists() missed a list without its card's own address: {found}")
        if len(missing) != 1 or not ("b-2.md" in missing[0] and "no list" in missing[0] and "--list-only" in missing[0]):
            bad.append(f"check_lists() did not report (only) a PQ-14 card with copies and no list: {missing}")
        card_("c-3", "f3", 1, "PQ-14")
        (r / "results" / "copies" / "f3.txt").write_text("0x" + "3" * 40 + "\n0x" + "9" * 40 + "\n")
        found, _ = check_lists(r)
        if not any("stands in the lists" in x for x in found) or not any("copies is 1, its list has 2" in x for x in found):
            bad.append(f"check_lists() missed an address in two lists or a list of the wrong size: {found}")
    with tempfile.TemporaryDirectory() as d:
        (Path(d) / "c.txt").write_text(f"{h}\n0x{'cd' * 32}\nnot a hash\n")
        if family_codes("1" * 32, Path(d) / "c.txt") != {h.lower(), "0x" + "cd" * 32}:
            bad.append("a family given with --codes is not the hashes of that file")
    if lists_dir({"study": ""}) != ROOT / "results" / "copies" or lists_dir({"study": "s"}) != ROOT / "studies" / "s" / "results" / "copies":
        bad.append("a card's list of copies is not published under its study, or under results/copies/ with none")
    with tempfile.TemporaryDirectory() as d:
        heads = {"headed list": "address\n0xAB\n0xcd\n", "headed TSV": "address\tusd\n0xAB\t1\n0xcd\t2\n", "plain list": "0xAB\n0xcd\n"}
        for name, text in heads.items():
            (Path(d) / "a.tsv").write_text(text)
            if accounts(Path(d) / "a.tsv") != ["0xab", "0xcd"]:
                bad.append(f"accounts() misread a {name}: {accounts(Path(d) / 'a.tsv')}")
    print("copies selftest: " + ("ok" if not bad else "FAILED" + "".join(f"\n  {b}" for b in bad)))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
