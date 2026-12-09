# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml", "eth-abi", "pycryptodome"]
# ///
"""Sweep signer-recipe cards for signed paths shut at their block (#373).

For each card: find the recover line its `recover` check cites in the verified source, walk to the external
non-view functions that reach it (callers up to 6 hops), collect the guards on each path (modifiers, require/if-revert
before the call, enclosing if-blocks), and evaluate the guards that depend only on contract state, block time or
constants, reading each state getter at the card's block with one eth_call at a time.

A card is `shut` when every entry path has a guard that is false at the block, `open` when some path has every
state guard true (or none), and `not-readable` otherwise (no source, no recover check, no entry, or a state guard
that cannot be read). Usage:
  ETH_RPC_URL=... uv run --with pyyaml python signer_guards.py LIST_OF_CARD_FILES OUT.tsv
Appends to OUT.tsv and skips cards already in it, so it can resume.
"""
import json, os, re, sys, time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3] if (Path(__file__).resolve().parents[3] / "tools").exists() else Path.cwd()
sys.path.insert(0, str(Path.cwd() / "tools"))
import yaml  # noqa: E402
import new_finding as nf  # noqa: E402
from verify import sources_of  # noqa: E402

CACHE = Path(os.environ.get("SRC_CACHE", "/tmp/src373"))
PAUSE = float(os.environ.get("READ_PAUSE", "0.08"))
RECOVER_RE = re.compile(r"recover|ecrecover|isValidSignatureNow|SignatureChecker", re.I)
UNITS = {"wei": 1, "gwei": 10**9, "ether": 10**18, "seconds": 1, "minutes": 60, "hours": 3600, "days": 86400, "weeks": 604800}

_reads = {}
NODE_ERRORS = []


def rpc(method, params):
    time.sleep(PAUSE)
    return nf.rpc(method, params)


def call_raw(addr, data, block):
    k = (addr, data, block)
    if k not in _reads:
        for attempt in range(2):
            try:
                _reads[k] = rpc("eth_call", [{"to": addr, "data": data}, hex(block)])
                break
            except Exception as e:
                _reads[k] = None
                if "revert" in str(e).lower():
                    break
                if attempt:
                    NODE_ERRORS.append(data[:10])
                time.sleep(2)
    return _reads[k]


_btime = {}


def block_time(block):
    if block not in _btime:
        _btime[block] = int(rpc("eth_getBlockByNumber", [hex(block), False])["timestamp"], 16)
    return _btime[block]


def strip_comments(text):
    out, i, n = [], 0, len(text)
    while i < n:
        if text.startswith("//", i):
            j = text.find("\n", i)
            j = n if j < 0 else j
            out.append(" " * (j - i)); i = j
        elif text.startswith("/*", i):
            j = text.find("*/", i + 2)
            j = n if j < 0 else j + 2
            out.append(re.sub(r"[^\n]", " ", text[i:j])); i = j
        elif text[i] in "\"'":
            q, j = text[i], i + 1
            while j < n and text[j] != q and text[j] != "\n":
                j += 2 if text[j] == "\\" else 1
            out.append(text[i:j + 1]); i = j + 1
        else:
            out.append(text[i]); i += 1
    return "".join(out)


class Src:
    def __init__(self, files):
        self.raw = {k: v.split("\n") for k, v in files.items() if re.search(r"\.(sol|vy)$", k)}
        self.lines = {k: strip_comments("\n".join(v)).split("\n") for k, v in self.raw.items()}
        self.funcs = []  # (file, name, start, body_start, end, header, kind)
        self.state, self.enums, self.structs, self.public = set(), {}, {}, set()
        for f, L in self.lines.items():
            self._scan(f, L)

    def _scan(self, f, L):
        depth, i = 0, 0
        while i < len(L):
            line = L[i]
            m = re.match(r"\s*(function|modifier)\s+(\w+)", line)
            if m:
                hdr, j, d, body = [], i, depth, None
                while j < len(L):
                    t = L[j]
                    if body is None:
                        k = t.find("{")
                        hdr.append(t if k < 0 else t[:k])
                        if k >= 0:
                            body = j
                        elif t.strip().endswith(";"):
                            break
                    d += t.count("{") - t.count("}")
                    if body is not None and d <= depth:
                        break
                    j += 1
                self.funcs.append((f, m.group(2), i, body, j, " ".join(x.strip() for x in hdr), m.group(1)))
                i = j + 1
                continue
            em = re.match(r"\s*enum\s+(\w+)\s*\{([^}]*)\}?", line)
            if em:
                body, j = em.group(2), i
                while "}" not in L[j] and j + 1 < len(L):
                    j += 1; body += L[j]
                body = body.split("}")[0]
                self.enums[em.group(1)] = [x.strip() for x in body.split(",") if x.strip()]
            sm = re.match(r"\s*struct\s+(\w+)", line)
            if sm:
                fields, j = [], i + 1
                while j < len(L) and "}" not in L[j]:
                    fm = re.match(r"\s*([\w\[\]\.]+(?:\s*\([^)]*\))?)\s+(\w+)\s*;", L[j])
                    if fm:
                        fields.append((fm.group(1), fm.group(2)))
                    j += 1
                self.structs[sm.group(1)] = fields
            if depth == 1:
                dm = re.match(r"\s*(mapping\s*\(.*\)|[\w\.]+(?:\[\d*\])*)\s+((?:public|private|internal|constant|immutable|override)\s+)*(\w+)\s*(=|;)", line)
                if dm and dm.group(1) not in ("return", "emit", "using", "event", "error", "delete"):
                    self.state.add(dm.group(3))
                    if re.search(r"\bpublic\b", line):
                        self.public.add(dm.group(3))
                    self.state_type = getattr(self, "state_type", {})
                    self.state_type[dm.group(3)] = dm.group(1)
            depth += line.count("{") - line.count("}")
            i += 1

    def host(self, f, line0):
        c = [x for x in self.funcs if x[0] == f and x[3] is not None and x[2] <= line0 <= x[4]]
        return min(c, key=lambda x: x[4] - x[2]) if c else None

    def callers(self, name):
        out = []
        for fn in self.funcs:
            if fn[3] is None or fn[1] == name:
                continue
            L = self.lines[fn[0]]
            for ln in range(fn[3], fn[4] + 1):
                t = L[ln] if ln != fn[3] else L[ln][L[ln].find("{"):]
                if re.search(r"(?<![\w.])" + name + r"\s*\(", t) or re.search(r"\bthis\." + name + r"\s*\(", t):
                    out.append((fn, ln))
                    break
            if fn[6] == "function" and re.search(r"\b" + name + r"\b(\s*\([^)]*\))?", fn[5]) and fn[1] != name:
                pass
        # functions that use NAME as a modifier
        for fn in self.funcs:
            if fn[6] == "function" and re.search(r"\)\s*[^{]*\b" + name + r"\b", fn[5]):
                out.append((fn, None))
        return out

    def stmt(self, f, ln):
        """The statement starting at line LN, joined until its parentheses balance (at most 12 lines)."""
        L, s, j = self.lines[f], "", ln
        while j < len(L) and j < ln + 12:
            s += " " + L[j].strip()
            if s.count("(") <= s.count(")") and (";" in s or "{" in s):
                break
            j += 1
        return s.strip()

    def path_guards(self, fn, call_ln):
        """Guards a call at CALL_LN inside FN must pass: (kind, expr, file, line). kind: require (expr must hold) or
        revert (expr must not hold)."""
        f, L, g = fn[0], self.lines[fn[0]], []
        for mod in re.findall(r"\b(\w+)\s*(?:\([^)]*\))?", fn[5].split(")", 1)[1] if ")" in fn[5] else ""):
            md = [x for x in self.funcs if x[6] == "modifier" and x[1] == mod and x[3] is not None]
            if md:
                g += self.body_guards(md[0], None, depth=1)
        g += self.body_guards(fn, call_ln)
        return g

    def body_guards(self, fn, stop, depth=0):
        f, L, g = fn[0], self.lines[fn[0]], []
        end = fn[4] if stop is None else stop
        stack = []  # [(cond or None, guards inside)]
        cur = []
        ln = fn[3]
        d0 = None
        pending_if = None
        while ln <= end:
            t = L[ln] if ln != fn[3] else L[ln][L[ln].find("{") + 1:]
            s = t.strip()
            if stop is None and s.startswith("_;"):
                break
            m = re.match(r"(require|assert)\s*\(", s)
            if m:
                st = self.stmt(f, ln)
                inner = st[st.find("(") + 1:]
                inner = top_split(inner, ",")[0] if "," in inner else inner.rsplit(")", 1)[0]
                cur.append(("require", inner, f, ln))
            im = re.match(r"(?:\}\s*else\s+)?if\s*\(", s)
            if im:
                st = self.stmt(f, ln)
                after_if = st[st.find("if") + 2:].lstrip()
                cond = balanced(after_if)
                rest = after_if[len(cond) + 2:].strip() if cond is not None else ""
                if cond is not None and re.match(r"(revert|\{?\s*revert)", rest):
                    cur.append(("revert", cond, f, ln))
                elif cond is not None and "{" in rest[:2]:
                    pending_if = ("if", cond, f, ln)
            elif re.match(r"\}\s*else\s*\{", s) and stack:
                pending_if = ("else", None, f, ln)
            if re.match(r"revert\b|throw\b", s) and stop is not None and not stack:
                pass
            # inline internal no-arg helpers of modifiers (OZ _requireNotPaused)
            if depth:
                for h in re.findall(r"\b(_\w+)\s*\(\s*\)\s*;", s):
                    hf = [x for x in self.funcs if x[1] == h and x[3] is not None]
                    if hf and depth < 3:
                        cur += self.body_guards(hf[0], None, depth + 1)
            for ch in t:
                if ch == "{":
                    if pending_if and pending_if[0] == "if":
                        stack.append((("require", pending_if[1], pending_if[2], pending_if[3]), cur)); cur = []
                    elif pending_if and pending_if[0] == "else":
                        stack.append((None, cur)); cur = []
                    else:
                        stack.append((None, cur)); cur = []
                    pending_if = None
                elif ch == "}":
                    if stack:
                        cond, outer = stack.pop()
                        if ln == end and stop is not None:
                            outer = outer + ([cond] if cond else []) + cur
                        cur = outer
            ln += 1
        out = []
        for cond, outer in stack:
            out += outer + ([cond] if cond else [])
        return out + cur


def balanced(s):
    s = s.lstrip()
    if not s.startswith("("):
        return None
    d = 0
    for i, ch in enumerate(s):
        d += ch == "("; d -= ch == ")"
        if d == 0:
            return s[1:i]
    return None


def top_split(s, sep):
    out, d, cur = [], 0, ""
    i = 0
    while i < len(s):
        ch = s[i]
        if ch in "([{": d += 1
        if ch in ")]}": d -= 1
        if d == 0 and s.startswith(sep, i):
            out.append(cur); cur = ""; i += len(sep); continue
        cur += ch; i += 1
    out.append(cur)
    return out


class Eval:
    def __init__(self, src, addr, block, fn_locals):
        self.src, self.addr, self.block, self.locals = src, addr, block, fn_locals
        self.read = {}

    def getter(self, name, args=""):
        data = "0x" + nf.sel(name + "()")
        r = call_raw(self.addr, data, self.block)
        if not r or r == "0x" or len(r) < 66:
            return None
        return r

    def value(self, tok):
        """int value of a state identifier, or raise KeyError. A private `_x` is read through a public `x()`."""
        if tok in self.read:
            return self.read[tok]
        if tok not in self.src.public:
            alias = tok.lstrip("_")
            if alias == tok or not any(fn[1] == alias and fn[6] == "function" and re.search(r"\b(public|external)\b", fn[5]) and "()" in fn[5].replace(" ", "")[:len(alias) + 12] for fn in self.src.funcs):
                raise KeyError(tok)
            tok_read = alias
        else:
            tok_read = tok
        r = self.getter(tok_read)
        if r is None:
            raise KeyError(tok)
        v = int(r[2:66], 16)
        self.read[tok] = v
        return v

    def fncall(self, name):
        key = name + "()"
        if key in self.read:
            return self.read[key]
        r = self.getter(name)
        if r is None and name.startswith("_"):
            r = self.getter(name.lstrip("_"))
        if r is None:
            raise KeyError(key)
        v = int(r[2:66], 16)
        self.read[key] = v
        return v

    def member(self, var, field):
        typ = getattr(self.src, "state_type", {}).get(var)
        if typ not in self.src.structs or var not in self.src.public:
            raise KeyError(var + "." + field)
        fields = self.src.structs[typ]
        if any(re.search(r"string|bytes\b|\[|mapping", t) for t, _ in fields):
            raise KeyError(var + "." + field)
        names = [n for _, n in fields]
        if field not in names:
            raise KeyError(var + "." + field)
        r = self.getter(var)
        if r is None:
            raise KeyError(var)
        i = names.index(field)
        w = r[2 + 64 * i: 2 + 64 * (i + 1)]
        if len(w) < 64:
            raise KeyError(var)
        return int(w, 16)

    def evaluate(self, expr):
        """(True/False, {name: value}) or (None, reason): None when it depends on a parameter or unreadable state."""
        e = expr.strip()
        if re.search(r"_status|_notEntered|reentr|_locked\b|\blocked\b|\bunlocked\b|\bentered\b|\b_?lock\b", e, re.I):
            return None, "param"
        for t0 in re.findall(r"(?<![\w.])([A-Za-z_]\w*)(?![\w(])(?!\s*\()", e):
            if t0 in ("true", "false", "now", "block", "address", "uint256", "uint", "payable") or t0 in UNITS or t0 in self.src.enums:
                continue
            if t0 not in self.src.state and t0 not in self.locals:
                return None, "param"
        if re.search(r"\?|\bmsg\.|\btx\.|\[|\bkeccak|\babi\.|\becrecover|\brecover|\bverify|\.length|\bbalanceOf|\bownerOf|\bowner\(\)\s*==\s*msg", e):
            return None, "param"
        vals = {}
        out = []
        toks = re.findall(r"0x[0-9a-fA-F]+|\d[\d_]*(?:\.\d+)?(?:e\d+)?|[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)*(?:\s*\(\s*\))?|&&|\|\||==|!=|<=|>=|[<>!()+\-*/%]|\S", e)
        for t in toks:
            t0 = re.sub(r"\s", "", t)
            if t0 in ("&&",): out.append(" and "); continue
            if t0 in ("||",): out.append(" or "); continue
            if t0 == "!": out.append(" not "); continue
            if t0 in ("==", "!=", "<=", ">=", "<", ">", "(", ")", "+", "-", "*", "%"): out.append(t0); continue
            if t0 == "/": out.append("//"); continue
            if re.fullmatch(r"0x[0-9a-fA-F]+", t0): out.append(str(int(t0, 16))); continue
            if re.fullmatch(r"\d[\d_]*", t0): out.append(t0.replace("_", "")); continue
            if re.fullmatch(r"\d[\d_]*(\.\d+)?e\d+", t0): out.append(str(int(float(t0.replace("_", ""))))); continue
            if t0 in UNITS: out.append("*" + str(UNITS[t0])); continue
            if t0 in ("true", "false"): out.append("1" if t0 == "true" else "0"); continue
            if t0 in ("block.timestamp", "now"): v = block_time(self.block); vals["block.timestamp"] = v; out.append(str(v)); continue
            if t0 == "block.number": out.append(str(self.block)); vals["block.number"] = self.block; continue
            if t0 in ("address", "uint256", "uint", "uint8", "uint32", "uint64", "int256", "bytes32", "payable"): continue
            m = re.fullmatch(r"(\w+)\.(\w+)", t0)
            if m and m.group(1) in self.src.enums:
                try:
                    out.append(str(self.src.enums[m.group(1)].index(m.group(2)))); continue
                except ValueError:
                    return None, "enum " + t0
            if m and m.group(1) in ("type",):
                return None, "type"
            try:
                if m:
                    base = self.locals.get(m.group(1), m.group(1))
                    if base not in self.src.state:
                        return None, "param"
                    v = self.member(base, m.group(2)); vals[t0] = v; out.append(str(v)); continue
                fm = re.fullmatch(r"(\w+)\(\)", t0)
                if fm:
                    if fm.group(1) in ("owner", "_msgSender"):
                        return None, "param"
                    v = self.fncall(fm.group(1)); vals[t0] = v; out.append(str(v)); continue
                if re.fullmatch(r"\w+", t0):
                    if t0 in self.src.state:
                        v = self.value(t0); vals[t0] = v; out.append(str(v)); continue
                    if t0 in self.src.enums or t0[0].isupper() and t0 not in self.src.state:
                        return None, "unknown " + t0
                    return None, "param"
            except KeyError as k:
                return None, "unreadable " + str(k)
            return None, "unknown " + t0
        try:
            return bool(eval("".join(out), {"__builtins__": {}})), vals
        except Exception:
            return None, "unparsed"


def card_info(path):
    t = Path(path).read_text()
    fm = yaml.safe_load(t.split("---")[1])
    return fm


def analyse(path):
    del NODE_ERRORS[:]
    fm = card_info(path)
    cid = fm["id"]; addr = fm["contract"]["address"]; block = int(fm["block"])
    row = {"id": cid, "address": addr, "block": block}
    rec = [c for c in fm.get("checks") or [] if "source" in c and c.get("id") == "recover"]
    rec = rec or [c for c in fm.get("checks") or [] if "source" in c and RECOVER_RE.search(str(c.get("has")))]
    if not rec:
        return {**row, "state": "not-readable", "note": "no recover source check"}
    c = rec[0]
    files = sources_of(c["source"], CACHE)
    if not files:
        return {**row, "state": "not-readable", "note": "no verified source"}
    src = Src(files)
    want = str(c["file"])
    names = [k for k in src.lines if k == want or k.endswith("/" + want) or Path(k).name == Path(want).name]
    if len(names) != 1:
        return {**row, "state": "not-readable", "note": f"{len(names)} files match {want}"}
    f = names[0]
    ln = int(c.get("line") or c["lines"][0]) - 1
    host = src.host(f, ln)
    if not host:
        return {**row, "state": "not-readable", "note": "recover line in no function"}
    # paths: list of (entry fn, [guards])
    paths, seen = [], set()
    frontier = [(host, ln, src.body_guards(host, ln) + ([x for x in src.body_guards(host, None) if x[3] > ln] if host[6] == "function" else []))]
    if host[6] == "modifier":
        frontier = [(host, ln, src.body_guards(host, ln))]
    for _ in range(7):
        nxt = []
        for fn, cl, guards in frontier:
            key = (fn[0], fn[2])
            if key in seen and len(seen) > 40:
                continue
            seen.add(key)
            hdr = fn[5]
            if fn[6] == "function" and re.search(r"\b(external|public)\b", hdr) and not re.search(r"\b(view|pure)\b", hdr):
                mods = []
                for mod in re.findall(r"\b(\w+)\b", hdr.split(")", 1)[1] if ")" in hdr else ""):
                    md = [x for x in src.funcs if x[6] == "modifier" and x[1] == mod and x[3] is not None]
                    if md:
                        mods += src.body_guards(md[0], None, depth=1)
                paths.append((fn, mods + guards))
            if fn[6] == "function" and fn[1] == "constructor":
                continue
            for cfn, cln in src.callers(fn[1]):
                if cln is None:  # fn is a modifier used by cfn: cfn's own top-level guards also apply
                    nxt.append((cfn, None, guards + src.body_guards(cfn, None))); continue
                if (cfn[0], cfn[2]) in seen:
                    continue
                g2 = src.body_guards(cfn, cln) + [x for x in src.body_guards(cfn, None) if x[3] > cln]
                if cfn[6] == "function" and fn[6] == "function":
                    pass
                nxt.append((cfn, cln, g2 + guards))
        frontier = nxt
        if not frontier:
            break
    if not paths:
        views = [fn for fn in src.funcs if (fn[0], fn[2]) in seen and fn[6] == "function" and re.search(r"\b(external|public)\b", fn[5])]
        if views:
            return {**row, "state": "open", "guard": "no state guard", "line": f"{views[0][0]}:{views[0][2] + 1}",
                    "note": f"only a view function reaches the recovery ({views[0][1]}): callers outside the contract use it"}
        return {**row, "state": "not-readable", "note": f"no external entry reaches {host[1]}"}
    ev = Eval(src, addr, block, {})
    shut_all, any_open, unreadable, first_shut, opened = True, False, [], None, []
    for fn, guards in paths[:8]:
        # local aliases of state structs: X memory y = stateVar;
        L = src.lines[fn[0]]
        ev.locals = {}
        for k in range(fn[3] or fn[2], fn[4] + 1):
            am = re.search(r"\b\w+\s+(?:memory|storage)\s+(\w+)\s*=\s*(\w+)\s*;", L[k])
            if am and am.group(2) in src.state:
                ev.locals[am.group(1)] = am.group(2)
        path_shut, path_unknown = None, False
        for kind, expr, gf, gl in guards:
            parts = top_split(expr, "&&") if kind == "require" else top_split(expr, "||")
            for p in parts:
                if not p.strip():
                    continue
                v, info = ev.evaluate(p)
                if v is None:
                    if info != "param":
                        path_unknown = True; unreadable.append((info, gf, gl))
                    continue
                if (kind == "require" and not v) or (kind == "revert" and v):
                    path_shut = (p.strip(), info, gf, gl, fn[1]); break
                opened.append((p.strip(), info, gf, gl))
            if path_shut:
                break
        if path_shut:
            first_shut = first_shut or path_shut
        else:
            shut_all = False
            if not path_unknown:
                any_open = True
    def fmt_vals(v):
        return ", ".join(f"{k}={x}" for k, x in v.items()) if isinstance(v, dict) else str(v)
    if shut_all and first_shut:
        g, v, gf, gl, en = first_shut
        return {**row, "state": "shut", "guard": g, "value": fmt_vals(v), "line": f"{gf}:{gl + 1}", "note": f"entry {en}; {len(paths)} entries"}
    if any_open:
        g = "; ".join(sorted({o[0] for o in opened}))[:300] or "no state guard"
        v = "; ".join(sorted({fmt_vals(o[1]) for o in opened}))[:300]
        lines = ", ".join(sorted({f"{o[2]}:{o[3] + 1}" for o in opened}))[:200]
        return {**row, "state": "open", "guard": g, "value": v, "line": lines, "note": f"{len(paths)} entries"}
    if NODE_ERRORS:
        del NODE_ERRORS[:]
        return {**row, "state": "not-readable", "note": "the node did not answer a read"}
    info, gf, gl = unreadable[0] if unreadable else ("", "", -1)
    return {**row, "state": "not-readable", "guard": info, "line": f"{gf}:{gl + 1}" if gf else "", "note": "a state guard could not be read" if unreadable else "no entry evaluated"}


COLS = ["id", "address", "block", "state", "guard", "value", "line", "note"]


def clean(x):
    return re.sub(r"\s+", " ", str(x if x is not None else "")).strip()


def main():
    cards = [l.strip() for l in open(sys.argv[1]) if l.strip()]
    out = Path(sys.argv[2])
    done = set()
    if out.exists():
        done = {l.split("\t")[0] for l in out.read_text().splitlines()[1:]}
    else:
        out.write_text("\t".join(COLS) + "\n")
    with out.open("a") as fh:
        for p in cards:
            cid = Path(p).stem
            if cid in done:
                continue
            try:
                r = analyse(p)
            except Exception as e:
                fm = card_info(p)
                r = {"id": cid, "address": fm["contract"]["address"], "block": fm["block"], "state": "not-readable", "note": "error " + type(e).__name__ + ": " + re.sub(r"https?://\S+", "<url>", str(e))[:80]}
            fh.write("\t".join(clean(r.get(c)) for c in COLS) + "\n"); fh.flush()
            print(cid, r["state"], clean(r.get("guard"))[:80], flush=True)


if __name__ == "__main__":
    main()
