---
id: contract-d8d0d21a-passkey-lock-vote
format: 2
title: 'System lock voted with master passkeys a quantum attacker could forge'
status: confirmed
severity: LOW
justification: 'Each passkey only adds to a call its master must send from its own account; forging one alone changes nothing.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0x3f9887bb14a5a26e2620d62d8bf78b27274ac17bca3942cda63edc27af7ebf8b.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: m1
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  fn: 'master1()(address)'
  is: '0x64ddef79687642483fa2c659b4cc5bd41977b2a4'
  says: 'the first master account'
  for:
  - what
  - evidence-1
- id: m2
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  fn: 'master2()(address)'
  is: '0xa57ab15cb776a817ffceeb4c74a856228310175d'
  says: 'the second master account'
  for:
  - what
  - evidence-1
- id: m1-code
  code: '0x64ddef79687642483fa2c659b4cc5bd41977b2a4'
  is: delegation
  says: 'the first master is an EIP-7702 account, controlled by its ECDSA key'
  for:
  - justification
- id: m2-code
  code: '0xa57ab15cb776a817ffceeb4c74a856228310175d'
  is: delegation
  says: 'the second master is an EIP-7702 account, controlled by its ECDSA key'
  for:
  - justification
- id: pk1
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  fn: 'passkey(address)(bytes32,bytes32)'
  args:
  - '0x64ddef79687642483fa2c659b4cc5bd41977b2a4'
  is:
  - '0x8f692a7d8b7a97605c53f9e5c2707e8584ad60ea907d90bfffdfc2043de1d4db'
  - '0xdd3bf10eaa2bfa08c3f8d10e1edee7953e06765a6b16004bc22f591e9d469a2e'
  says: 'a P-256 public key is enrolled for the first master'
  for:
  - evidence-2
  - what
- id: pk2
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  fn: 'passkey(address)(bytes32,bytes32)'
  args:
  - '0xa57ab15cb776a817ffceeb4c74a856228310175d'
  is:
  - '0xfb6ac33d4b1d3bedd5c75f043e6a7e987d82229dbc04b554a6dbff97d1cd60d8'
  - '0x28575b645ddc01b16a6caddd2c259716339b268883c8f7659cd658bb5d549d2f'
  says: 'a P-256 public key is enrolled for the second master'
  for:
  - evidence-2
- id: precompile
  bytecode: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  has: '6101005afa'
  says: 'the code staticcalls the P-256 precompile at 0x100'
  for:
  - evidence-2
  - what
- id: reader
  bytecode: '0x26a0ffad75b26fedd4a4175920a7a3a3e23cad2f'
  has: 'd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  says: 'the system contract that reads the lock names this contract'
  for:
  - evidence-3
  - what
- id: status
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  fn: 'lockStatus()(bool,uint256)'
  is:
  - False
  - '2'
  says: 'at the block the lock is off, at epoch 2'
  for:
  - evidence-3
  - notes
- id: vote
  tx: '0xb8c45580344c4862c65a6d07113c288dd9c81cede9c8a16ff7cc67badb6af169'
  ok: True
  says: 'the second master enrolled its passkey with a call from its own account, signed by that passkey'
  for:
  - notes
- id: m3
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  data: '0x56497ef3'
  is: '000000000000000000000000e550bcfb777b448a3117931abadf9f47aa1e2528'
  says: 'the code names a third account beside the two masters'
  for:
  - what
  - evidence-1
- id: m3-code
  code: '0xe550bcfb777b448a3117931abadf9f47aa1e2528'
  is: delegation
  says: 'the third account is an EIP-7702 account, controlled by its ECDSA key'
  for:
  - evidence-1
  - justification
- id: pk3
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  fn: 'passkey(address)(bytes32,bytes32)'
  args:
  - '0xe550bcfb777b448a3117931abadf9f47aa1e2528'
  is:
  - '0xae733bc298e8421204c514a4e99ff82de869476fc6945e7720fe3381bb10b4a2'
  - '0x82c735f6c9e1c7d172aeaca8a0f6a7894bd02f0e805e8a2eca92aa6bb7da5a5c'
  says: 'a P-256 public key is enrolled for the third account'
  for:
  - evidence-2
- id: lock-m1
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  data: '0xdd4670640000000000000000000000000000000000000000000000000000000000000002'
  from: '0x64ddef79687642483fa2c659b4cc5bd41977b2a4'
  is: '0x'
  says: 'the first master can call lock with no passkey'
  for:
  - what
  - evidence-1
- id: lock-m2
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  data: '0xdd4670640000000000000000000000000000000000000000000000000000000000000002'
  from: '0xa57ab15cb776a817ffceeb4c74a856228310175d'
  is: '0x'
  says: 'the second master can call lock with no passkey'
  for:
  - what
  - evidence-1
- id: lock-m3
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  data: '0xdd4670640000000000000000000000000000000000000000000000000000000000000002'
  from: '0xe550bcfb777b448a3117931abadf9f47aa1e2528'
  is: '0x'
  says: 'the third account can call lock with no passkey'
  for:
  - what
  - evidence-1
- id: lock-other
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  data: '0xdd4670640000000000000000000000000000000000000000000000000000000000000002'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x30cd7471'
  says: 'any other address is refused with NotOwner()'
  for:
  - evidence-1
- id: vote-ok
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  at: 26585520
  data: '0xf33eeca30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b17fa7b0000000000000000000000000000000000000000000000000000000000000060cdc550bb60bc533198894c27e38e140b5852e9baf457d90cca6c31908b6c59943f4fa44f51da592184a01992c561d520be66ceba83feb9e62ca661ae164cb59b0000000000000000000000000000000000000000000000000000000000000017000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000025a167904903cf3c7f27e8677216051144fc74e58a3ab15b261b3666fabcde82231d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008e7b2274797065223a22776562617574686e2e676574222c226368616c6c656e6765223a224a7047366f48773061626d566f47626c316e6773653341665234637032556f70346f777a55366c6b72386f222c226f726967696e223a2268747470733a2f2f6d616e616765722e7375706572736565642e78797a222c2263726f73734f726967696e223a66616c73657d000000000000000000000000000000000000'
  from: '0x64ddef79687642483fa2c659b4cc5bd41977b2a4'
  is: '0x'
  says: 'the first master''s unlock vote, with its passkey assertion, runs the block before it was mined'
  for:
  - what
  - justification
  - evidence-2
- id: vote-badsig
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  at: 26585520
  data: '0xf33eeca30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b17fa7b0000000000000000000000000000000000000000000000000000000000000060cdcf50bb60bc533198894c27e38e140b5852e9baf457d90cca6c31908b6c59943f4fa44f51da592184a01992c561d520be66ceba83feb9e62ca661ae164cb59b0000000000000000000000000000000000000000000000000000000000000017000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000025a167904903cf3c7f27e8677216051144fc74e58a3ab15b261b3666fabcde82231d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008e7b2274797065223a22776562617574686e2e676574222c226368616c6c656e6765223a224a7047366f48773061626d566f47626c316e6773653341665234637032556f70346f777a55366c6b72386f222c226f726967696e223a2268747470733a2f2f6d616e616765722e7375706572736565642e78797a222c2263726f73734f726967696e223a66616c73657d000000000000000000000000000000000000'
  from: '0x64ddef79687642483fa2c659b4cc5bd41977b2a4'
  reverts_with: '0x1f3e0de8'
  says: 'the same vote with one byte of the P-256 signature changed is refused with InvalidApproval()'
  for:
  - what
  - justification
  - evidence-2
- id: vote-other
  call: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  at: 26585520
  data: '0xf33eeca30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b17fa7b0000000000000000000000000000000000000000000000000000000000000060cdc550bb60bc533198894c27e38e140b5852e9baf457d90cca6c31908b6c59943f4fa44f51da592184a01992c561d520be66ceba83feb9e62ca661ae164cb59b0000000000000000000000000000000000000000000000000000000000000017000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000025a167904903cf3c7f27e8677216051144fc74e58a3ab15b261b3666fabcde82231d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008e7b2274797065223a22776562617574686e2e676574222c226368616c6c656e6765223a224a7047366f48773061626d566f47626c316e6773653341665234637032556f70346f777a55366c6b72386f222c226f726967696e223a2268747470733a2f2f6d616e616765722e7375706572736565642e78797a222c2263726f73734f726967696e223a66616c73657d000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x30cd7471'
  says: 'the same vote with its valid passkey assertion, sent by another address, is refused with NotOwner()'
  for:
  - what
  - justification
  - evidence-2
- id: locked-before
  storage: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  slot: '0x0'
  at: 26585520
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the lock was on before the second vote'
  for:
  - evidence-3
  - notes
- id: unlocked-after
  storage: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  slot: '0x0'
  at: 26585521
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the lock was off after the block of the second vote'
  for:
  - evidence-3
  - notes
- id: unlock-tx
  tx: '0x9accac0f1b8956b48d2f57a4b634c8624f2a4de4c500bdde87f6aa258896278d'
  ok: True
  says: 'the first master''s vote that turned the lock off succeeded'
  for:
  - evidence-3
  - notes
- id: lockaddr
  call: '0x26a0ffad75b26fedd4a4175920a7a3a3e23cad2f'
  data: '0xa4f0d7d0'
  is: '000000000000000000000000d8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  says: 'the order contract''s LOCK() is this contract'
  for:
  - what
  - evidence-3
- id: orders
  tx: '0x50f8137ad8c4648db6f7773130de2657de933f021417080b7d0553e5e4d8a209'
  to: '0x26a0ffad75b26fedd4a4175920a7a3a3e23cad2f'
  ok: True
  says: 'the first master ran queued orders on the order contract while the lock was off'
  for:
  - notes
- id: votes
  logs: '0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69'
  topic: '0xf963c924ce926ccde9c73be7acdf2c6723f78755bf3cffa305b0febf9e3e860e'
  from: 26585436
  to: 26585521
  count: 2
  says: 'two unlock votes were cast from creation to the block the lock went off'
  for:
  - what
  - evidence-3
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: the three masters can lock and others get NotOwner, a replayed vote passes but fails when altered or sent by another address, and LOCK() on the order contract names it"
  claims: "b1fa453da8ca19070366cbc8874b8d755eeab94534d7e48cb8de34d0471e8254"
related: []
---

## What happens

This contract holds the lock of a small vault system; its order contract reads it before running orders. Any of three fixed accounts can turn the lock on. Turning it off takes votes from two of them, each sent from its own account with its passkey (P-256). A forged passkey alone changes nothing.

## Evidence

- The [contract](https://etherscan.io/address/0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69#code) names three accounts, all EIP-7702 accounts; any of them, and no other address, can turn the lock on.
- Each has a P-256 key enrolled. A [vote](https://etherscan.io/tx/0x9accac0f1b8956b48d2f57a4b634c8624f2a4de4c500bdde87f6aa258896278d) fails with one signature byte changed, or sent from another address.
- The [order contract](https://etherscan.io/address/0x26a0ffad75b26fedd4a4175920a7a3a3e23cad2f#code) names it as its lock, and [this vote](https://etherscan.io/tx/0x9accac0f1b8956b48d2f57a4b634c8624f2a4de4c500bdde87f6aa258896278d), the second, turned it off.

## Reviewer notes

### Mechanism

Unverified, 8,084 bytes, one of 13 contracts created in blocks 26,585,434 to 26,585,466 by deployer contract 0x03450654ae3b5b9062e2861a9771a2404423739e (itself created by the first master). Three accounts are fixed in the code: master1 0x64dd…b2a4, master2 0xa57a…175d and 0xe550bcfb777b448a3117931abadf9f47aa1e2528 (getter 0x56497ef3). Every state-changing function first requires msg.sender to be one of them (else NotOwner, 0x30cd7471). lock(epoch) takes no passkey. 0x2a519aaf enrolls the sender's passkey (x, y, deadline, a WebAuthn assertion signed by that new key); 0xf33eeca3 (epoch, deadline, assertion) is an unlock vote: lock on, right epoch, not yet voted, deadline within 300 s, then the sender's passkey checked with SHA-256 and precompile 0x100 (InvalidApproval, 0x1f3e0de8, on a bad signature). The creation code starts it locked at epoch 1; the third account and master1 voted at blocks 26,585,518 and 26,585,521, which turned it off at epoch 2. The order contract 0x26a0ffad75b26fedd4a4175920a7a3a3e23cad2f (LOCK() = this contract) reads lockStatus on two paths.

### Checks

- eth_getCode at block 26,590,000: 8,084 bytes; not verified; no proxy, no owner.
- Callers: the three accounts (enrolments at blocks 26,585,487, 26,585,501 and 26,585,515, then the two votes), and 0x26a0ffad75b26fedd4a4175920a7a3a3e23cad2f (33 staticcalls).
- Vote path: master1's real vote replayed by eth_call at block 26,585,520 succeeds; with one byte of r changed it fails with InvalidApproval; sent from another address it fails with NotOwner. lock(2) from each account succeeds at block 26,590,000.
- What the lock stops, a probe outside the checks: the order run 0x50f8…a209 (master1 running queued orders) replayed by eth_call at block 26,585,967 succeeds; with this contract's slot 0 set to 1 (lock on), or slot 1 set to 3 (a later epoch), by state override, it fails with 0xb87823d5. So turning the lock on stops queued orders from running.
- Value at block 26,590,000: $0. The system's vault 0x487933c0a80da996d7bcb304666fe8b09a666719 holds about $1 of USDC.

### History

- 2026-12-09: filed for task #465: created at block 26,585,436, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): a vote needs both the account's own call and its passkey (replayed vote, altered signature, other sender); a third account holds a passkey too; the lock stops queued orders on the order contract (state-override probe); team question dropped (#209).
