# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with two fixed owners locks its ETH once both move to real code

Contract: unnamed 0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $116, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x7ba30b1f9662173f3f4e286857900efe354122f47d39f788710e2da499f9bab1.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, one owner can sign the funds out.

What happens: This wallet pays out when its fixed executor calls with one ECDSA signature from either of its two fixed owners. An owner whose account takes real code can no longer sign; a delegation still works. Once both owners take real code, the 0.064 ETH is locked.

What the team can do: Before both owners take real code, have one owner sign and the executor send the ETH to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0#code) recovers each signature with ecrecover and requires a stored owner.
- [A signed payout](https://etherscan.io/tx/0xc7998b333cd1d8487ac21050b50904a2edfabc09da75db516d9c1b61c933dcd8) sent by the executor succeeded; 101 have run.

# Sentences of What happens

- what-1: This wallet pays out when its fixed executor calls with one ECDSA signature from either of its two fixed owners.  (checks: dispatch, execchk, exec, thr, o0, o1, o2, ecrec, isown)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once both owners take real code, the 0.064 ETH is locked.  (checks: ecrec, isown, no1271a, no1271b, bal)

# Other parts and their checks

- evidence-1: checks ecrec, isown
- evidence-2: checks payout, nonce
- justification: checks thr, o0, o1, c0, c1, ecrec, isown
- action: checks xfer2300, thr, o0, o1, exec, execcode, execnonce, execchk
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists five functions: owners, threshold, nonce, executor, execute
    {"bytecode": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "has": "60806040526004361061004a5760003560e01c8063025e7c271461004c57806342cde4e814610092578063affed0e0146100b9578063c34c08e5146100ce578063f12d394f146100e3575b"}
    found: present in 1,479 bytes
- [ok] execchk: execute requires msg.sender to equal the stored executor
    {"bytecode": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "has": "546001600160a01b031633146102f4576040805162461bcd60e51b8152602060"}
    found: present in 1,479 bytes
- [ok] ecrec: each signature is recovered by the precompile with all remaining gas
    {"bytecode": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "has": "602081039080840390855afa15801561"}
    found: present in 1,479 bytes
- [ok] isown: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2)
    {"bytecode": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "has": "6001600160a01b0316816001600160a01b03161115806104fa57506001600160a01b03811660009081526002602052604090205460ff16155b15"}
    found: present in 1,479 bytes
- [ok] thr: one owner signature is needed
    {"storage": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "slot": "0x1", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] nonce: 101 payouts have run
    {"storage": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000065"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000065
- [ok] exec: the executor is 0x61bfa25593d4963130570b44c65150f9db45769c
    {"storage": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "slot": "0x4", "is": "0x00000000000000000000000061bfa25593d4963130570b44c65150f9db45769c"}
    found: 0x00000000000000000000000061bfa25593d4963130570b44c65150f9db45769c
- [ok] execcode: the executor is an account without code
    {"code": "0x61bfa25593d4963130570b44c65150f9db45769c", "is": "empty"}
    found: empty, 0 bytes
- [ok] execnonce: the executor key has sent 2,364 transactions
    {"nonce": "0x61bfa25593d4963130570b44c65150f9db45769c", "is": 2364}
    found: 2364
- [ok] o0: 0x6835a5d8ee4e6272a60d3a56f8c92522dda116fa is a stored owner
    {"storage": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "slot": "0xa3bb10e6ef82adc0a8eb5eefe1e3e5ac31908a0ab5638f4e91d895b2d35a468d", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] o1: 0xa4dcb88568de764c79ae698867907e47cda798d1 is a stored owner
    {"storage": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "slot": "0x4b917ec6a9d23f4d7f95feffe186ba0432e8ff9b2892ffb414d3a2c0b46b032f", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] o2: the owner array holds two owners
    {"storage": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000002"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] c0: owner 0 has no code
    {"code": "0x6835a5d8ee4e6272a60d3a56f8c92522dda116fa", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0xa4dcb88568de764c79ae698867907e47cda798d1", "is": "empty"}
    found: empty, 0 bytes
- [ok] payout: a signed execute on this wallet succeeded
    {"tx": "0xc7998b333cd1d8487ac21050b50904a2edfabc09da75db516d9c1b61c933dcd8", "to": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "ok": true}
    found: block 11,684,137, to 0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0, succeeded
- [ok] bal: the wallet holds 0.064 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0"], "is": "64392988388324841"}
    found: 64392988388324841
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "has": "1626ba7e", "absent": true}
    found: absent in 1,479 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "has": "20c13b0b", "absent": true}
    found: absent in 1,479 bytes
- [ok] xfer2300: the payout CALL gets gas iszero(value)*2300 and no calldata: a 2,300-gas transfer
    {"bytecode": "0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0", "has": "87156108fc02918891818181858888f1"}
    found: present in 1,479 bytes
