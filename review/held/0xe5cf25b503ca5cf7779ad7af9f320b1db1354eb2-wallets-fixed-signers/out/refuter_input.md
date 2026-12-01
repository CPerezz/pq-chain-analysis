# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SimpleMultiSig 2-of-3 wallet locks if 2 owners move their accounts to real code

Contract: SimpleMultiSig 0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $304, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2#code)

Why this severity: Breaks only if owners move their own accounts to real code; the owners are fixed, so funds lock once 2 of 3 do.

What happens: This wallet sends funds only with 2 ECDSA signatures from its 3 owners, all keys with no code today. Owners are fixed. Once 2 owners' accounts take real code, the 0.168194 ETH it holds locks for good.

What the team can do: Move the funds to a new wallet before any owner moves its account to real code; an EIP-7702 delegation keeps working.

Evidence:
- [execute](https://etherscan.io/address/0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2#code) recovers exactly threshold signatures and requires each to be a stored owner; the owners are written only in the constructor.

# Sentences of What happens

- what-1: This wallet sends funds only with 2 ECDSA signatures from its 3 owners, all keys with no code today.  (checks: rec, thr, thrv, own0, own1, own2, code0, code1, code2, len)
- what-2: Owners are fixed. Once 2 owners' accounts take real code, the 0.168194 ETH it holds locks for good.  (checks: fixed, bal)

# Other parts and their checks

- evidence-1: checks rec, thr, fixed
- justification: checks rec, fixed, thrv, own0, own1, own2, len
- action: checks fixed, bal
- whose (users): checks bal, own0, own1, own2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] rec: execute recovers each signature with ECDSA and requires an owner, in ascending order
    {"source": "0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2", "file": "SimpleMultiSig.sol", "line": 63, "has": "address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]);"}
    found: SimpleMultiSig.sol lines 63-63: address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]);
- [ok] thr: execute needs exactly threshold signatures; the caller does not count
    {"source": "0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2", "file": "SimpleMultiSig.sol", "line": 53, "has": "require(sigR.length == threshold"}
    found: SimpleMultiSig.sol lines 53-53: require(sigR.length == threshold, 'threshold');
- [ok] fixed: owners are set only in the constructor; no function changes them
    {"source": "0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2", "file": "SimpleMultiSig.sol", "lines": [31, 41], "has": "ownersArr = owners_;"}
    found: SimpleMultiSig.sol lines 31-41: constructor(uint threshold_, address[] memory owners_, uint chainId) public { require(owners_.length <= 10 && threshold_
- [ok] thrv: threshold is 2
    {"call": "0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2", "fn": "threshold()(uint256)", "is": "2"}
    found: 2
- [ok] len: ownersArr holds 3 owners
    {"storage": "0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] bal: the wallet holds this ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2"], "is": "168193880000000000"}
    found: 168193880000000000
- [ok] own0: owner 0 is 0x88a622666aff6986e5a802f3f116e7e1bf883edb
    {"call": "0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2", "fn": "ownersArr(uint256)(address)", "args": ["0"], "is": "0x88a622666aff6986e5a802f3f116e7e1bf883edb"}
    found: 0x88a622666aff6986e5a802f3f116e7e1bf883edb
- [ok] own1: owner 1 is 0xaea5858af39c183cea15cde06aa12b8bea8ddb43
    {"call": "0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2", "fn": "ownersArr(uint256)(address)", "args": ["1"], "is": "0xaea5858af39c183cea15cde06aa12b8bea8ddb43"}
    found: 0xaea5858af39c183cea15cde06aa12b8bea8ddb43
- [ok] own2: owner 2 is 0xcb1470bd0e7122692d7e605ae986403defb25a2e
    {"call": "0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2", "fn": "ownersArr(uint256)(address)", "args": ["2"], "is": "0xcb1470bd0e7122692d7e605ae986403defb25a2e"}
    found: 0xcb1470bd0e7122692d7e605ae986403defb25a2e
- [ok] code0: owner 0x88a622666aff6986e5a802f3f116e7e1bf883edb has no code at the block
    {"code": "0x88a622666aff6986e5a802f3f116e7e1bf883edb", "is": "empty"}
    found: empty, 0 bytes
- [ok] code1: owner 0xaea5858af39c183cea15cde06aa12b8bea8ddb43 has no code at the block
    {"code": "0xaea5858af39c183cea15cde06aa12b8bea8ddb43", "is": "empty"}
    found: empty, 0 bytes
- [ok] code2: owner 0xcb1470bd0e7122692d7e605ae986403defb25a2e has no code at the block
    {"code": "0xcb1470bd0e7122692d7e605ae986403defb25a2e", "is": "empty"}
    found: empty, 0 bytes
