# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SimpleMultiSig 3-of-4 wallet locks if 2 owners move their accounts to real code

Contract: SimpleMultiSig 0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $180, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa#code)

Why this severity: Breaks only if owners move their own accounts to real code; the owners are fixed, so funds lock once 2 of 4 do.

What happens: This wallet sends funds only with 3 ECDSA signatures from its 4 owners, all keys with no code today. Owners are fixed. Once 2 owners' accounts take real code, the 0.1 ETH it holds locks for good.

What the team can do: Move the funds to a new wallet before any owner moves its account to real code; an EIP-7702 delegation keeps working.

Evidence:
- [execute](https://etherscan.io/address/0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa#code) recovers exactly threshold signatures and requires each to be a stored owner; the owners are written only in the constructor.

# Sentences of What happens

- what-1: This wallet sends funds only with 3 ECDSA signatures from its 4 owners, all keys with no code today.  (checks: rec, thr, thrv, own0, own1, own2, own3, code0, code1, code2, code3, len)
- what-2: Owners are fixed. Once 2 owners' accounts take real code, the 0.1 ETH it holds locks for good.  (checks: fixed, bal)

# Other parts and their checks

- evidence-1: checks rec, thr, fixed
- justification: checks rec, fixed, thrv, own0, own1, own2, own3, len
- action: checks fixed, bal
- whose (users): checks bal, own0, own1, own2, own3
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] rec: execute recovers each signature with ECDSA and requires an owner, in ascending order
    {"source": "0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa", "file": "SimpleMultiSig.sol", "line": 72, "has": "address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]);"}
    found: SimpleMultiSig.sol lines 72-72: address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]);
- [ok] thr: execute needs exactly threshold signatures; the caller does not count
    {"source": "0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa", "file": "SimpleMultiSig.sol", "line": 59, "has": "require(sigR.length == threshold"}
    found: SimpleMultiSig.sol lines 59-59: require(sigR.length == threshold, "R len not equal to threshold");
- [ok] fixed: owners are set only in the constructor; no function changes them
    {"source": "0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa", "file": "SimpleMultiSig.sol", "lines": [35, 45], "has": "ownersArr = owners_;"}
    found: SimpleMultiSig.sol lines 35-45: constructor(uint threshold_, address[] memory owners_, uint chainId) public { require(owners_.length <= 10 && threshold_
- [ok] thrv: threshold is 3
    {"call": "0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa", "fn": "threshold()(uint256)", "is": "3"}
    found: 3
- [ok] len: ownersArr holds 4 owners
    {"call": "0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa", "fn": "getOwersLength()(int8)", "is": "4"}
    found: 4
- [ok] bal: the wallet holds this ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa"], "is": "100000000000000000"}
    found: 100000000000000000
- [ok] own0: owner 0 is 0x040976dfb070086fcd1140696768207fc6c0716b
    {"call": "0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa", "fn": "ownersArr(uint256)(address)", "args": ["0"], "is": "0x040976dfb070086fcd1140696768207fc6c0716b"}
    found: 0x040976dfb070086fcd1140696768207fc6c0716b
- [ok] own1: owner 1 is 0x2d093a9df3613518cd9a17fa0028c5f63e12b40e
    {"call": "0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa", "fn": "ownersArr(uint256)(address)", "args": ["1"], "is": "0x2d093a9df3613518cd9a17fa0028c5f63e12b40e"}
    found: 0x2d093a9df3613518cd9a17fa0028c5f63e12b40e
- [ok] own2: owner 2 is 0x69148ba058e51106de9a3758493c47302674e8b0
    {"call": "0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa", "fn": "ownersArr(uint256)(address)", "args": ["2"], "is": "0x69148ba058e51106de9a3758493c47302674e8b0"}
    found: 0x69148ba058e51106de9a3758493c47302674e8b0
- [ok] own3: owner 3 is 0xfc658fb33c4bb257b82e222cda96c2ef39c1f927
    {"call": "0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa", "fn": "ownersArr(uint256)(address)", "args": ["3"], "is": "0xfc658fb33c4bb257b82e222cda96c2ef39c1f927"}
    found: 0xfc658fb33c4bb257b82e222cda96c2ef39c1f927
- [ok] code0: owner 0x040976dfb070086fcd1140696768207fc6c0716b has no code at the block
    {"code": "0x040976dfb070086fcd1140696768207fc6c0716b", "is": "empty"}
    found: empty, 0 bytes
- [ok] code1: owner 0x2d093a9df3613518cd9a17fa0028c5f63e12b40e has no code at the block
    {"code": "0x2d093a9df3613518cd9a17fa0028c5f63e12b40e", "is": "empty"}
    found: empty, 0 bytes
- [ok] code2: owner 0x69148ba058e51106de9a3758493c47302674e8b0 has no code at the block
    {"code": "0x69148ba058e51106de9a3758493c47302674e8b0", "is": "empty"}
    found: empty, 0 bytes
- [ok] code3: owner 0xfc658fb33c4bb257b82e222cda96c2ef39c1f927 has no code at the block
    {"code": "0xfc658fb33c4bb257b82e222cda96c2ef39c1f927", "is": "empty"}
    found: empty, 0 bytes
