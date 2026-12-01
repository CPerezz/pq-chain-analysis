# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Three-owner multisig locks its funds once any one owner migrates

Contract: unnamed 0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,303, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x63b551a6b30b71bfbae79d1ba09df5368ebd84cfefabe976d4d5bdd9caf78820.sol)

Why this severity: Every payout needs all three fixed owners' ECDSA signatures; once any one owner has real code, no payout passes.

What happens: This wallet pays out only when three fixed owners sign with ECDSA in increasing order; nothing checks who calls it. An owner with real code can no longer sign; a delegation still works. Once any one owner migrates, the 2.2 BNB held locks.

What the team can do: Have all three owners sign a transfer of the funds to a wallet with replaceable owners before any one moves to real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21) recovers each signature with ecrecover, requires owners in strictly increasing order, three in all.
- [A 3-of-3 signed payout](https://etherscan.io/tx/0xe2ea2243828da99e83c19da426158bb1cbd582dfe415ed5b5544295a0f2a1fb5) moved its BNB out; all three owners hold no code.

# Sentences of What happens

- what-1: This wallet pays out only when three fixed owners sign with ECDSA in increasing order; nothing checks who calls it.  (checks: ecrec, order, owner, thr, dispatch)
- what-2: An owner with real code can no longer sign; a delegation still works. Once any one owner migrates, the 2.2 BNB held locks.  (checks: ecrec, order, no1271a, no1271b, thr, o3, bnbbal)

# Other parts and their checks

- evidence-1: checks ecrec, order, thr
- evidence-2: checks payout, nonce, o0, o1, o2, c0, c1, c2
- justification: checks dispatch, order, owner, thr, o3
- action: checks o0, o1, o2, o3, thr, dispatch
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists five functions (nonce, a hashing helper, ownersArr, threshold, execute); none sets owners or threshold
    {"bytecode": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "has": "60806040526004361061006c5763ffffffff7c010000000000000000000000000000000000000000000000000000000060003504166342cde4e8811461006e5780636b5cf27114610095578063aa5df9e2146100fe578063affed0e014610132578063f12d394f14610147575b005b34"}
    found: present in 2,394 bytes
- [ok] execsel: execute is the only payable function, and takes no caller-identifying argument
    {"selector": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "fn": "execute(uint8[],bytes32[],bytes32[],address,uint256,bytes)"}
    found: 0xf12d394f present
- [ok] ecrec: each signature is recovered by a CALL to the precompile forwarding all remaining gas
    {"bytecode": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "has": "90865af1158015610773573d"}
    found: present in 2,394 bytes
- [ok] order: each recovered address must exceed the previous one, reverting 'strictly ordered signatures required' otherwise
    {"bytecode": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "has": "5050604051601f190151925050600160a060020a03808516908316116108085760"}
    found: present in 2,394 bytes
- [ok] owner: each recovered address must be flagged in the isOwner mapping (slot 2), reverting 'only owners can sign' otherwise
    {"bytecode": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "has": "600160a060020a03821660009081526002602052604090205460ff16151561087a57"}
    found: present in 2,394 bytes
- [ok] thr: three owner signatures are needed, and the wallet has exactly three owners
    {"call": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "fn": "threshold()(uint256)", "is": 3}
    found: 3
- [ok] nonce: 11 signed executes have run
    {"call": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "fn": "nonce()(uint256)", "is": 11}
    found: 11
- [ok] payout: a 3-of-3 signed execute moved BNB out of the wallet
    {"tx": "0xe2ea2243828da99e83c19da426158bb1cbd582dfe415ed5b5544295a0f2a1fb5", "to": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "ok": true}
    found: block 6,630,078, to 0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21, succeeded
- [ok] bnbbal: the wallet holds 2.202 BNB
    {"call": "0xb8c77482e45f1f44de1745f52c74426c631bdd52", "fn": "balanceOf(address)(uint256)", "args": ["0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21"], "is": "2202000000000000000"}
    found: 2202000000000000000
- [ok] no1271a: the ERC-1271 selector returns no data
    {"call": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "data": "0x1626ba7e", "is": "0x"}
    found: 0x
- [ok] no1271b: the legacy ERC-1271 selector returns no data
    {"call": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "data": "0x20c13b0b", "is": "0x"}
    found: 0x
- [ok] o0: owner 0 at the block
    {"call": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "fn": "ownersArr(uint256)(address)", "args": [0], "is": "0x17399e4759f089a23a89b90f4792656e9141357e"}
    found: 0x17399e4759f089a23a89b90f4792656e9141357e
- [ok] o1: owner 1 at the block
    {"call": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "fn": "ownersArr(uint256)(address)", "args": [1], "is": "0x5d5ed85f13976366eca6375dcb07a4a4ae44aa00"}
    found: 0x5d5ed85f13976366eca6375dcb07a4a4ae44aa00
- [ok] o2: owner 2 at the block
    {"call": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "fn": "ownersArr(uint256)(address)", "args": [2], "is": "0xc2eaba45587708712500f2e9e34867ed6c895f9b"}
    found: 0xc2eaba45587708712500f2e9e34867ed6c895f9b
- [ok] o3: there is no fourth owner
    {"call": "0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21", "fn": "ownersArr(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: owner 0 has no code
    {"code": "0x17399e4759f089a23a89b90f4792656e9141357e", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0x5d5ed85f13976366eca6375dcb07a4a4ae44aa00", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 has no code
    {"code": "0xc2eaba45587708712500f2e9e34867ed6c895f9b", "is": "empty"}
    found: empty, 0 bytes
