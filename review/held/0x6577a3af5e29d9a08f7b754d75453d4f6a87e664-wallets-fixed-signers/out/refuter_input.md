# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Unused wallet with three fixed owners locks its ETH if two move to real code

Contract: SimpleMultiSig 0x6577a3af5e29d9a08f7b754d75453d4f6a87e664
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $80, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6577a3af5e29d9a08f7b754d75453d4f6a87e664#code)

Why this severity: Breaks only if owners move to real code; two owners can first sign the ETH out to another wallet.

What happens: This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts. It has never paid out. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, the 0.044 ETH is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the 0.044 ETH to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x6577a3af5e29d9a08f7b754d75453d4f6a87e664#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.

# Sentences of What happens

- what-1: This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts. It has never paid out.  (checks: thr, o0, o1, o2, o3, len, rec, set, nonce)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, the 0.044 ETH is locked.  (checks: rec, bal)

# Other parts and their checks

- evidence-1: checks rec, thr
- justification: checks thr, rec, c0, c1, c2
- action: checks thr, o0, o1, o2, c0, c1, c2, bal
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] set: owners are stored only in the constructor
    {"source": "0x6577a3af5e29d9a08f7b754d75453d4f6a87e664", "file": "SimpleMultiSig.sol", "line": 19, "has": "ownersArr = owners_;"}
    found: SimpleMultiSig.sol lines 19-19: ownersArr = owners_;
- [ok] len: execute needs exactly threshold signatures
    {"source": "0x6577a3af5e29d9a08f7b754d75453d4f6a87e664", "file": "SimpleMultiSig.sol", "line": 25, "has": "require(sigR.length == threshold);"}
    found: SimpleMultiSig.sol lines 25-25: require(sigR.length == threshold);
- [ok] rec: each signature is recovered with ecrecover and must be a distinct owner
    {"source": "0x6577a3af5e29d9a08f7b754d75453d4f6a87e664", "file": "SimpleMultiSig.sol", "lines": [33, 34], "has": "require(recovered > lastAdd && isOwner[recovered]);"}
    found: SimpleMultiSig.sol lines 33-34: address recovered = ecrecover(txHash, sigV[i], sigR[i], sigS[i]); require(recovered > lastAdd && isOwner[recovered]);
- [ok] thr: two owner signatures are needed
    {"call": "0x6577a3af5e29d9a08f7b754d75453d4f6a87e664", "fn": "threshold()(uint256)", "is": 2}
    found: 2
- [ok] nonce: no execute has ever run
    {"call": "0x6577a3af5e29d9a08f7b754d75453d4f6a87e664", "fn": "nonce()(uint256)", "is": 0}
    found: 0
- [ok] o0: owner 0
    {"call": "0x6577a3af5e29d9a08f7b754d75453d4f6a87e664", "fn": "ownersArr(uint256)(address)", "args": [0], "is": "0x33f470ab13f868e324dcdd37f20d6636f62e71b7"}
    found: 0x33f470ab13f868e324dcdd37f20d6636f62e71b7
- [ok] o1: owner 1
    {"call": "0x6577a3af5e29d9a08f7b754d75453d4f6a87e664", "fn": "ownersArr(uint256)(address)", "args": [1], "is": "0x423dad5d31c8655ba3aca59efd9bdb6a25d0ab7d"}
    found: 0x423dad5d31c8655ba3aca59efd9bdb6a25d0ab7d
- [ok] o2: owner 2
    {"call": "0x6577a3af5e29d9a08f7b754d75453d4f6a87e664", "fn": "ownersArr(uint256)(address)", "args": [2], "is": "0xc7db6954e0ea777a06d1787ed11274da9b4005d9"}
    found: 0xc7db6954e0ea777a06d1787ed11274da9b4005d9
- [ok] o3: there is no fourth owner
    {"call": "0x6577a3af5e29d9a08f7b754d75453d4f6a87e664", "fn": "ownersArr(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: owner 0 has no code
    {"code": "0x33f470ab13f868e324dcdd37f20d6636f62e71b7", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0x423dad5d31c8655ba3aca59efd9bdb6a25d0ab7d", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 has no code
    {"code": "0xc7db6954e0ea777a06d1787ed11274da9b4005d9", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the wallet holds 0.044 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6577a3af5e29d9a08f7b754d75453d4f6a87e664"], "is": "44413700000000000"}
    found: 44413700000000000
