# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
TAP pool locks unreleased deposits if its fixed signer takes real code

Contract: unnamed 0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 23 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xde4d718457a07daf0ad9cf9bc9b0079bf633aa874340e225e5dd92b28de987e3.sol)

Why this severity: Breaks only if the governance signer moves its own account to real code.

What happens: The owner can post a claim root, change the epoch cap or rescue tokens only with an ECDSA signature of a signer fixed in the code. If that signer takes real code, none pass: of 2,207 TAP held, all beyond the 62.4 posted roots cover stays locked. An EIP-7702 delegation keeps working.

What the team can do: Before signer 0x199e54a7... moves to real code, post claim roots that release the deposits; a rescue takes only the surplus.

Evidence:
- [The pool's code](https://etherscan.io/address/0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28#code) reverts with "bad governance signature" unless the recovered address is the constant signer.

# Sentences of What happens

- what-1: The owner can post a claim root, change the epoch cap or rescue tokens only with an ECDSA signature of a signer fixed in the code.  (checks: sigcmp, ecrec, owngate, owner)
- what-2: If that signer takes real code, none pass: of 2,207 TAP held, all beyond the 62.4 posted roots cover stays locked. An EIP-7702 delegation keeps working.  (checks: sigcmp, bal, spent, deposited)

# Other parts and their checks

- evidence-1: checks sigcmp, ecrec
- justification: checks sigcmp, ecrec, gcode, gnonce
- action: checks sigcmp, bal, surplusfn, rescue1
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] sigcmp: the recovered address must equal the constant governance signer
    {"bytecode": "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28", "has": "000000000000000000000000199e54a7dfe9dcfd4567fd635a298e2902d0f8b36001600160a01b0316816001600160a01b031614611dbd5760405162461bcd60e51b"}
    found: present in 10,378 bytes
- [ok] ecrec: the signature is recovered by the precompile with all gas
    {"bytecode": "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 10,378 bytes
- [ok] owngate: proposals require the owner in slot 0 as caller
    {"bytecode": "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28", "has": "6000546001600160a01b03163314611296"}
    found: present in 10,378 bytes
- [ok] owner: the owner is 0x3f940484...
    {"call": "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28", "fn": "owner()(address)", "is": "0x3f9404848cc6e13bdd9a59150aa8d26481566acd"}
    found: 0x3f9404848cc6e13bdd9a59150aa8d26481566acd
- [ok] gcode: the governance signer has no code
    {"code": "0x199e54a7dfe9dcfd4567fd635a298e2902d0f8b3", "is": "empty"}
    found: empty, 0 bytes
- [ok] gnonce: the governance signer has sent no transaction
    {"nonce": "0x199e54a7dfe9dcfd4567fd635a298e2902d0f8b3", "is": 0}
    found: 0
- [ok] bal: the pool holds 2,207 TAP
    {"call": "0x5e7f6e008c6d9d7ad4c7eb75bd4ce62864cc7454", "fn": "balanceOf(address)(uint256)", "args": ["0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28"], "is": "2207151915080542381752"}
    found: 2207151915080542381752
- [ok] spent: posted roots cover 62.4 TAP of spend
    {"call": "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28", "fn": "cumulativeSpent()(uint256)", "is": "62426713350795848086"}
    found: 62426713350795848086
- [ok] deposited: 2,222.8 TAP were deposited in all
    {"call": "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28", "fn": "totalDeposited()(uint256)", "is": "2222758593418241343774"}
    found: 2222758593418241343774
- [ok] surplusfn: a rescue is capped at the surplus: the balance minus what deposits are still owed
    {"bytecode": "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28", "has": "6000601a54601954601854601754611acd919061278c565b611ad7919061278c565b611ae1919061278c565b9050808211611af157"}
    found: present in 10,378 bytes
- [ok] rescue1: the owner cannot even propose a 1-wei rescue: the surplus is 0 at the block
    {"call": "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28", "data": "0xa01ed07e0000000000000000000000003f9404848cc6e13bdd9a59150aa8d26481566acd000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0x3f9404848cc6e13bdd9a59150aa8d26481566acd", "reverts_with": "exceeds surplus"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: exceeds surplus', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000)
