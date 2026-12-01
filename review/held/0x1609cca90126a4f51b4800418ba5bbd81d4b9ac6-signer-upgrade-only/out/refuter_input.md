# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Smart account's owner key can only be replaced by upgrading its code

Contract: unnamed 0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3,452, the operator's own (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x5147ce3947a407c95687131be01a2b8d55fd0a40#code)

Why this severity: Signed calls stop once the owner's account takes real code; only a self-authorized upgrade replaces the key.

What happens: This smart account forwards every call to a shared implementation and executes a user operation only when it recovers the stored owner's ECDSA signature. No function can replace that owner; once its account takes real code, the recovery fails for good, and nothing stored here can move again.

What the team can do: Before the owner's account takes real code, authorize an upgrade to post-quantum verification, or move the funds out.

Evidence:
- [The account's code](https://etherscan.io/address/0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6) is a proxy whose one-time setup already ran; calling it again reverts "Initialized already".
- [The shared implementation](https://etherscan.io/address/0x5147ce3947a407c95687131be01a2b8d55fd0a40) recovers signatures with the ECDSA precompile; none of its 30 dispatched functions sets a new owner.
- The stored owner has signed 10 recoveries, the latest in a [user operation](https://etherscan.io/tx/0x78a53dc58c168dc9289fbb5d01637101649073d9793e25aeb184a852583a5080) that succeeded; the account holds 1.91 ETH, and its owner has sent no transaction.

# Sentences of What happens

- what-1: This smart account forwards every call to a shared implementation and executes a user operation only when it recovers the stored owner's ECDSA signature.  (checks: slot0, ecrec, owner)
- what-2: No function can replace that owner; once its account takes real code, the recovery fails for good, and nothing stored here can move again.  (checks: setuponce, noxfer, nosetowner, nochange)

# Other parts and their checks

- evidence-1: checks setuponce, slot0
- evidence-2: checks ecrec, noxfer, nosetowner, nochange
- evidence-3: checks pasttx, owner, owncode, bal
- justification: checks setuponce, noxfer, nosetowner, nochange, ecrec
- action: checks onlyself, slot0
- whose (operator): checks owner, isowner
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode
- facts the author states beside the tool's: {"proxy_of": "0x5147ce3947a407c95687131be01a2b8d55fd0a40"}

# The author's checks, as run

- [ok] slot0: the proxy's slot 0 points to implementation 0x5147ce3947a407c95687131be01a2b8d55fd0a40
    {"storage": "0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6", "slot": "0x0000000000000000000000000000000000000000000000000000000000000000", "is": "0x0000000000000000000000005147ce3947a407c95687131be01a2b8d55fd0a40"}
    found: 0x0000000000000000000000005147ce3947a407c95687131be01a2b8d55fd0a40
- [ok] setuponce: the proxy's own one-time setup already ran and refuses to run again, before ever reaching the implementation
    {"call": "0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6", "data": "0xd1f57894000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "Initialized already"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initialized already', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200)
- [ok] owner: the stored owner at the block
    {"call": "0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6", "fn": "getOwner()(address)", "is": "0x546dea49678c1ad9968cd5248fc79b5842ddd60c"}
    found: 0x546dea49678c1ad9968cd5248fc79b5842ddd60c
- [ok] isowner: this address is recognised as the account's owner
    {"call": "0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6", "fn": "isOwner(address)(bool)", "args": ["0x546dea49678c1ad9968cd5248fc79b5842ddd60c"], "is": true}
    found: True
- [ok] owncode: the owner has no code
    {"code": "0x546dea49678c1ad9968cd5248fc79b5842ddd60c", "is": "empty"}
    found: empty, 0 bytes
- [ok] ecrec: a signature is recovered by a call to the ECDSA precompile
    {"bytecode": "0x5147ce3947a407c95687131be01a2b8d55fd0a40", "has": "20604051602081039080840390855afa"}
    found: present in 12,701 bytes
- [ok] onlyself: several state-changing functions require the caller to be the account's own address (CALLER == ADDRESS)
    {"bytecode": "0x5147ce3947a407c95687131be01a2b8d55fd0a40", "has": "5b33301461"}
    found: present in 12,701 bytes
- [ok] noxfer: no transferOwnership function is dispatched
    {"selector": "0x5147ce3947a407c95687131be01a2b8d55fd0a40", "fn": "transferOwnership(address)", "absent": true}
    found: 0xf2fde38b absent
- [ok] nosetowner: no setOwner function is dispatched
    {"selector": "0x5147ce3947a407c95687131be01a2b8d55fd0a40", "fn": "setOwner(address)", "absent": true}
    found: 0x13af4035 absent
- [ok] nochange: no changeOwner function is dispatched
    {"selector": "0x5147ce3947a407c95687131be01a2b8d55fd0a40", "fn": "changeOwner(address)", "absent": true}
    found: 0xa6f9dae1 absent
- [ok] pasttx: a user operation recovering this owner's signature, routed through the entry point, succeeded
    {"tx": "0x78a53dc58c168dc9289fbb5d01637101649073d9793e25aeb184a852583a5080", "to": "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789", "ok": true}
    found: block 18,939,824, to 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, succeeded
- [ok] bal: the account holds 1.91 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6"], "is": "1912822458258276266"}
    found: 1912822458258276266
