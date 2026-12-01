# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Fintoch wallet owners must move its funds before two of them take real code

Contract: Fintoch 0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f · project fintoch
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $15, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f#code)

Why this severity: The three owners are fixed; once two of them move their accounts to real code, nothing can spend.

What happens: This Fintoch wallet holds 15 USDT and spends only when two of its three owners sign with ECDSA. The owners are set once at deployment and cannot be replaced. Once two owners move their accounts to real code, nothing moves the funds; an EIP-7702 delegation keeps working.

What the team can do: Move the wallet's USDT to a new wallet with two owners' signatures before a second owner moves its account to real code.

Evidence:
- [_validSignature](https://etherscan.io/address/0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f#code) recovers each signature with ecrecover and requires the required count of distinct owners.

# Sentences of What happens

- what-1: This Fintoch wallet holds 15 USDT and spends only when two of its three owners sign with ECDSA.  (checks: usdt, owners, req, thresh, ecdsa)
- what-2: The owners are set once at deployment and cannot be replaced.  (checks: fixed)
- what-3: Once two owners move their accounts to real code, nothing moves the funds; an EIP-7702 delegation keeps working.  (checks: ecdsa, match)

# Other parts and their checks

- evidence-1: checks ecdsa, thresh, match
- justification: checks fixed, thresh, owners
- action: checks usdt, owners, o1, o2, o3
- whose (users): checks usdt
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source
- facts the author states beside the tool's: {"project": "fintoch"}

# The author's checks, as run

- [ok] ecdsa: each signature is recovered with ecrecover
    {"source": "0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f", "file": "Fintoch.sol", "line": 409, "has": "addrs[i] = ecrecover(message, vs[i] + 27, rs[i], ss[i]);"}
    found: Fintoch.sol lines 409-409: addrs[i] = ecrecover(message, vs[i] + 27, rs[i], ss[i]);
- [ok] thresh: at least the required number of signatures
    {"source": "0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f", "file": "Fintoch.sol", "line": 404, "has": "require(vs.length >= required);"}
    found: Fintoch.sol lines 404-404: require(vs.length >= required);
- [ok] match: every recovered address must be an owner
    {"source": "0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f", "file": "Fintoch.sol", "line": 438, "has": "if (!isOwner[addrs[i]]) {"}
    found: Fintoch.sol lines 438-438: if (!isOwner[addrs[i]]) {
- [ok] fixed: owners are set in the constructor
    {"source": "0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f", "file": "Fintoch.sol", "lines": [213, 221], "has": "owners = _owners;"}
    found: Fintoch.sol lines 213-221: for (uint i = 0; i < _owners.length; i++) { //onwer should be distinct, and non-zero if (isOwner[_owners[i]] || _owners[
- [ok] owners: three owners stored
    {"call": "0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f", "fn": "getOwners()(address[])", "is": ["0x3a89c96f1bf0550bad6060c76f78a20fb43fd5cc", "0x800a219cb7d17b09a3bd2e1205a3d2bc770872fa", "0x8195a34b3cc69eb3444df66c467edd17631246ed"]}
    found: ('0x3a89c96f1bf0550bad6060c76f78a20fb43fd5cc', '0x800a219cb7d17b09a3bd2e1205a3d2bc770872fa', '0x8195a34b3cc69eb3444df66c467edd17631246ed')
- [ok] req: two signatures required
    {"call": "0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f", "fn": "getRequired()(uint256)", "is": "2"}
    found: 2
- [ok] o1: owner 1 has no code
    {"code": "0x3a89c96f1bf0550bad6060c76f78a20fb43fd5cc", "is": "empty"}
    found: empty, 0 bytes
- [ok] o2: owner 2 has no code
    {"code": "0x800a219cb7d17b09a3bd2e1205a3d2bc770872fa", "is": "empty"}
    found: empty, 0 bytes
- [ok] o3: owner 3 has no code
    {"code": "0x8195a34b3cc69eb3444df66c467edd17631246ed", "is": "empty"}
    found: empty, 0 bytes
- [ok] usdt: the wallet holds 15 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f"], "is": "15000000"}
    found: 15000000
