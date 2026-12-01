# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks once two owners move to real code

Contract: unnamed 0x630323602efa998792ca8de47143e29d34998325
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xa38fe394c2d587134202e0fe4c5e0a40133b11ebd76b59cbce69847ab5cdd53a.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, any two of the three owners can sign the funds out.

What happens: It spends, swaps, bridges and sets borrow details only on ECDSA signatures of two of its three owners, which nothing can change; the caller never counts. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.74 USDC is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a spendERC20 of the USDC to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x630323602efa998792ca8de47143e29d34998325#code) recovers each signature with ecrecover and requires two distinct stored owners.
- [A signed setBorrowInfo call](https://etherscan.io/tx/0xae7e065193878c9cae1f1a5d28a76b2c8b9017e1e13c7f82d9716361f78dfb03) on this wallet succeeded.

# Sentences of What happens

- what-1: It spends, swaps, bridges and sets borrow details only on ECDSA signatures of two of its three owners, which nothing can change; the caller never counts.  (checks: dispatch, owners, req, reqc, ecrec, isown, distinct, nonce, nocaller, slot4)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.74 USDC is locked.  (checks: ecrec, isown, no1271a, no1271b, req, usdc)

# Other parts and their checks

- evidence-1: checks ecrec, isown, distinct, reqc, req
- evidence-2: checks ptx
- justification: checks owners, req, reqc, ecrec, c0, c1, c2
- action: checks owners, req, usdc, c0, c1, c2, erc20sel
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists eleven functions; none sets owners
    {"bytecode": "0x630323602efa998792ca8de47143e29d34998325", "has": "57806385b2566a146101ba578063a0e67e2b146101e2578063a24f31e11461020c578063b7d5e56414610234578063c6a2a9f11461025c578063d74f8edd14610286576100e8565b806301173672146100ec5780631398a5f6146101145780633bc334171461013e57806348389f47146101665780636f94a7211461018e57"}
    found: present in 11,141 bytes
- [ok] erc20sel: spendERC20 is in the dispatcher
    {"selector": "0x630323602efa998792ca8de47143e29d34998325", "fn": "spendERC20(address,address,uint256,uint8[],bytes32[],bytes32[])"}
    found: 0x01173672 present
- [ok] reqc: the signature count must be at most the owner count (slot 4) and at least the immutable 2
    {"bytecode": "0x630323602efa998792ca8de47143e29d34998325", "has": "600480549050878790501115610dce575f80fd5b7f0000000000000000000000000000000000000000000000000000000000000002878790501015610dfd575f80fd"}
    found: present in 11,141 bytes
- [ok] ecrec: each signature is recovered by the precompile with all remaining gas
    {"bytecode": "0x630323602efa998792ca8de47143e29d34998325", "has": "602081039080840390855afa158015"}
    found: present in 11,141 bytes
- [ok] isown: each recovered address must be flagged as an owner
    {"bytecode": "0x630323602efa998792ca8de47143e29d34998325", "has": "ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661157a575f915050611622"}
    found: present in 11,141 bytes
- [ok] distinct: a recovered address equal to another one is rejected
    {"bytecode": "0x630323602efa998792ca8de47143e29d34998325", "has": "16036115f5575f92505050611622"}
    found: present in 11,141 bytes
- [ok] nonce: a signed call increments the nonce in slot 5
    {"bytecode": "0x630323602efa998792ca8de47143e29d34998325", "has": "5b600160055461060d91906121a3565b6005819055"}
    found: present in 11,141 bytes
- [ok] nocaller: CALLER is read for the ETH-received event
    {"bytecode": "0x630323602efa998792ca8de47143e29d34998325", "has": "7f5af8184bef8e4b45eb9f6ed7734d04da38ced226495548f46e0c8ff8d7d9a52433"}
    found: present in 11,141 bytes
- [ok] owners: the wallet has three owners
    {"call": "0x630323602efa998792ca8de47143e29d34998325", "fn": "getOwners()(address[])", "is": ["0xa3e12f28589b17850b58a722ebde6ef56262e69d", "0x18cf97d4b0bdd76974c3ee9e933a21834ff2a6c7", "0x89e8f8ffeb3c19356a027df1b726b4d7e230643e"]}
    found: ('0xa3e12f28589b17850b58a722ebde6ef56262e69d', '0x18cf97d4b0bdd76974c3ee9e933a21834ff2a6c7', '0x89e8f8ffeb3c19356a027df1b726b4d7e230643e')
- [ok] req: two owner signatures are needed
    {"call": "0x630323602efa998792ca8de47143e29d34998325", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] slot4: the owner count is three
    {"storage": "0x630323602efa998792ca8de47143e29d34998325", "slot": "0x4", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] ptx: a signed setBorrowInfo call on this wallet succeeded
    {"tx": "0xae7e065193878c9cae1f1a5d28a76b2c8b9017e1e13c7f82d9716361f78dfb03", "to": "0x630323602efa998792ca8de47143e29d34998325", "ok": true}
    found: block 18,346,161, to 0x630323602efa998792ca8de47143e29d34998325, succeeded
- [ok] usdc: the wallet holds 0.74 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x630323602efa998792ca8de47143e29d34998325"], "is": 736981}
    found: 736981
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x630323602efa998792ca8de47143e29d34998325", "has": "1626ba7e", "absent": true}
    found: absent in 11,141 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x630323602efa998792ca8de47143e29d34998325", "has": "20c13b0b", "absent": true}
    found: absent in 11,141 bytes
- [ok] c0: owner 1 has no code
    {"code": "0xa3e12f28589b17850b58a722ebde6ef56262e69d", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0x18cf97d4b0bdd76974c3ee9e933a21834ff2a6c7", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 3 has no code
    {"code": "0x89e8f8ffeb3c19356a027df1b726b4d7e230643e", "is": "empty"}
    found: empty, 0 bytes
