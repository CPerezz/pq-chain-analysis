# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks its USDT once two owners move to real code

Contract: unnamed 0x6ea26d27e9f560ff92839483f9da4ec13153e46f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $10, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x99692729f7989ed5d24720394ddd18d4c8efb0336d2e6d9a7e313baeaa515c3f.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds out.

What happens: This wallet spends ETH or tokens only on ECDSA signatures of two of its three stored owners; no function changes the owners. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, its 10 USDT is locked.

What the team can do: Before a second owner moves to real code, have two owners sign a transfer of the 10 USDT to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x6ea26d27e9f560ff92839483f9da4ec13153e46f#code) recovers each signature with ecrecover and requires at least two distinct stored owners.

# Sentences of What happens

- what-1: This wallet spends ETH or tokens only on ECDSA signatures of two of its three stored owners; no function changes the owners.  (checks: dispatch, owners, req, reqc, ecrec, isown, distinct)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, its 10 USDT is locked.  (checks: ecrec, isown, no1271a, no1271b, usdt, req)

# Other parts and their checks

- evidence-1: checks ecrec, isown, distinct, reqc
- justification: checks owners, req, reqc, c0, c1, c2
- action: checks owners, req, usdt
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists seven functions, including the spend functions 0x85b2566a, 0x01173672 and 0xb7d5e564
    {"bytecode": "0x6ea26d27e9f560ff92839483f9da4ec13153e46f", "has": "0000900463ffffffff16806301173672146100fa5780631398a5f6146101af57806385b2566a146101da578063a0e67e2b1461026f578063b7d5e564146102db578063c6a2a9f114610388578063d74f8edd146103b3575b"}
    found: present in 6,342 bytes
- [ok] ecrec: each signature is recovered by a precompile call with all remaining gas
    {"bytecode": "0x6ea26d27e9f560ff92839483f9da4ec13153e46f", "has": "206040516020810390808403906000865af11580"}
    found: present in 6,342 bytes
- [ok] reqc: fewer signatures than the threshold in slot 2 revert
    {"bytecode": "0x6ea26d27e9f560ff92839483f9da4ec13153e46f", "has": "0254875110151515610e3257600080fd5b"}
    found: present in 6,342 bytes
- [ok] isown: each recovered address must be flagged as an owner
    {"bytecode": "0x6ea26d27e9f560ff92839483f9da4ec13153e46f", "has": "906101000a900460ff161515611376576000"}
    found: present in 6,342 bytes
- [ok] distinct: a recovered address equal to another one is rejected
    {"bytecode": "0x6ea26d27e9f560ff92839483f9da4ec13153e46f", "has": "ffffffffffffffffffffffffffffffffffffffff1614156113ee576000"}
    found: present in 6,342 bytes
- [ok] owners: the wallet has three owners
    {"call": "0x6ea26d27e9f560ff92839483f9da4ec13153e46f", "fn": "getOwners()(address[])", "is": ["0x82d74445fdcbcb5c480db52d8c8299b6201053fd", "0x3b883e88a4007cd76a4f7da8e3468ca793e3c4c9", "0xc95947e552a458c3b54ef7b6658ca8e6021c18bb"]}
    found: ('0x82d74445fdcbcb5c480db52d8c8299b6201053fd', '0x3b883e88a4007cd76a4f7da8e3468ca793e3c4c9', '0xc95947e552a458c3b54ef7b6658ca8e6021c18bb')
- [ok] req: two owner signatures are needed
    {"call": "0x6ea26d27e9f560ff92839483f9da4ec13153e46f", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] c0: owner 1 has no code
    {"code": "0x82d74445fdcbcb5c480db52d8c8299b6201053fd", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0x3b883e88a4007cd76a4f7da8e3468ca793e3c4c9", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 3 has no code
    {"code": "0xc95947e552a458c3b54ef7b6658ca8e6021c18bb", "is": "empty"}
    found: empty, 0 bytes
- [ok] usdt: the wallet holds 10 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x6ea26d27e9f560ff92839483f9da4ec13153e46f"], "is": 10000000}
    found: 10000000
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x6ea26d27e9f560ff92839483f9da4ec13153e46f", "has": "1626ba7e", "absent": true}
    found: absent in 6,342 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x6ea26d27e9f560ff92839483f9da4ec13153e46f", "has": "20c13b0b", "absent": true}
    found: absent in 6,342 bytes
