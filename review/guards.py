"""The guards on a signed path, read at the block, for the signer and shortcut recipes (review/signer.py, review/recipes.py).

Ported from the guard walk of Parithosh's sweep of the signer recipe's cards (#373, result in #389): the script
review/sweeps/signer_guards.py at commit 88513df8ec2aa205efa51288ab91204f0f58448d on work/373-sweep-script, by
parithosh:01a257b2-46d3. The sweep found 596 of 3,267 signer cards whose signed path was shut at their block.

From the line that recovers a signature, walk to the external functions that are not view and reach it (callers up to
six hops), and collect the guards on each path: the modifiers, the require and if-revert lines of every function on the
way (in the function that recovers, those after the recovery too), and the if-blocks around the call. Each guard is
split into its parts, and each part is:
- passed over when it is the signature check itself (it recovers, verifies, or names the recovered address) or a
  reentrancy lock;
- passed over when it reads only the caller's own inputs (arguments, msg.sender, block time against an argument): the
  caller meets it. An if-block around the recovery that branches on an argument is not evaluated;
- read at the block when it reads only stored state, constants and the block: a public getter, a private `_x` through
  a public `x()`, a function without arguments that returns one value, a constant written as a number in the source;
- read as holding when it compares the caller with a stored address that is not zero (`msg.sender == owner`);
- passed over when it is a used-key mark a fresh key meets (`!used[hash]`, `nonce == nonces[signer]`).
Anything else is not read and names the reason: a gate picked by a mapping or array entry, a part mixing an argument
with stored state, a call with arguments, a field of a stored struct, a value no getter returns, a local variable
computed from state. A path is shut when one part is false, not read when a part could not be read, else open.
Storage slots are not read from the layout: a private variable without a getter is not read, and its path goes to a
reader. Vyper is not walked.
"""

import re

import new_finding as nf  # noqa: E402  (the registry's tools, on sys.path through the package)

RECOVERY = re.compile(r"\b\w*(?:recover|Recover|verif|Verif|[sS]ignature|isValidSig)\w*\s*\(")
LOCK = re.compile(r"_status|_notEntered|reentr|_locked\b|\blocked\b|\bunlocked\b|\bentered\b|\b_?lock\b", re.I)
UNITS = {"wei": 1, "gwei": 10**9, "ether": 10**18, "seconds": 1, "minutes": 60, "hours": 3600, "days": 86400, "weeks": 604800}
CASTS = re.compile(r"^(?:address|payable|u?int\d*|bytes\d*|bool|string|keccak256|sha256|type|abi\.\w+)$")
CALLER = re.compile(r"\bmsg\.sender\b|\b_?msgSender\(\s*\)|\btx\.origin\b")
WORDS = {"true", "false", "now", "this", "msg", "tx", "block", "abi", "type", "address", "payable", "bool", "string"} | set(UNITS)
VALUE = re.compile(r"^(?:bool|address|address payable|u?int\d*|bytes(?:[1-9]|[12]\d|3[0-2])|[A-Z]\w*)$")  # one ABI word (a capitalised name: an enum or a contract)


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
    out, d, cur, i = [], 0, "", 0
    while i < len(s):
        ch = s[i]
        d += ch in "([{"; d -= ch in ")]}"
        if d == 0 and s.startswith(sep, i):
            out.append(cur); cur = ""; i += len(sep); continue
        cur += ch; i += 1
    out.append(cur)
    return out


def declarations(files):
    """(file, kind, name, bases, first, last) of every contract, library and interface of the Solidity files: 0-based
    lines of the declaration and of its closing brace, and the bases named after `is`, without constructor arguments."""
    out = []
    for f, lines in files:
        if not f.endswith(".sol"):
            continue
        L = [re.sub(r'"(?:[^"\\\n]|\\.)*"|\'(?:[^\'\\\n]|\\.)*\'', '""', x) for x in strip_comments("\n".join(lines)).split("\n")]
        i = 0
        while i < len(L):
            m = re.match(r"\s*(?:abstract\s+)?(contract|library|interface)\s+(\w+)\b", L[i])
            if not m:
                i += 1
                continue
            head, j = L[i][m.end():], i
            while "{" not in head and j + 1 < len(L):
                j += 1
                head += " " + L[j]
            if "{" not in head:
                break
            bm = re.search(r"\bis\b(.*)", head[:head.find("{")], re.S)
            bases = [re.sub(r"\(.*", "", b, flags=re.S).strip().split(".")[-1] for b in top_split(bm.group(1), ",")] if bm else []
            depth, k, text = 0, j, L[j][L[j].find("{"):]
            while True:
                depth += text.count("{") - text.count("}")
                if depth <= 0 or k + 1 >= len(L):
                    break
                k += 1
                text = L[k]
            out.append((f, m.group(1), m.group(2), [b for b in bases if b], i, k))
            i = k + 1
    return out


def scope(files, target):
    """FILES with every contract that TARGET (the contract the address runs, its verified source's compilation target)
    neither is nor inherits blanked out, line numbers kept, so that a signed path is read only in the code the address
    runs: a verified source can hold other contracts, with entry points the address does not have (#543). Libraries,
    interfaces and free functions stay. FILES as they are when they declare no Solidity contract (Vyper); None when no
    Solidity contract is named TARGET, or when TARGET or a contract it inherits is declared in more than one file."""
    decl = declarations(files)
    if not any(d[1] == "contract" for d in decl):
        return files
    named = {}
    for d in decl:
        named.setdefault(d[2], []).append(d)
    if not target or not any(d[1] == "contract" for d in named.get(target, [])):
        return None
    keep, todo = set(), [target]
    while todo:
        n = todo.pop()
        if n not in keep:
            keep.add(n)
            todo += [b for d in named.get(n, []) for b in d[3]]
    if any(len(named.get(n, [])) > 1 for n in keep):
        return None  # one name declared twice, of any kind (a contract, a library, an interface): which one the address runs is for a reader
    cut = {}
    for f, kind, name, _, first, last in decl:
        if kind == "contract" and name not in keep:
            cut.setdefault(f, []).append((first, last))
    return [(f, ["" if any(a <= i <= b for a, b in cut.get(f, ())) else x for i, x in enumerate(lines)]) for f, lines in files]


ELEMENTARY = re.compile(r"address|bool|string|bytes(?:[1-9]|[12]\d|3[0-2])?|u?int(?:\d{1,3})?")


def signature(files, name, head, file=None, line=None):
    """The ABI signature `name(types)` of a function, from its header (in FILE at 0-based LINE) and the types its source
    declares: a struct as a tuple, an enum as uint8, a contract, interface or library as address, a user-defined value
    type as its own type, an array length named by a constant as its number. A struct name resolves as the compiler
    does here: the one a qualifier names, else the one declared beside the function (its contract, then its file), else
    the only definition; None when a type is none of these, so that no check is written for a signature it cannot know."""
    decl = declarations(files)

    def container(f, ln):
        inside = [d for d in decl if d[0] == f and d[4] <= ln <= d[5]]
        return min(inside, key=lambda d: d[5] - d[4])[2] if inside else None
    structs, consts, udvt, enums, names = {}, {}, {}, set(), set()
    for f, lines in files:
        if not f.endswith(".sol"):
            continue
        t = strip_comments("\n".join(lines))
        for m in re.finditer(r"\bstruct\s+(\w+)\s*\{([^}]*)\}", t):
            members = [" ".join(x.split()[:-1]) for x in m.group(2).split(";") if len(x.split()) > 1]
            structs.setdefault(m.group(1), []).append((f, container(f, t.count("\n", 0, m.start())), members))
        consts.update((k, int(v.replace("_", ""))) for k, v in re.findall(r"\bu?int\d*\s+(?:\w+\s+)*?constant\s+(?:\w+\s+)*?(\w+)\s*=\s*([\d_]+)\s*;", t))
        udvt.update(re.findall(r"\btype\s+(\w+)\s+is\s+(\w+)\s*;", t))
        enums.update(re.findall(r"\benum\s+(\w+)", t))
        names.update(re.findall(r"\b(?:contract|interface|library)\s+(\w+)", t))

    def abi(t, ctx, seen=()):
        m = re.fullmatch(r"\s*([\w.]+)\s*((?:\[\s*\w*\s*\]\s*)*)", " ".join(w for w in t.split() if w not in ("memory", "calldata", "storage", "payable")))
        if not m:
            return None
        qual, base = m.group(1).rsplit(".", 1) if "." in m.group(1) else (None, m.group(1))
        dims = ""
        for n in re.findall(r"\[\s*(\w*)\s*\]", m.group(2)):
            if n and not n.isdigit() and n not in consts:
                return None
            dims += f"[{consts.get(n, n)}]"
        base = {"uint": "uint256", "int": "int256", "byte": "bytes1"}.get(base, base)
        if ELEMENTARY.fullmatch(base):
            out = base
        elif base in udvt:
            out = abi(udvt[base], ctx, seen)
        elif base in enums:
            out = "uint8"
        elif base in structs and base not in seen:
            c = structs[base]
            pick = ([x for x in c if qual and x[1] == qual] or [x for x in c if not qual and x[0] == ctx[0] and x[1] == ctx[1]]
                    or [x for x in c if not qual and x[0] == ctx[0]] or (c if len({tuple(x[2]) for x in c}) == 1 else []))
            if not pick:
                return None
            parts = [abi(x, (pick[0][0], pick[0][1]), seen + (base,)) for x in pick[0][2]]
            out = None if not parts or None in parts else "(" + ",".join(parts) + ")"
        elif base in names:
            out = "address"
        else:
            return None
        return out + dims if out else None

    m = re.search(rf"\bfunction\s+{re.escape(name)}\s*(\()", head)
    inner = balanced(head[m.start(1):]) if m else None
    if inner is None:
        return None
    ctx = (file, container(file, line) if file is not None and line is not None else None)
    types = []
    for param in filter(str.strip, top_split(inner, ",")):
        words = [w for w in param.split() if w not in ("memory", "calldata", "storage", "payable")]
        if len(words) > 1 and re.fullmatch(r"[A-Za-z_]\w*", words[-1]):
            words = words[:-1]  # the parameter's name
        t = abi(" ".join(words), ctx)
        if t is None:
            return None
        types.append(t)
    return f"{name}({','.join(types)})"


class Src:
    """Functions, modifiers, state variables and enums of the Solidity files, comments blanked, line numbers kept."""

    def __init__(self, files):
        self.raw = {k: v for k, v in files if k.endswith(".sol")}
        self.lines = {k: strip_comments("\n".join(v)).split("\n") for k, v in self.raw.items()}
        self.funcs = []  # (file, name, start, body_start, end, header, kind), 0-based lines
        self.state, self.fixed, self.enums, self.public, self.type, self.literal = set(), set(), {}, set(), {}, {}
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
                self.enums[em.group(1)] = [x.strip() for x in body.split("}")[0].split(",") if x.strip()]
            if depth == 1:
                dm = re.match(r"\s*(mapping\s*\(.*\)|[\w.]+(?:\s+payable)?(?:\[\d*\])*)\s+((?:(?:public|private|internal|constant|immutable|override)\s+)*)(\w+)\s*(=\s*([^;]*))?;", line)
                if dm and dm.group(1) not in ("return", "emit", "using", "event", "error", "delete"):
                    name = dm.group(3)
                    (self.fixed if re.search(r"\b(constant|immutable)\b", dm.group(2)) else self.state).add(name)
                    if "public" in dm.group(2):
                        self.public.add(name)
                    self.type[name] = dm.group(1)
                    if dm.group(5) is not None:
                        self.literal[name] = dm.group(5).strip()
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
        for fn in self.funcs:  # functions that use NAME as a modifier
            if fn[6] == "function" and re.search(r"\)\s*[^{]*\b" + name + r"\b", fn[5]):
                out.append((fn, None))
        return out

    def stmt(self, f, ln, head=None):
        """The statement starting at line LN, joined until its parentheses balance (at most 12 lines). HEAD overrides
        line LN's own text (the text after an opening brace shares a line with a one-line modifier's declaration)."""
        L, s, j = self.lines[f], "", ln
        while j < len(L) and j < ln + 12:
            s += " " + (head if j == ln and head is not None else L[j]).strip()
            if s.count("(") <= s.count(")") and (";" in s or "{" in s):
                break
            j += 1
        return s.strip()

    def modifier_guards(self, fn):
        g = []
        for mod in re.findall(r"\b(\w+)\b", fn[5].split(")", 1)[1] if ")" in fn[5] else ""):
            md = [x for x in self.funcs if x[6] == "modifier" and x[1] == mod and x[3] is not None]
            if md:
                g += self.body_guards(md[0], None, depth=1)
        return g

    def body_guards(self, fn, stop, depth=0):
        """Guards a call at line STOP inside FN must pass (the whole body when STOP is None): (kind, expr, file, line, scope).
        kind: require (expr must hold), revert (expr must not hold), if (an if-block around the call: expr must hold).
        scope: the function whose names the expression is in. A callee's guard is lifted into FN's scope, its parameters
        replaced by FN's arguments, unless it names a local of the callee, which FN does not know: it then keeps the
        callee's scope, where such a guard stays unread. A callee's guard behind an early `return` runs only when that
        return is not taken, which the walk does not follow: it comes back as kind `unread`, saying why."""
        f, L = fn[0], self.lines[fn[0]]
        end = fn[4] if stop is None else stop
        stack, cur, pending, closed = [], [], None, None  # closed: (negations before it, own condition) of the last if-block that closed
        behind = None  # line of an early return in a callee: what follows runs only when it is not taken

        def add(kind, expr, gf, gl, gx):
            cur.append((kind, expr, gf, gl, gx) if behind is None or kind == "unread" else
                       ("unread", f"a guard behind the early return at line {behind + 1} of {fn[1]} runs only when that return is not taken", gf, gl, gx))
        ln = fn[3]
        while ln <= end:
            t = L[ln] if ln != fn[3] else L[ln][L[ln].find("{") + 1:]
            s = t.strip()
            if stop is None and s.startswith("_;"):
                break
            sh = shielded(s)  # string literals blanked: a `;`, a brace or a guard word inside one is no statement
            seen = set()  # offsets in s of the guard words read below; any other `require(`, `assert(` or `if (` of the line is not followed
            if re.match(r"(require|assert)\s*\(", s):
                seen.add(0)
                cond = first_arg(self.stmt(f, ln, head=t))
                if cond is None:
                    add("unread", UNBALANCED, f, ln, fn)
                else:
                    add("require", cond, f, ln, fn)
            im = re.match(r"(\}\s*)?(else\s+)?if\s*\(", s)
            if im:
                seen.add(re.search(r"\bif\s*\(", s).start())
                st = self.stmt(f, ln, head=t)
                after = st[st.find("if") + 2:].lstrip()
                cond = balanced(after)
                rest = after[len(cond) + 2:].strip() if cond is not None else ""
                nxt = next((L[k].strip() for k in range(ln + 1, min(ln + 4, len(L))) if L[k].strip()), "")
                # an early return gates the path only in a function on it: in a callee (depth > 0) it ends the callee, and
                # the caller goes on (OpenZeppelin's EIP712._domainSeparatorV4 returns its cached separator that way)
                ends = stops(depth)
                if cond is not None and (re.match(r"\{?\s*" + ends, rest) or (rest.startswith("{") and len(rest) < 2 and re.match(ends, nxt))):
                    add("revert", cond, f, ln, fn)
                    word = revert_word(sh, re.search(r"\bif\s*\(", s).start(), cond)
                    if word is not None:
                        seen.add(word)
                elif cond is not None and rest.startswith("{"):
                    negs = (closed[0] + [closed[1]]) if im.group(2) and closed else []
                    pending = ("if", " && ".join([f"!({n})" for n in negs] + [f"({cond})"]), negs + [cond])
            elif re.match(r"\}?\s*else\s*\{", s) and closed:
                pending = ("if", " && ".join(f"!({n})" for n in closed[0] + [closed[1]]), None)
            if s and not re.match(r"\}?\s*else\b", s) and not im:
                closed = None if not s.startswith("}") else closed
            for o in later(sh):  # `x = 1; require(p);`: a statement after a `;` that no brace precedes, read as a statement of its own
                u = s[o:]
                if re.match(r"(require|assert)\s*\(", u):
                    seen.add(o)
                    cond = first_arg(self.stmt(f, ln, head=u))
                    if cond is None:
                        add("unread", UNBALANCED, f, ln, fn)
                    else:
                        add("require", cond, f, ln, fn)
                elif re.match(r"if\s*\(", u):
                    seen.add(o)
                    after = self.stmt(f, ln, head=u)[2:].lstrip()
                    cond = balanced(after)
                    if cond is not None and re.match(r"\{?\s*" + stops(depth), after[len(cond) + 2:].strip()):
                        add("revert", cond, f, ln, fn)
                        word = revert_word(sh, o, cond)
                        if word is not None:
                            seen.add(word)
                    else:
                        add("unread", NOT_FOLLOWED, f, ln, fn)
            if any(m.start() not in seen and not RECOVERY.search(statement(sh, m.start())) for m in GUARD_WORD.finditer(sh)):
                add("unread", NOT_FOLLOWED, f, ln, fn)  # a guard after a brace, under an `if (c)` or a loop: whether it holds for the call is not followed
            for m in CALL_STMT.finditer(s):
                h, argtext = m.group(1), m.group(2)
                if h in KEYWORDS:
                    continue
                hf = [x for x in self.funcs if x[1] == h and x[3] is not None and x[6] == "function" and re.search(r"\b(internal|private)\b", x[5])]
                if hf and depth < 3 and (stop is None or ln < stop):
                    alias = dict(zip(param_order(hf[0][5]), (a.strip() for a in top_split(argtext, ",")))) if argtext.strip() else {}
                    mine = set(locals_of(self, hf[0]))
                    for kind, expr, gf, gl, gx in self.body_guards(hf[0], None, depth + 1):
                        sx = substitute(expr, alias) if kind != "unread" else expr
                        if (hf[0][1] in SAFE_MATH and gx == hf[0] and kind != "unread" and width_check(expr, hf[0], self)
                                and bounds_input(expr, hf[0], self, alias, fn)):
                            continue  # Compound's arithmetic helpers: a width or underflow bound on what the caller passes in, never a switch
                        lift = gx == hf[0] and not any(re.search(rf"\b{re.escape(n)}\b", expr) for n in mine)
                        add(kind, sx, gf, gl, fn if lift else gx)
            for ch in t:
                if ch == "{":
                    stack.append((pending, cur)); cur = []
                    pending = None
                elif ch == "}" and stack:
                    cond, outer = stack.pop()
                    if cond:
                        closed = (cond[2][:-1], cond[2][-1]) if cond[2] else None
                    cur = outer + ([("if", cond[1], f, ln, fn)] if cond and ln == end and stop is not None else []) + cur
            if depth and behind is None and re.search(r"(?:^|[;{})]|\belse)\s*return\b", s):
                behind = ln  # a callee's return in any branch or block, first or after a statement (#807)
            ln += 1
        out = []
        for cond, outer in stack:
            out += outer + ([("if", cond[1], f, cond_line(L, fn, cond), fn)] if cond else [])
        return out + cur


def cond_line(L, fn, cond):
    """The line of the if that opened a block: the last `if (` line whose text holds the block's own condition."""
    own = re.sub(r"\s", "", cond[2][-1]) if cond[2] else ""
    return next((k for k in range(fn[4], fn[2] - 1, -1) if re.search(r"\bif\s*\(", L[k]) and own[:20] in re.sub(r"\s", "", L[k])), fn[2])

GUARD_WORD = re.compile(r"(?<![\w.])(?:require|assert|if)\s*\(")
UNBALANCED = "the arguments of a require or assert do not balance on its lines"
NOT_FOLLOWED = "a guard shares its line with a brace, a loop or an `if (c)`, or follows a statement the walk does not split: whether it holds for the call is not followed"


def stops(depth):
    """The statements an `if (c)` may end in for the walk to read c as a requirement that c does not hold: a revert, `require(false`
    and `assert(false` (the same, written as `if (to == address(0)) require(false, \"zero\")`), and in the function the
    recovery is in, a return (a callee's return only ends the callee)."""
    return r"(revert|throw|require\s*\(\s*false|assert\s*\(\s*false" + ("" if depth else "|return") + r")\b"


def shielded(s):
    """S with the text inside string literals blanked to x, the same length: a `;` or a guard word in a message is no statement."""
    return re.sub(r'"(?:[^"\\]|\\.)*"|\'(?:[^\'\\]|\\.)*\'', lambda m: m.group(0)[0] + "x" * (len(m.group(0)) - 2) + m.group(0)[-1], s)


def later(s):
    """Offsets in S, a line with its strings blanked, where a statement starts after a `;` outside parentheses with no brace
    before it: the later statements of `x = 1; require(p);`. After a brace the statement is inside a block."""
    out, depth, brace = [], 0, False
    for i, ch in enumerate(s):
        depth += ch in "(["
        depth -= ch in ")]"
        brace = brace or ch in "{}"
        if ch == ";" and depth <= 0 and not brace:
            j = i + 1
            while j < len(s) and s[j] in " \t":
                j += 1
            if j < len(s):
                out.append(j)
    return out


def first_arg(st):
    """The condition of the `require(` or `assert(` that the statement text ST starts with: its first argument, found by
    balanced parentheses, so that a second statement on the line is no part of it. None when they do not balance."""
    args = balanced(st[st.find("("):])
    return None if args is None else top_split(args, ",")[0]


def revert_word(sh, at, cond):
    """The offset in the line SH of the `require` or `assert` that follows the `if (COND)` starting at AT, when it follows
    directly (`if (c) require(false, m)`: the walk read it as the revert it is), else None."""
    m = re.compile(r"\s*(require|assert)\s*\(").match(sh, sh.index("(", at) + len(cond) + 2)
    return m.start(1) if m else None


def statement(sh, at):
    """The statement of the line SH (strings blanked) that holds offset AT: the text between the nearest `;`, `{` or `}` before
    it and the next one after it."""
    a = max(sh.rfind(c, 0, at) for c in ";{}") + 1
    b = min((j for j in (sh.find(c, at) for c in ";{}") if j >= 0), default=len(sh))
    return sh[a:b]


def apart(src, f, ln, expr, recovered):
    """Whether the guard EXPR, read on the line LN that holds the recovery, stands in a statement that holds neither the
    recovery nor a local it set: such a guard is read, not skipped with the line (`require(a); require(b); recover(..)` on
    one line). False when EXPR is not found in the line, a guard that runs on to the next line: it is skipped with the line."""
    line = re.sub(r"\s+", " ", src.lines[f][ln])
    want = re.sub(r"\s+", " ", expr).strip()
    sh = shielded(line)
    found = [m.start() for m in re.finditer(re.escape(want), line)] if want else []
    holds = [bool(RECOVERY.search(statement(sh, at))) or any(re.search(rf"\b{re.escape(r)}\b", statement(sh, at)) for r in recovered) for at in found]
    return bool(found) and not all(holds)


KEYWORDS = {"require", "assert", "revert", "emit", "return", "if", "for", "while", "delete", "unchecked", "do"}
SAFE_MATH = {"safe32", "safe96", "add96", "sub96"}  # COMP's, UNI's and Nouns' arithmetic helpers: the widths and underflows of their arguments
NUMBER_WORD = re.compile(r"u?int\d*|type")  # `max` of `type(uint96).max` follows a dot and is no word; a bare `max` is a name


def words(e):
    """The names expression E uses: not a member after a dot, nothing inside a string literal."""
    return re.findall(r"(?<![\w.])[A-Za-z_]\w*", re.sub(r'"(?:[^"\\\n]|\\.)*"|\'(?:[^\'\\\n]|\\.)*\'', '""', e))


def inputs(fn, src):
    """FN's parameters, and its locals computed from them alone, numbers and the arithmetic helpers (`uint96 amount =
    safe96(rawAmount, "..")`)."""
    known, loc = set(params(fn[5])), locals_of(src, fn)
    grew = True
    while grew:
        grew = False
        for n, e in loc.items():
            used = words(e)
            if n not in known and used and all(w in known or NUMBER_WORD.fullmatch(w) or w in SAFE_MATH for w in used):
                known.add(n)
                grew = True
    return known


def width_check(expr, fn, src):
    """Whether EXPR, a guard of the arithmetic helper FN in FN's own names, orders FN's inputs and numbers (`n < 2**96`,
    `b <= a`, add96's `c >= a` with `c = a + b`): a width or underflow bound, not a condition passed through
    (`require(ok)` with `ok` an argument such as `paused == 0`: #807), a name of stored state (`max`, a `paused` flag),
    an equality, or a guard that names nothing (a constant)."""
    used, known = words(expr), inputs(fn, src)
    return (bool(used) and re.search(r"[<>]", expr.replace("<<", "").replace(">>", "")) is not None
            and all(w in known or NUMBER_WORD.fullmatch(w) for w in used))


def bounds_input(expr, helper, src, alias, caller):
    """Whether EXPR, a width or underflow bound of HELPER (width_check), bounds something CALLER passes in: a parameter
    of HELPER it depends on, directly or through HELPER's locals (add96's `c = a + b`), gets an argument (ALIAS) that
    names one of CALLER's inputs. Compound's `sub96(srcRepOld, amount)` and `add96(dstRepOld, amount)` in
    `_moveDelegates` do (#746). A bound on stored state alone can shut the path and is read: `safe96(supply)` with
    supply at 2**96, `sub96(closeTime, block.timestamp)`, `sub96(paused, 2)` (#897)."""
    deps, todo, loc = set(), words(expr), locals_of(src, helper)
    while todo:
        w = todo.pop()
        if w not in deps:
            deps.add(w)
            todo += words(loc.get(w, ""))
    mine = inputs(caller, src)
    return any(w in mine for p in deps if p in alias for w in words(alias[p]))


CALL_STMT = re.compile(r"(?<![\w.])([_a-zA-Z]\w*)\s*\(([^;{}]*)\)\s*;")


def param_order(header):
    """The parameter names of a function or modifier header, in order."""
    inner = balanced(header[header.find("("):]) if "(" in header else ""
    return [re.findall(r"\w+", p)[-1] for p in top_split(inner or "", ",") if len(re.findall(r"\w+", p)) > 1]


def params(header):
    """The parameter names of a function or modifier header."""
    return set(param_order(header))


def substitute(expr, alias):
    """EXPR with each of ALIAS's parameter names replaced by its bound call-site argument text (parenthesised unless
    the argument is itself a plain name, number or member access)."""
    if not alias:
        return expr
    def repl(m):
        val = alias.get(m.group(0))
        if val is None:
            return m.group(0)
        return val if re.fullmatch(r"[\w.\[\]]+|\d[\d_]*|0x[0-9a-fA-F]+", val) else f"({val})"
    return re.sub(r"\b[A-Za-z_]\w*\b", repl, expr)


def locals_of(src, fn):
    """Local variables of FN: name -> the expression it is set to."""
    out = {}
    for k in range(fn[3] or fn[2], fn[4] + 1):
        for m in re.finditer(r"\b[\w.]+(?:\[\])?\s+(?:memory\s+|storage\s+|calldata\s+)?(\w+)\s*=\s*([^;]*);", src.lines[fn[0]][k]):
            out.setdefault(m.group(1), m.group(2))
    return out


class Reader:
    """Reads stored values at the block: one eth_call at a time, each kept."""

    def __init__(self, src, address, block, call=None, time=None):
        block = int(block, 16) if isinstance(block, str) else block  # the shortcut recipe passes its block as hex (PIN), the signer recipe as an int
        self.src, self.address, self.block = src, address, block
        self.call = call or (lambda to, data: nf.call(to, data, hex(block)))
        self.time = time or (lambda: nf.block_time(block)[1])
        self.seen = {}

    def returns(self, name):
        """The one ABI value type a getter NAME() returns, or None."""
        if name in self.src.type:
            t = self.src.type[name]
            return t if VALUE.match(t) and not t.startswith("mapping") else None
        fn = [x for x in self.src.funcs if x[1] == name and x[6] == "function" and re.search(r"\b(public|external)\b", x[5])
              and re.search(r"\(\s*\)", x[5][:x[5].find(")") + 1])]
        m = fn and re.search(r"returns\s*\(\s*([\w.]+(?:\s+payable)?)(?:\s+\w+)?\s*\)", fn[0][5])
        return m.group(1) if m and VALUE.match(m.group(1)) else None

    def get(self, name):
        """(value, how) of a stored variable or a function without arguments; KeyError when no getter answers."""
        if name in self.seen:
            return self.seen[name]
        if self.src.literal.get(name) and name in self.src.fixed:
            v = number(self.src.literal[name])
            if v is not None:
                self.seen[name] = (v, {"constant": name})
                return self.seen[name]
        for getter in dict.fromkeys([name, name.lstrip("_")]):
            t = self.returns(getter) if getter in self.src.public or getter not in self.src.type else None
            if not t:
                continue
            raw = self.call(self.address, nf.sel(getter + "()"))
            if raw is None or len(raw) != 32:
                continue
            v = int.from_bytes(raw, "big")
            abi = "bool" if t == "bool" else "address" if t.startswith("address") or (t[0].isupper() and t not in self.src.enums) else "uint256"
            self.seen[name] = (v, {"fn": f"{getter}()({abi})", "is": bool(v) if abi == "bool" else "0x%040x" % v if abi == "address" else v})
            return self.seen[name]
        raise KeyError(name)


def number(text):
    """A constant written as a number (with units, `*` and `**`), or None."""
    t = text.strip()
    if not re.fullmatch(r"[\d_xa-fA-F\s.*()e+]+(?:\s*(?:wei|gwei|ether|seconds|minutes|hours|days|weeks))?|[\d_]+\s*(?:wei|gwei|ether|seconds|minutes|hours|days|weeks)", t):
        return None
    for u, n in UNITS.items():
        t = re.sub(rf"\b{u}\b", f"*{n}", t)
    try:
        v = eval(t.replace("_", ""), {"__builtins__": {}})
        return int(v) if isinstance(v, (int, float)) else None
    except Exception:
        return None


def part(p, kind, src, fn, reader, recovered):
    """One part of a guard: ("pass", why) | ("holds" | "fails", reads) | ("unread", why)."""
    e = re.sub(r"\s+", " ", p.strip())
    if RECOVERY.search(e) or any(re.search(rf"\b{re.escape(r)}\b", e) for r in recovered):
        return "pass", "the signature check"
    if LOCK.search(e):
        return "pass", "a reentrancy lock"
    args, loc = params(fn[5]), locals_of(src, fn)
    state, argy, unknown = [], False, []
    if re.search(r"\b(?:msg|tx)\.\w+|\b_?msgSender\(\s*\)", e):
        argy = True
    for m in re.finditer(r"(?<![\w.])([A-Za-z_]\w*)(?:\s*\.\s*(\w+))?(\s*\()?(\s*\[)?", e):
        name, member, called, indexed = m.group(1), m.group(2), m.group(3), m.group(4)
        if name in ("msg", "tx", "_msgSender", "msgSender") or name in WORDS and name not in ("now", "block"):
            continue
        if name in ("now", "block"):
            continue  # the block's own values
        if name in src.enums:
            if member not in src.enums[name]:
                return "unread", f"a value of {name} not in its declaration"
            continue
        if member and not called and member == "length" and name in args:
            argy = True; continue
        if called and CASTS.match(name):
            continue
        if called:
            if member:
                return "unread", f"a call to another contract or library ({name}.{member})"
            if not re.match(r"\(\s*\)", e[m.end() - 1:]):
                return "unread", f"a call with arguments ({name})"
            state.append(name); continue
        if member and not (name in args and not indexed):
            return "unread", f"a field of a stored struct or a member ({name}.{member})"
        if indexed:
            if name in src.state:
                if used_mark(e, name):
                    return "pass", "a used-key mark a fresh key meets"
                return "unread", f"a gate picked by a mapping or array entry ({name}[...])"
            if name in args:
                argy = True; continue
        if name in args:
            argy = True
        elif name in loc:
            if re.search(r"\(|\[", loc[name]) and not re.fullmatch(r"[\w\s,()+\-*/.]*", loc[name]) or any(
                    w in src.state or w in src.fixed for w in re.findall(r"\b[A-Za-z_]\w*\b", loc[name])) or re.search(r"\w\s*\(", loc[name]):
                if RECOVERY.search(loc[name]):
                    return "pass", "the signature check"
                return "unread", f"a local value computed from state ({name})"
            argy = True
        elif name in src.state or name in src.fixed:
            state.append(name)
        else:
            unknown.append(name)
    if unknown:
        return "unread", f"a name the walk does not place ({unknown[0]})"
    if state and argy:
        caller = re.fullmatch(r"(?:\b(?:msg\.sender|tx\.origin|_?msgSender\(\s*\))\s*==\s*(\w+)(?:\s*\(\s*\))?|(\w+)(?:\s*\(\s*\))?\s*==\s*(?:msg\.sender|tx\.origin|_?msgSender\(\s*\)))", e)
        if caller:
            try:
                v, how = reader.get(caller.group(1) or caller.group(2))
            except KeyError:
                return "unread", f"no getter answers for {caller.group(1) or caller.group(2)}"
            return ("holds" if v else "fails"), [(caller.group(1) or caller.group(2), v, how)]
        return "unread", "it mixes an argument with stored state"
    if not state:
        if argy and kind == "if":
            return "unread", "a branch on an argument"
        if argy or kind != "if" and not re.search(r"\bblock\.|\bnow\b", e) and not re.search(r"\d", e):
            return "pass", "the caller's own inputs"
    return evaluate(e, src, reader)


def used_mark(e, name):
    """`!m[k]`, `m[k] == false|0` or `x == m[k]` (a nonce): a key never used before passes."""
    idx = rf"{re.escape(name)}\s*(?:\[[^\]]*\])+(?:\s*\+\+)?"
    return bool(re.fullmatch(rf"!\s*{idx}|{idx}\s*==\s*(?:false|0)|\w+\s*==\s*{idx}|{idx}\s*==\s*\w+", e))


def evaluate(e, src, reader):
    """("holds" | "fails", reads) of a part on stored state, constants and the block; ("unread", why) otherwise."""
    out, reads = [], []
    toks = re.findall(r"0x[0-9a-fA-F]+|\d[\d_]*(?:\.\d+)?(?:e\d+)?|[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)*(?:\s*\(\s*\))?|&&|\|\||==|!=|<=|>=|\*\*|[<>!()+\-*/%]|\S", e)
    for t in toks:
        t0 = re.sub(r"\s", "", t)
        try:
            if t0 == "&&": out.append(" and ")
            elif t0 == "||": out.append(" or ")
            elif t0 == "!": out.append(" not ")
            elif t0 in ("==", "!=", "<=", ">=", "<", ">", "(", ")", "+", "-", "*", "%", "**"): out.append(t0)
            elif t0 == "/": out.append("//")
            elif re.fullmatch(r"0x[0-9a-fA-F]+", t0): out.append(str(int(t0, 16)))
            elif re.fullmatch(r"\d[\d_]*", t0): out.append(t0.replace("_", ""))
            elif re.fullmatch(r"\d[\d_]*(\.\d+)?e\d+", t0): out.append(str(int(float(t0.replace("_", "")))))
            elif t0 in UNITS: out.append("*" + str(UNITS[t0]))
            elif t0 in ("true", "false"): out.append("1" if t0 == "true" else "0")
            elif t0 in ("block.timestamp", "now"): out.append(str(reader.time()))
            elif t0 == "block.number": out.append(str(reader.block))
            elif CASTS.match(t0): continue
            elif re.fullmatch(r"(\w+)\.(\w+)", t0) and t0.split(".")[0] in src.enums: out.append(str(src.enums[t0.split(".")[0]].index(t0.split(".")[1])))
            elif re.fullmatch(r"\w+(\(\))?", t0):
                v, how = reader.get(t0.removesuffix("()"))
                reads.append((t0, v, how)); out.append(str(v))
            else:
                return "unread", f"a term the walk does not evaluate ({t0})"
        except KeyError as k:
            return "unread", f"no getter answers for {k.args[0]}"
    try:
        return ("holds" if eval("".join(out), {"__builtins__": {}}) else "fails"), reads
    except Exception:
        return "unread", "an expression the walk does not evaluate"


def walk(files, file, line, address, block, skip=(), call=None, time=None):
    """The entry paths to the recovery on FILE:LINE (1-based), each with its state and the guards read on it; or a reason
    when there is no path. skip: (file, line) of the signature check itself, which is passed over."""
    src = Src(files)
    if file not in src.lines:
        return "the recovery is not in Solidity source: the guard walk reads Solidity only"
    ln = line - 1
    host = src.host(file, ln)
    if not host:
        return "the recovery is in no function the guard walk finds"
    guards = src.body_guards(host, ln) + ([x for x in src.body_guards(host, None) if x[3] > ln and x[0] == "require"] if host[6] == "function" else [])
    frontier, paths, seen = [(host, guards)], [], set()
    for _ in range(7):
        nxt = []
        for fn, gs in frontier:
            if (fn[0], fn[2]) in seen:
                continue
            seen.add((fn[0], fn[2]))
            hdr = fn[5]
            if fn[6] == "function" and not re.search(r"\b(internal|private|view|pure|constant)\b", hdr):
                paths.append((fn, src.modifier_guards(fn) + gs))
            for cfn, cln in src.callers(fn[1]):
                if cln is None:  # FN is a modifier CFN uses
                    nxt.append((cfn, gs + src.body_guards(cfn, None)))
                elif (cfn[0], cfn[2]) not in seen:
                    nxt.append((cfn, src.body_guards(cfn, cln) + [x for x in src.body_guards(cfn, None) if x[3] > cln and x[0] == "require"] + gs))
        frontier = nxt
        if not frontier:
            break
    if not paths:
        return f"no external function that changes state reaches the recovery in {host[1]}"
    reader = Reader(src, address, block, call, time)
    skip = {(f, n - 1) for f, n in skip} | {(file, ln)}
    out = []
    for fn, gs in paths[:20]:
        rec = {r for g in src.funcs if g[3] is not None for r, x in locals_of(src, g).items() if RECOVERY.search(x)}
        rec |= {m.group(1) for g in src.funcs if g[3] is not None for k in range(g[3], g[4] + 1)
                for m in [re.search(r"(\w+)\s*=\s*[^=;]*" + RECOVERY.pattern, src.lines[g[0]][k])] if m}
        path = {"entry": fn[1], "file": fn[0], "first": fn[2] + 1, "last": fn[4] + 1, "head": fn[5], "state": "open", "guards": [], "why": ""}
        for kind, expr, gf, gl, gx in dict.fromkeys(gs):
            if (gf, gl) in skip and not ((gf, gl) == (file, ln) and (kind == "unread" or apart(src, gf, gl, expr, rec))):
                continue  # the signature check's own lines; on the recovery's line only its own statement (a guard before it on a one-line function is read)
            h = src.host(gf, gl)
            if kind == "unread":
                path["state"], path["why"] = "unread", f"{expr} ({gf}, line {gl + 1})"
                break
            gfn = gx or h or fn  # the scope body_guards gives it: the caller's, for a callee's guard on its arguments
            parts = top_split(expr, "||") if kind == "revert" else top_split(expr, "&&")
            for p in filter(str.strip, parts):
                got, info = part(p, kind, src, gfn, reader, rec)
                if got == "pass":
                    continue
                if got == "unread":
                    path["state"], path["why"] = "unread", f"{info}, in `{re.sub(chr(10) + '|\\s+', ' ', p.strip())[:80]}` ({gf}, line {gl + 1})"
                    break
                ok = (got == "holds") != (kind == "revert")
                path["guards"].append({"expr": (p.strip() if kind != "revert" else f"!({p.strip()})"), "reads": info, "file": gf, "line": gl + 1,
                                       "text": src.raw[gf][gl].strip(), "holds": ok})
                if not ok:
                    path["state"], path["why"] = "shut", f"`{path['guards'][-1]['expr'][:80]}` is false at the block ({gf}, line {gl + 1})"
                    break
            if path["state"] != "open":
                break
        out.append(path)
    if len(paths) > 20:
        out.append({"entry": "", "state": "unread", "why": f"{len(paths)} entry paths, the walk reads 20"})
    return out


def quoted(line: str) -> str:
    return re.sub(r"\s+//.*$", "", line).strip()[:110]


def read(files, file, line, address, logic, block, skip=(), tag="", call=None, time=None, types=None):
    """(checks, ids, said) for the first entry path open at the block with every guard read, or (None, None, reason)
    naming the guard that left none open. Checks: the entry's selector in the code that runs, a call per value read (the
    guard holds), a source check per guard line; a path with no guard gets one source check of its entry function.
    TYPES: the whole source when FILES is scoped (scope()): a type stays visible in another contract's declaration."""
    paths = walk(files, file, line, address, block, skip, call, time)
    if isinstance(paths, str):
        return None, None, paths
    path = next((p for p in paths if p["state"] == "open"), None)
    if not path:
        p = next((p for p in paths if p["state"] == "unread"), None) or paths[0]
        return None, None, (f"the signed path through {p['entry']} is shut: {p['why']}" if p["state"] == "shut" else
                            f"a guard on the signed path{' through ' + p['entry'] if p['entry'] else ''} is not read: {p['why']}") + "; a reader"
    sig = signature(types or files, path["entry"], path.get("head") or "", path["file"], path["first"] - 1)
    if not sig:
        return None, None, f"the entry {path['entry']} takes a parameter whose ABI type the walk cannot write: a reader"
    # the entry must be a function of the code that runs: a verified source can hold another contract's (#543)
    checks, said = [{"id": f"entry{tag}", "selector": logic, "fn": sig, "says": f"the code has {path['entry']}, the function the signed path enters through"}], []
    for i, g in enumerate(path["guards"], 1):
        says = f"guard: {re.sub(r'\s+', ' ', g['expr'])}"[:122] + " holds at the block"
        for j, (name, v, how) in enumerate(g["reads"]):
            if "fn" in how:
                checks.append({"id": f"guard{tag}-{i}{'abcdefgh'[j]}", "call": address, "fn": how["fn"], "is": how["is"], "says": says})
        checks.append({"id": f"guard{tag}-{i}", "source": logic, "file": g["file"], "line": g["line"], "has": quoted(g["text"]), "says": says})
        said.append(f"{g['expr']} ({g['file']}, line {g['line']}" + "".join(f"; {n} is {h.get('is', v)}" for n, v, h in g["reads"]) + ")")
    if not path["guards"]:
        checks.append({"id": f"guard{tag}-none", "source": logic, "file": path["file"], "lines": [path["first"], path["last"]],
                       "has": f"function {path['entry']}", "says": "guard: none between the entry and the recovery"})
    text = (f"The signed path through {path['entry']} is open at the block: " + ("; ".join(said) + " hold" if said else
            "no guard on stored state stands between it and the recovery") + ".")
    return checks, [c["id"] for c in checks], text


def selftest():
    sol = """pragma solidity ^0.8.0;
contract Sale {
    enum Phase { Closed, Open }
    address public owner;
    bool public paused;
    uint256 private _end;
    uint256 public constant MAX = 100;
    uint256 public sold;
    mapping(address => bool) public used;
    mapping(uint256 => bool) public active;
    Phase public phase;
    function end() public view returns (uint256) { return _end; }
    modifier whenNotPaused() { require(!paused, "paused"); _; }
    modifier onlyOwner() { require(msg.sender == owner); _; }
    function mint(uint256 qty, bytes calldata sig) external whenNotPaused {
        require(block.timestamp <= _end);
        require(qty <= 5);
        require(!used[msg.sender]);
        address who = recoverSigner(sig);
        require(who == owner, "bad");
        sold += qty;
    }
    function claim(uint256 id, bytes calldata sig) external {
        require(active[id]);
        address who = recoverSigner(sig);
    }
    function open(bytes calldata sig) external onlyOwner {
        if (phase != Phase.Open) revert();
        address who = recoverSigner(sig);
    }
    function free(bytes calldata sig) public {
        address who = recoverSigner(sig);
    }
    function recoverSigner(bytes calldata sig) internal pure returns (address) { return ecrecover(0, 0, 0, 0); }
    address private immutable _cachedThis;
    bytes32 private immutable _cachedSeparator;
    function _separator() internal view returns (bytes32) {
        if (address(this) == _cachedThis) {
            return _cachedSeparator;
        } else {
            return keccak256("x");
        }
    }
    function cached(bytes calldata sig) external {
        bytes32 d = _separator();
        address who = recoverSigner(sig);
    }
}
"""
    files = [("Sale.sol", sol.split("\n"))]
    L = sol.split("\n")
    at = lambda name: next(i + 1 for i, x in enumerate(L) if re.search(rf"function {name}\b", x)) + 0
    rec = lambda name: next(i + 1 for i in range(at(name), len(L)) if "recoverSigner(sig)" in L[i])
    owner, a = "0x" + "11" * 20, "0x" + "22" * 20

    def state(paused=0, end=2000, phase=1, own=owner):
        vals = {"paused()": paused, "end()": end, "phase()": phase, "owner()": int(own, 16)}
        sels = {nf.sel(k): v for k, v in vals.items()}
        return lambda to, data: sels[data].to_bytes(32, "big") if data in sels else None

    clock = lambda: 1000
    got = read(files, "Sale.sol", rec("mint"), a, a, 1, call=state(), time=clock)
    assert got[0] and {c["says"] for c in got[0]} >= {"guard: !paused holds at the block", "guard: block.timestamp <= _end holds at the block"}, got
    assert any(c.get("fn") == "end()(uint256)" and c["is"] == 2000 for c in got[0]), got[0]  # the private _end, read through end()
    assert all(c["says"].startswith("guard:") for c in got[0][1:]) and all("source" in c or "call" in c for c in got[0][1:])
    assert got[0][0] == {"id": "entry", "selector": a, "fn": "mint(uint256,bytes)", "says": "the code has mint, the function the signed path enters through"}, got[0][0]
    assert read(files, "Sale.sol", rec("mint"), a, a, 1, call=state(paused=1), time=clock)[2].startswith("the signed path through mint is shut"), "paused"
    assert "shut" in read(files, "Sale.sol", rec("mint"), a, a, 1, call=state(end=10), time=clock)[2], "ended"
    why = read(files, "Sale.sol", rec("claim"), a, a, 1, call=state(), time=clock)[2]
    assert "a gate picked by a mapping or array entry" in why, why
    assert read(files, "Sale.sol", rec("open"), a, a, 1, call=state(), time=clock)[0], "owner set, phase open"
    assert "shut" in read(files, "Sale.sol", rec("open"), a, a, 1, call=state(phase=0), time=clock)[2], "phase closed"
    assert "shut" in read(files, "Sale.sol", rec("open"), a, a, 1, call=state(own="0x" + "00" * 20), time=clock)[2], "owner renounced"
    none = read(files, "Sale.sol", rec("free"), a, a, 1, call=state(), time=clock)
    assert [c["says"] for c in none[0][1:]] == ["guard: none between the entry and the recovery"], none
    assert "no getter answers" in read(files, "Sale.sol", rec("mint"), a, a, 1, call=lambda to, data: None, time=clock)[2]
    assert Reader(None, a, "0x1936d57").block == 26438999 and Reader(None, a, 26438999).block == 26438999, "a block given as hex or int"
    cached = read(files, "Sale.sol", rec("cached"), a, a, 1, call=state(), time=clock)
    assert cached[0] and [c["says"] for c in cached[0][1:]] == ["guard: none between the entry and the recovery"], cached  # a callee's early return gates nothing
    multi = [("Core.sol", ["pragma solidity ^0.8.0;", "abstract contract Base {", "    address public owner;", "}",
                           "contract Core is Base(1) {", "    function ping() external {}", "}"]),
             ("Lab.sol", ["pragma solidity ^0.8.0;", "contract Lab {", "    struct Order { address maker; uint256[] ids; }",
                          "    enum Kind { A, B }", "    function setName(Order calldata o, Kind k, IERC20 t, address payable to, bytes calldata sig, Fee[] memory fees, uint256[COUNT] calldata xs, Other.Meta calldata me) external {",
                          "        address who = ecrecover(0, 0, 0, 0);", "    }", "    uint256 public constant COUNT = 3;", "}",
                          "interface IERC20 { function totalSupply() external view returns (uint256); }",
                          "struct Fee { address payable recipient; uint96 value; }"]),
             ("Lib.sol", ["pragma solidity ^0.8.0;", "library Lib {", "    struct Order { uint8 x; }", "}", "contract Other {", "    struct Meta { uint32 z; }", "}"])]
    core = scope(multi, "Core")
    assert core and not any("setName" in x for _, lines in core for x in lines), "another contract of the source is out of scope"
    assert all(any(s in x for _, lines in core for x in lines) for s in ("function ping", "address public owner", "interface IERC20")), "the target, its base, interfaces stay"
    assert scope(multi, "Nowhere") is None and scope([("V.vy", ["def f():"])], "V") == [("V.vy", ["def f():"])], "an absent target; Vyper"
    lab = scope(multi, "Lab")
    got = read(lab, "Lab.sol", 6, a, a, 1, call=state(), time=clock, types=multi)
    assert got[0] and got[0][0]["fn"] == "setName((address,uint256[]),uint8,address,address,bytes,(address,uint96)[],uint256[3],(uint32))", got
    assert "cannot write" in read(lab, "Lab.sol", 6, a, a, 1, call=state(), time=clock)[2], "a struct of an out-of-scope contract needs the whole source"
    comp = """pragma solidity ^0.8.0;
contract Comp {
    uint256 public supply;
    uint256 public total;
    mapping(address => uint96) internal balances;
    mapping(address => address) public delegates;
    mapping(address => uint96) public checkpoints;
    function permit(address owner, uint rawAmount, uint deadline, uint8 v) external {
        uint96 amount = safe96(rawAmount, "96 bits");
        _checkDeadline(deadline);
        address signatory = ecrecover(0, v, 0, 0);
        require(signatory == owner, "unauthorized");
    }
    function delegateBySig(address delegatee, uint8 v) external {
        address signatory = ecrecover(0, v, 0, 0);
        require(signatory != address(0), "invalid signature");
        _delegate(signatory, delegatee);
    }
    function _delegate(address delegator, address delegatee) internal {
        uint96 delegatorBalance = balances[delegator];
        _moveDelegates(delegates[delegator], delegatee, delegatorBalance);
    }
    function _moveDelegates(address srcRep, address dstRep, uint96 amount) internal {
        uint96 srcRepOld = checkpoints[srcRep];
        uint96 srcRepNew = sub96(srcRepOld, amount, "underflows");
        uint96 dstRepOld = checkpoints[dstRep];
        uint96 dstRepNew = add96(dstRepOld, amount, "overflows");
    }
    function capped(uint8 v) external {
        _cap();
        address signatory = ecrecover(0, v, 0, 0);
    }
    function _checkDeadline(uint256 deadline_) internal view { require(block.timestamp <= deadline_, "expired"); }
    function _cap() internal view {
        uint256 supply = total + 1;
        require(supply < 5);
    }
    function capped2(uint8 v) external {
        _cap2();
        address signatory = ecrecover(0, v, 0, 0);
    }
    function _cap2() internal view {
        uint256 supply = total + 1;
        _atMost(supply);
    }
    function _atMost(uint256 x) internal pure {
        require(x < 5);
    }
    function safe96(uint n, string memory errorMessage) internal pure returns (uint96) { require(n < 2**96, errorMessage); return uint96(n); }
    function sub96(uint96 a, uint96 b, string memory errorMessage) internal pure returns (uint96) { require(b <= a, errorMessage); return a - b; }
    function add96(uint96 a, uint96 b, string memory errorMessage) internal pure returns (uint96) {
        uint96 c = a + b;
        require(c >= a, errorMessage);
        return c;
    }
}
"""
    C = comp.split("\n")
    rc = lambda name: next(i + 1 for i in range(next(i for i, x in enumerate(C) if f"function {name}(" in x), len(C)) if "ecrecover(" in C[i])
    for name in ("permit", "delegateBySig"):  # a callee's guard on the caller's argument; Compound's arithmetic helpers
        got = read([("Comp.sol", C)], "Comp.sol", rc(name), a, a, 1, call=state(), time=clock)
        assert got[0] and [c["says"] for c in got[0][1:]] == ["guard: none between the entry and the recovery"], (name, got)
    for name in ("capped", "capped2"):  # a callee's own local, or an intermediate callee's, is not the stored supply
        why = read([("Comp.sol", C)], "Comp.sol", rc(name), a, a, 1, call=state(), time=clock)[2]
        assert "a local value computed from state (supply)" in why, (name, why)
    bounds = """pragma solidity ^0.8.0;
contract Bounds {
    uint96 public supply;
    uint96 public closeTime;
    uint96 public paused;
    function minted(uint8 v) external {
        uint96 s = safe96(supply, "96 bits");
        address signatory = ecrecover(0, v, 0, 0);
    }
    function timed(uint8 v) external {
        uint96 left = sub96(closeTime, block.timestamp, "closed");
        address signatory = ecrecover(0, v, 0, 0);
    }
    function flagged(uint8 v) external {
        uint96 x = sub96(paused, 2, "paused");
        address signatory = ecrecover(0, v, 0, 0);
    }
    function moved(uint rawAmount, uint8 v) external {
        uint96 amount = safe96(rawAmount, "96 bits");
        uint96 left = sub96(supply, amount, "underflows");
        uint96 more = add96(supply, amount, "overflows");
        address signatory = ecrecover(0, v, 0, 0);
    }
    function safe96(uint n, string memory m) internal pure returns (uint96) {
        require(n < 2**96, m);
        return uint96(n);
    }
    function sub96(uint96 a, uint96 b, string memory m) internal pure returns (uint96) {
        require(b <= a, m);
        return a - b;
    }
    function add96(uint96 a, uint96 b, string memory m) internal pure returns (uint96) {
        uint96 c = a + b;
        require(c >= a, m);
        return c;
    }
}
"""
    B = bounds.split("\n")
    rb = lambda name: next(i + 1 for i in range(next(i for i, x in enumerate(B) if f"function {name}(" in x), len(B)) if "ecrecover(" in B[i])
    vals = {nf.sel("supply()"): 2 ** 96, nf.sel("closeTime()"): 500, nf.sel("paused()"): 1}
    stored = lambda to, data: vals[data].to_bytes(32, "big") if data in vals else None
    for name in ("minted", "timed", "flagged"):  # a helper's bound on stored state alone can shut the path: read, not skipped (#897)
        why = read([("Bounds.sol", B)], "Bounds.sol", rb(name), a, a, 1, call=stored, time=clock)
        assert why[0] is None and "shut" in why[2], (name, why)
    assert read([("Bounds.sol", B)], "Bounds.sol", rb("moved"), a, a, 1, call=stored, time=clock)[0], \
        "a bound on what the caller passes in, even beside stored state or through safe96's local, is skipped (#746)"
    flawed = """pragma solidity ^0.8.0;
contract Flawed {
    uint256 public stopped;
    bool public cached;
    uint256 public paused;
    uint256 public max;
    function _guard() internal view {
        if (cached) { return; }
        require(stopped == 0, "stopped");
    }
    function early(uint8 v) external {
        _guard();
        address signatory = ecrecover(0, v, 0, 0);
    }
    function _noop() internal pure {}
    function _guardA() internal view {
        if (cached) { _noop(); return; }
        require(stopped == 0, "stopped");
    }
    function earlyA(uint8 v) external {
        _guardA();
        address signatory = ecrecover(0, v, 0, 0);
    }
    function _guardB() internal view {
        if (cached) { _noop(); } else { return; }
        require(stopped == 0, "stopped");
    }
    function earlyB(uint8 v) external {
        _guardB();
        address signatory = ecrecover(0, v, 0, 0);
    }
    function _guardC() internal view {
        if (cached) { unchecked { return; } }
        require(stopped == 0, "stopped");
    }
    function earlyC(uint8 v) external {
        _guardC();
        address signatory = ecrecover(0, v, 0, 0);
    }
    function pay(uint rawAmount, uint8 v) external {
        uint96 amount = safe96(rawAmount, "96 bits");
        address signatory = ecrecover(0, v, 0, 0);
    }
    function safe96(uint n, string memory m) internal view returns (uint96) {
        require(paused == 0, m);
        require(n < 2**96, m);
        return uint96(n);
    }
    function lifted(uint rawAmount, uint8 v) external {
        uint32 small = safe32(rawAmount, paused == 0);
        address signatory = ecrecover(0, v, 0, 0);
    }
    function safe32(uint n, bool ok) internal pure returns (uint32) {
        _check(ok);
        require(n < 2**32, "32 bits");
        return uint32(n);
    }
    function _check(bool ok) internal pure {
        require(ok, "paused");
    }
    function capped(uint rawAmount, uint8 v) external {
        uint96 left = sub96(uint96(rawAmount), 1, "under");
        address signatory = ecrecover(0, v, 0, 0);
    }
    function sub96(uint96 a, uint96 b, string memory m) internal view returns (uint96) {
        require(max == 0, m);
        return a - b;
    }
    function fixedCap(uint8 v) external {
        uint96 sum = add96(1, 2, "over");
        address signatory = ecrecover(0, v, 0, 0);
    }
    function add96(uint96 a, uint96 b, string memory m) internal pure returns (uint96) {
        require(2**96 < 2**96, m);
        return a + b;
    }
}
"""
    F = flawed.split("\n")
    rf = lambda name: next(i + 1 for i in range(next(i for i, x in enumerate(F) if f"function {name}(" in x), len(F)) if "ecrecover(" in F[i])
    ones, zeros = (lambda to, data: (1).to_bytes(32, "big")), (lambda to, data: (0).to_bytes(32, "big"))
    walk = lambda name, call: read([("Flawed.sol", F)], "Flawed.sol", rf(name), a, a, 1, call=call, time=clock)
    for name in ("early", "earlyA", "earlyB", "earlyC"):  # first in its branch, after a statement, an else-return, a wrapped one (#807)
        why = walk(name, ones)
        assert why[0] is None and "behind the early return" in why[2], (name, why)  # the requirement after a helper's early return is not unconditional
    why = walk("pay", ones)
    assert why[0] is None and "paused == 0" in why[2] and "shut" in why[2], why  # a stored flag in a helper named safe96 is read, not skipped
    assert walk("pay", zeros)[0], "the flag is off: open, the width check of the caller's argument skipped"
    why = walk("lifted", ones)
    assert why[0] is None and "shut" in why[2], why  # a deeper helper's check of a flag the caller passes is read in the caller's names (#807)
    assert walk("lifted", zeros)[0], "the flag is off: open"
    why = walk("capped", ones)
    assert why[0] is None and "shut" in why[2], why  # a stored variable named max is no number (#807)
    assert walk("fixedCap", ones)[0] is None, "a constant guard names no input: it is read, not skipped (#807)"
    positions = """pragma solidity ^0.8.0;
contract Positions {
    uint256 public paused;
    uint256 public stopped;
    uint256 public x;
    function afterStmt(uint8 v) external {
        x = 1; require(paused == 0, "p");
        address s = ecrecover(0, v, 0, 0);
    }
    function _two() internal view { require(stopped == 0, "s"); require(paused == 0, "p"); }
    function calleeLine(uint8 v) external {
        _two();
        address s = ecrecover(0, v, 0, 0);
    }
    function revertAfter(uint8 v) external {
        x = 1; if (paused == 1) revert();
        address s = ecrecover(0, v, 0, 0);
    }
    function afterBrace(uint8 v) external {
        if (x == 5) { x = 6; } require(paused == 0, "p");
        address s = ecrecover(0, v, 0, 0);
    }
    function underIf(uint8 v) external {
        if (x == 0) require(paused == 0, "p");
        address s = ecrecover(0, v, 0, 0);
    }
    function wrapped(uint8 v) external {
        unchecked { require(paused == 0, "p"); }
        address s = ecrecover(0, v, 0, 0);
    }
    function falseRevert(uint8 v) external {
        if (paused == 1) require(false, "p");
        address s = ecrecover(0, v, 0, 0);
    }
    function tokenIdiom(address to, uint8 v) external {
        if (to == address(0)) require(false, "zero");
        address s = ecrecover(0, v, 0, 0);
    }
    modifier live() { require(stopped == 0); require(paused == 0); _; }
    function modifiers(uint8 v) external live {
        address s = ecrecover(0, v, 0, 0);
    }
    function oneLine(uint8 v) external { require(stopped == 0); require(paused == 0, "p"); address s = ecrecover(0, v, 0, 0); }
    function oneLineArgs(uint8 v) external { require(v == 27 || v == 28); address s = ecrecover(0, v, 0, 0); }
    function oneLineOwn(uint8 v, address o) external { require(ecrecover(0, v, 0, 0) == o); }
    function oneLineBrace(uint8 v) external { if (x == 5) { x = 6; } require(paused == 0); address s = ecrecover(0, v, 0, 0); }
    function loopOwn(uint8 v, address o) external { for (uint i; i < 2; i++) { require(ecrecover(0, v, 0, 0) == o); } }
    function messages(uint8 v) external {
        require(stopped == 0, "a; require(paused == 0)");
        address s = ecrecover(0, v, 0, 0);
    }
}
"""
    P = positions.split("\n")
    rp = lambda name: next(i + 1 for i in range(next(i for i, x in enumerate(P) if f"function {name}(" in x), len(P)) if "ecrecover(" in P[i])
    only = lambda *names: (lambda to, data: (1 if data in {nf.sel(f"{n}()") for n in names} else 0).to_bytes(32, "big"))
    walkp = lambda name, call: read([("Positions.sol", P)], "Positions.sol", rp(name), a, a, 1, call=call, time=clock)
    for name, call, want, why in (  # a guard is read wherever it stands on its line (#807): after a `;`, in a one-line function, as `require(false` under an if
            ("afterStmt", only("paused"), "shut", "paused == 0"), ("afterStmt", zeros, "open", ""),
            ("calleeLine", only("paused"), "shut", "paused == 0"), ("calleeLine", only("stopped"), "shut", "stopped == 0"), ("calleeLine", zeros, "open", ""),
            ("revertAfter", only("paused"), "shut", "paused == 1"), ("revertAfter", zeros, "open", ""),
            ("afterBrace", zeros, "unread", "shares its line"), ("underIf", zeros, "unread", "shares its line"), ("wrapped", zeros, "unread", "shares its line"),
            ("falseRevert", only("paused"), "shut", "paused == 1"), ("falseRevert", zeros, "open", ""),
            ("tokenIdiom", ones, "open", ""),  # `if (to == address(0)) require(false, ..)` is a check of the caller's own input: read as the revert it is, not as unread
            ("modifiers", only("stopped"), "shut", "stopped == 0"), ("modifiers", only("paused"), "shut", "paused == 0"), ("modifiers", zeros, "open", ""),
            ("oneLine", only("stopped"), "shut", "stopped == 0"), ("oneLine", only("paused"), "shut", "paused == 0"), ("oneLine", zeros, "open", ""),
            ("oneLineArgs", ones, "open", ""),  # a guard on the recovery's line that reads only the caller's input is read, and passes
            ("oneLineOwn", ones, "open", ""),  # the recovery's own statement is skipped, as before
            ("oneLineBrace", zeros, "unread", "shares its line"),
            ("loopOwn", ones, "open", ""),  # a guard word in the statement that holds the recovery is the signature check itself, not a guard the walk skips
            ("messages", only("stopped"), "shut", "stopped == 0"), ("messages", only("paused"), "open", "")):  # a `;` and a `require(` in a message are no statement
        got = walkp(name, call)
        seen_state = "open" if got[0] else "shut" if "shut" in got[2] else "unread"
        assert seen_state == want and why in (got[2] or why), (name, want, seen_state, got[2])
    twice = [("A.sol", ["pragma solidity ^0.8.0;", "contract X {", "    function f() external {}", "}"]),
             ("B.sol", ["pragma solidity ^0.8.0;", "contract X {", "    function g() external {}", "}"])]
    assert scope(twice, "X") is None and scope(twice[:1], "X"), "a contract name declared in two files is for a reader"
    inherits = twice + [("C.sol", ["pragma solidity ^0.8.0;", "contract Y is X {}"])]
    assert scope(inherits, "Y") is None, "so is a base declared twice"
    interfaces = [("I1.sol", ["pragma solidity ^0.8.0;", "interface X {", "    function f() external;", "}"]),
                  ("I2.sol", ["pragma solidity ^0.8.0;", "interface X {", "    function g() external;", "}"]), inherits[2]]
    assert scope(interfaces, "Y") is None, "an interface it inherits, declared twice, is for a reader too (#807)"
    shared = [("L.sol", ["pragma solidity ^0.8.0;", "library X {", "    function f() internal {}", "}"]), twice[0], inherits[2]]
    assert scope(shared, "Y") is None, "and so are a library and a contract of one name (#807)"
    print("guards selftest passed")


if __name__ == "__main__":
    import sys
    if sys.argv[1:] == ["--selftest"]:
        selftest()
