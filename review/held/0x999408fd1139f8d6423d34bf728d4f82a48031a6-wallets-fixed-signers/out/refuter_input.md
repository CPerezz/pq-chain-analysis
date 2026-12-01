# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Single-owner relay account must rotate its key before migrating

Contract: unnamed 0x999408fd1139f8d6423d34bf728d4f82a48031a6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $984, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x93799dc0a4c2bb65a643ef6f2d1d392e5c9caf40df2afe4e83b533f83a0124ba.sol)

Why this severity: Nothing breaks unless the owner migrates unprepared; a signed forward can first rotate the owner itself.

What happens: This account runs a call only with its one owner's ECDSA signature; anyone may relay it. An owner whose account takes real code stops counting; an EIP-7702 delegation still works. A signed forward can delegatecall code that overwrites the owner; only an unprepared migration locks the 0.545 ETH.

What the team can do: Before taking real code, rotate the owner with a signed callType-1 forward to code that overwrites slot 1, or move the ETH out.

Evidence:
- [The account](https://etherscan.io/address/0x999408fd1139f8d6423d34bf728d4f82a48031a6) is a minimal clone of unverified code and holds 0.5453 ETH.
- [Its code](https://etherscan.io/address/0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d#code) reverts "Owner did not sign this meta-transaction" unless the recovered address is the owner.
- [The same code](https://etherscan.io/address/0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d#code) delegatecalls an owner-named target and data once the owner signs callType 1, instead of calling it.

# Sentences of What happens

- what-1: This account runs a call only with its one owner's ECDSA signature; anyone may relay it.  (checks: clone, signed, sel-fwd, sel-batch, owner)
- what-2: An owner whose account takes real code stops counting; an EIP-7702 delegation still works.  (checks: signed, owner)
- what-3: A signed forward can delegatecall code that overwrites the owner; only an unprepared migration locks the 0.545 ETH.  (checks: calltype-gate, delegatecall-path, slot1, bal)

# Other parts and their checks

- evidence-1: checks clone, bal
- evidence-2: checks signed
- evidence-3: checks calltype-gate, delegatecall-path, call-path
- justification: checks signed, delegatecall-path
- action: checks delegatecall-path, slot1, owner
- whose (users): checks owner, ocode, bal
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] clone: the account is a 45-byte minimal clone
    {"code": "0x999408fd1139f8d6423d34bf728d4f82a48031a6", "is": "contract", "bytes": 45}
    found: contract, 45 bytes
- [ok] clonetarget: the clone delegates to 0x55b6be9e
    {"bytecode": "0x999408fd1139f8d6423d34bf728d4f82a48031a6", "has": "55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d"}
    found: present in 45 bytes
- [ok] signed: the code reverts with 'Owner did not sign this meta-transaction' when the recovered address is not the owner
    {"bytecode": "0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d", "has": "4f776e657220646964206e6f74207369676e2074686973206d6574612d747261"}
    found: present in 5,376 bytes
- [ok] calltype-gate: the code reverts with 'Signer did not pick a valid call...' when the callType is not 0 or 1
    {"bytecode": "0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d", "has": "5369676e657220646964206e6f74207069636b20612076616c69642063616c6c"}
    found: present in 5,376 bytes
- [ok] call-path: one branch executes CALL(target, value, data), forwarding all gas
    {"bytecode": "0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d", "has": "6040518083038185875af1"}
    found: present in 5,376 bytes
- [ok] delegatecall-path: the other branch executes DELEGATECALL(target, data), forwarding all gas, in the account's own storage context
    {"bytecode": "0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d", "has": "600060405180830381855af4"}
    found: present in 5,376 bytes
- [ok] sel-fwd: the single meta-transaction entry point's selector 0x412ae033 is in the dispatcher
    {"bytecode": "0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d", "has": "63412ae033"}
    found: present in 5,376 bytes
- [ok] sel-batch: the batch entry point's selector 0x617f32e3 is in the dispatcher
    {"bytecode": "0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d", "has": "63617f32e3"}
    found: present in 5,376 bytes
- [ok] owner: the account's owner
    {"call": "0x999408fd1139f8d6423d34bf728d4f82a48031a6", "fn": "owner()(address)", "is": "0xc522acdcdd763b6ba5e75f1d5fe93e564da74c05"}
    found: 0xc522acdcdd763b6ba5e75f1d5fe93e564da74c05
- [ok] slot1: the owner is stored in slot 1, an ordinary storage slot
    {"storage": "0x999408fd1139f8d6423d34bf728d4f82a48031a6", "slot": "0x1", "is": "0x000000000000000000000000c522acdcdd763b6ba5e75f1d5fe93e564da74c05"}
    found: 0x000000000000000000000000c522acdcdd763b6ba5e75f1d5fe93e564da74c05
- [ok] init-closed: init itself cannot set a new owner once one is stored
    {"call": "0x999408fd1139f8d6423d34bf728d4f82a48031a6", "data": "0x19ab453c0000000000000000000000000000000000000000000000000000000000000001", "reverts_with": "Owner is already set"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Owner is already set', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020)
- [ok] ocode: the owner holds no code
    {"code": "0xc522acdcdd763b6ba5e75f1d5fe93e564da74c05", "is": "empty"}
    found: empty, 0 bytes
- [ok] onon: the owner has never sent a transaction itself
    {"nonce": "0xc522acdcdd763b6ba5e75f1d5fe93e564da74c05", "is": 0}
    found: 0
- [ok] bal: the account holds 0.5453 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x999408fd1139f8d6423d34bf728d4f82a48031a6"], "is": "545283030006855760"}
    found: 545283030006855760
