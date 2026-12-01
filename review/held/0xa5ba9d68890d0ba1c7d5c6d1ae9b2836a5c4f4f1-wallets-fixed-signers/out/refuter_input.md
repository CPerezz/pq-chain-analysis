# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Multisig owners must replace their keys before two move to real code

Contract: unnamed 0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x07b3f53972c8db2350f1f20fa04161765e6ece5e15dcfb59241516130f98132c.sol)

Why this severity: Breaks only if owners move to real code; until then two owners can sign a call that replaces the owners.

What happens: This wallet executes calls on ECDSA signatures from two of its three owners; such a signed call to the wallet's own setOwners replaces the owners. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code unreplaced, its holdings are locked.

What the team can do: Before an owner moves to real code, have two owners sign an execute to the wallet itself calling setOwners to drop or replace that key.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1#code) recovers each signature with ecrecover and requires each to be a flagged owner.

# Sentences of What happens

- what-1: This wallet executes calls on ECDSA signatures from two of its three owners; such a signed call to the wallet's own setOwners replaces the owners.  (checks: dispatch, thr, thrc, ecrec, isown, selfonly, setown, o0, o1, o2, olen, f0, f1, f2)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code unreplaced, its holdings are locked.  (checks: ecrec, isown, no1271a, no1271b, thr)

# Other parts and their checks

- evidence-1: checks ecrec, isown, thrc
- justification: checks thr, selfonly, setown, ecrec, isown, o0, o1, o2, olen, f0, f1, f2, c0, c1, c2
- action: checks selfonly, setown, thr, o0, o1, o2, olen, f0, f1, f2, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists six functions, including execute (0xa0ab9653) and setOwners (0xf3182e85)
    {"bytecode": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "has": "6080604052600436106100595760003560e01c806342cde4e81461009b578063a0ab9653146100c2578063aa5df9e21461031f578063affe39c114610365578063affed0e0146103ca578063f3182e85146103df57610096565b"}
    found: present in 3,654 bytes
- [ok] thr: two owner signatures are needed
    {"call": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "fn": "threshold()(uint256)", "is": 2}
    found: 2
- [ok] thrc: fewer signatures than the threshold (slot 1) revert
    {"bytecode": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "has": "600154875110156104f2"}
    found: present in 3,654 bytes
- [ok] ecrec: each signature is recovered by the precompile with all remaining gas
    {"bytecode": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "has": "6020604051602081039080840390855afa15801561"}
    found: present in 3,654 bytes
- [ok] isown: each recovered address must be flagged in the owner mapping (slot 2)
    {"bytecode": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "has": "6001600160a01b03811660009081526002602052604090205460ff16"}
    found: present in 3,654 bytes
- [ok] selfonly: setOwners requires the caller to be the wallet itself
    {"bytecode": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "has": "5b333014610a5d576040805162461bcd"}
    found: present in 3,654 bytes
- [ok] setown: setOwners writes a new threshold (slot 1) and emits OwnersSet
    {"bytecode": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "has": "826001819055507fdb6013df"}
    found: present in 3,654 bytes
- [ok] o0: owner 1
    {"call": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "fn": "ownersArr(uint256)(address)", "args": [0], "is": "0x175dcb0001bdc23d0da15dcbb6baf79da650d563"}
    found: 0x175dcb0001bdc23d0da15dcbb6baf79da650d563
- [ok] o1: owner 2
    {"call": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "fn": "ownersArr(uint256)(address)", "args": [1], "is": "0x3486ba63e1de3628ffa38b3497d55655de57195f"}
    found: 0x3486ba63e1de3628ffa38b3497d55655de57195f
- [ok] o2: owner 3
    {"call": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "fn": "ownersArr(uint256)(address)", "args": [2], "is": "0x8431d31b37f812819fc6e07e6ac9b88f6b45ac52"}
    found: 0x8431d31b37f812819fc6e07e6ac9b88f6b45ac52
- [ok] olen: the owner array holds three owners
    {"storage": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] f0: owner 1 is flagged as an owner
    {"storage": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "slot": "0xa4a3a3e55adf8c8dacbe7cc98308d8384726bcdfdc8125446fef6e6d1333c0b8", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] f1: owner 2 is flagged as an owner
    {"storage": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "slot": "0x50b0b541cd7c92cd18ada03c83a690aa5adcb9e21038ad9a58ec37b85eac4891", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] f2: owner 3 is flagged as an owner
    {"storage": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "slot": "0xfdf5599400163ea1647f39787456e32bc9e1d451562179309f1f3af2c57c906b", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c0: owner 1 has no code
    {"code": "0x175dcb0001bdc23d0da15dcbb6baf79da650d563", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0x3486ba63e1de3628ffa38b3497d55655de57195f", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 3 has no code
    {"code": "0x8431d31b37f812819fc6e07e6ac9b88f6b45ac52", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: owner 2 has sent 77 transactions
    {"nonce": "0x3486ba63e1de3628ffa38b3497d55655de57195f", "is": 77}
    found: 77
- [ok] nonce: the wallet has executed 74 signed calls
    {"call": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "fn": "nonce()(uint256)", "is": 74}
    found: 74
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "has": "1626ba7e", "absent": true}
    found: absent in 3,654 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1", "has": "20c13b0b", "absent": true}
    found: absent in 3,654 bytes
