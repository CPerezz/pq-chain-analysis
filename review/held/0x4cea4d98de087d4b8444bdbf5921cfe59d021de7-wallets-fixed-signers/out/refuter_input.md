# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Wallet with three fixed owners locks its USDC if two move to real code

Contract: LiteSig 0x4cea4d98de087d4b8444bdbf5921cfe59d021de7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $87, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x4cea4d98de087d4b8444bdbf5921cfe59d021de7#code)

Why this severity: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.

What happens: This wallet acts only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, the 87 USDC is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the 87 USDC to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x4cea4d98de087d4b8444bdbf5921cfe59d021de7#code) recovers each signature with ecrecover and requires distinct owners, two in all.

# Sentences of What happens

- what-1: This wallet acts only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner.  (checks: req, o0, o1, o2, o3, len, loop, owner, once)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, the 87 USDC is locked.  (checks: rec, loop, owner, usdc)

# Other parts and their checks

- evidence-1: checks rec, owner, uniq, req
- justification: checks req, loop, c0, c1, c2
- action: checks req, o0, o1, o2, c0, c1, c2, usdc
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] once: init can run only once
    {"source": "0x4cea4d98de087d4b8444bdbf5921cfe59d021de7", "file": "LiteSig.sol", "line": 65, "has": "require(!initialized, \"Init function can only be run once\");"}
    found: LiteSig.sol lines 65-65: require(!initialized, "Init function can only be run once");
- [ok] len: submit needs exactly requiredSignatures signatures
    {"source": "0x4cea4d98de087d4b8444bdbf5921cfe59d021de7", "file": "LiteSig.sol", "line": 163, "has": "require(sigR.length == requiredSignatures"}
    found: LiteSig.sol lines 163-163: require(sigR.length == requiredSignatures, "Signatures list is not the expected length");
- [ok] loop: each signature is recovered
    {"source": "0x4cea4d98de087d4b8444bdbf5921cfe59d021de7", "file": "LiteSig.sol", "line": 180, "has": "address recovered = safeRecover(prefixedHash, sigV[i], sigR[i], sigS[i]);"}
    found: LiteSig.sol lines 180-180: address recovered = safeRecover(prefixedHash, sigV[i], sigR[i], sigS[i]);
- [ok] rec: recovery is ecrecover
    {"source": "0x4cea4d98de087d4b8444bdbf5921cfe59d021de7", "file": "LiteSig.sol", "line": 139, "has": "return ecrecover(hash, v, r, s);"}
    found: LiteSig.sol lines 139-139: return ecrecover(hash, v, r, s);
- [ok] owner: the recovered address must be a stored owner
    {"source": "0x4cea4d98de087d4b8444bdbf5921cfe59d021de7", "file": "LiteSig.sol", "line": 184, "has": "require(ownersMap[recovered], \"Signature must be from an owner\");"}
    found: LiteSig.sol lines 184-184: require(ownersMap[recovered], "Signature must be from an owner");
- [ok] uniq: owners must be distinct, in increasing order
    {"source": "0x4cea4d98de087d4b8444bdbf5921cfe59d021de7", "file": "LiteSig.sol", "line": 185, "has": "require(recovered > lastAdd, \"Signature must be unique\");"}
    found: LiteSig.sol lines 185-185: require(recovered > lastAdd, "Signature must be unique");
- [ok] req: two owner signatures are needed
    {"call": "0x4cea4d98de087d4b8444bdbf5921cfe59d021de7", "fn": "requiredSignatures()(uint256)", "is": 2}
    found: 2
- [ok] o0: owner 0
    {"call": "0x4cea4d98de087d4b8444bdbf5921cfe59d021de7", "fn": "owners(uint256)(address)", "args": [0], "is": "0x0ed52e8b7d5d02fba03c478dbbadf68e29c61c85"}
    found: 0x0ed52e8b7d5d02fba03c478dbbadf68e29c61c85
- [ok] o1: owner 1
    {"call": "0x4cea4d98de087d4b8444bdbf5921cfe59d021de7", "fn": "owners(uint256)(address)", "args": [1], "is": "0xa1928477e339e985d3ec66fee94de7bdd2ac5650"}
    found: 0xa1928477e339e985d3ec66fee94de7bdd2ac5650
- [ok] o2: owner 2
    {"call": "0x4cea4d98de087d4b8444bdbf5921cfe59d021de7", "fn": "owners(uint256)(address)", "args": [2], "is": "0xf945a4caa0b206296609b87341166e4d9a9efc3b"}
    found: 0xf945a4caa0b206296609b87341166e4d9a9efc3b
- [ok] o3: there is no fourth owner
    {"call": "0x4cea4d98de087d4b8444bdbf5921cfe59d021de7", "fn": "owners(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: owner 0 has no code
    {"code": "0x0ed52e8b7d5d02fba03c478dbbadf68e29c61c85", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0xa1928477e339e985d3ec66fee94de7bdd2ac5650", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 has no code
    {"code": "0xf945a4caa0b206296609b87341166e4d9a9efc3b", "is": "empty"}
    found: empty, 0 bytes
- [ok] usdc: the wallet holds 87 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x4cea4d98de087d4b8444bdbf5921cfe59d021de7"], "is": "87000000"}
    found: 87000000
