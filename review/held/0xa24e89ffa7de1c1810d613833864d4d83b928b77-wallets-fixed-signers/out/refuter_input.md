# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-two fixed-owner wallet locks once one owner moves to real code

Contract: unnamed 0xa24e89ffa7de1c1810d613833864d4d83b928b77
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x66a33e55490927eb7604b9b6e1174da74079813fb789193f0d1524b4c504fc25.sol)

Why this severity: Breaks only if an owner moves its account to real code; before that, the two owners can sign the funds out.

What happens: This wallet spends only on ECDSA signatures of both of its owners, which no function can change; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner takes real code, its 0.0005 ETH is locked.

What the team can do: Before an owner moves to real code, have both owners sign a spend of the ETH to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xa24e89ffa7de1c1810d613833864d4d83b928b77#code) recovers each signature with ecrecover and requires as many distinct stored owners as getRequired, which is two.

# Sentences of What happens

- what-1: This wallet spends only on ECDSA signatures of both of its owners, which no function can change; the caller never counts as an owner.  (checks: dispatch, owners, req, reqc, ecrec, isown, distinct, nonce)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner takes real code, its 0.0005 ETH is locked.  (checks: ecrec, isown, no1271a, no1271b, req, bal)

# Other parts and their checks

- evidence-1: checks ecrec, isown, distinct, reqc, req
- justification: checks owners, req, reqc, ecrec, c0, c1
- action: checks owners, req, bal, xfer, c0, c1
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists seven functions; none sets owners
    {"bytecode": "0xa24e89ffa7de1c1810d613833864d4d83b928b77", "has": "806301173672146100d35780631398a5f61461020957806385b2566a14610234578063a0e67e2b1461034a578063c6a2a9f1146103b6578063d0590bad146103e1578063d74f8edd1461044a57"}
    found: present in 3,297 bytes
- [ok] reqc: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
    {"bytecode": "0xa24e89ffa7de1c1810d613833864d4d83b928b77", "has": "60018054905087511115151561091f57600080fd5b60025487511015151561093157600080fd"}
    found: present in 3,297 bytes
- [ok] ecrec: each signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0xa24e89ffa7de1c1810d613833864d4d83b928b77", "has": "6020810390808403906000865af115"}
    found: present in 3,297 bytes
- [ok] isown: each recovered address must be flagged as an owner
    {"bytecode": "0xa24e89ffa7de1c1810d613833864d4d83b928b77", "has": "ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff161515610c1c57600080fd"}
    found: present in 3,297 bytes
- [ok] distinct: a recovered address equal to another one is rejected
    {"bytecode": "0xa24e89ffa7de1c1810d613833864d4d83b928b77", "has": "161415610c9057600080fd"}
    found: present in 3,297 bytes
- [ok] nonce: a spend increments the nonce in slot 3
    {"bytecode": "0xa24e89ffa7de1c1810d613833864d4d83b928b77", "has": "5b6001600354016003819055"}
    found: present in 3,297 bytes
- [ok] xfer: spend pays ETH with a 2,300-gas transfer
    {"bytecode": "0xa24e89ffa7de1c1810d613833864d4d83b928b77", "has": "73ffffffffffffffffffffffffffffffffffffffff166108fc"}
    found: present in 3,297 bytes
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0xa24e89ffa7de1c1810d613833864d4d83b928b77", "has": "1626ba7e", "absent": true}
    found: absent in 3,297 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0xa24e89ffa7de1c1810d613833864d4d83b928b77", "has": "20c13b0b", "absent": true}
    found: absent in 3,297 bytes
- [ok] owners: the wallet has two owners
    {"call": "0xa24e89ffa7de1c1810d613833864d4d83b928b77", "fn": "getOwners()(address[])", "is": ["0x7f516beae16135e4aa9a96e2492de23c99c4ad5d", "0x0310700b77ae39be9f576c2e394b85be4e58dce1"]}
    found: ('0x7f516beae16135e4aa9a96e2492de23c99c4ad5d', '0x0310700b77ae39be9f576c2e394b85be4e58dce1')
- [ok] req: two owner signatures are needed
    {"call": "0xa24e89ffa7de1c1810d613833864d4d83b928b77", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] bal: the wallet holds 0.0005 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xa24e89ffa7de1c1810d613833864d4d83b928b77"], "is": "500000000000000"}
    found: 500000000000000
- [ok] c0: owner 1 has no code
    {"code": "0x7f516beae16135e4aa9a96e2492de23c99c4ad5d", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0x0310700b77ae39be9f576c2e394b85be4e58dce1", "is": "empty"}
    found: empty, 0 bytes
