---
id: contract-d8d0d21a-passkey-lock-vote
format: 2
title: 'System lock voted with master passkeys a quantum attacker could forge'
status: candidate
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
  says: 'a transaction in which the second master called this contract succeeded'
  for:
  - evidence-3
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract holds the lock of a small vault system, which another of its contracts reads. Its two master accounts each have a passkey (P-256) enrolled and vote by calling it. A quantum attacker who derives a passkey's key still needs that master's own account to vote.

## Evidence

- The [contract](https://etherscan.io/address/0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69#code) names two master accounts, both EIP-7702 accounts.
- A P-256 key is enrolled for each master, and [its code](https://etherscan.io/address/0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69#code) calls the P-256 precompile at 0x100.
- The [system contract](https://etherscan.io/address/0x26a0ffad75b26fedd4a4175920a7a3a3e23cad2f#code) that reads the lock names it, and a [master's call](https://etherscan.io/tx/0xb8c45580344c4862c65a6d07113c288dd9c81cede9c8a16ff7cc67badb6af169) to it succeeded.

## Reviewer notes

### Mechanism

Unverified, 8,084 bytes, one of 13 contracts created in blocks 26,585,434 to 26,585,466 by deployer contract 0x03450654ae3b5b9062e2861a9771a2404423739e (itself created by the first master). Selectors: lock(uint256), lockStatus(), passkey(address), votes(), votedEpoch(address), enrolled(), master1(), master2(), RP_ID_HASH (SHA-256 of a relying-party id), APPROVAL_WINDOW (300 s) and two unnamed vote functions that check a deadline within 300 s and a WebAuthn assertion (precompile 0x100). The heimdall 0.9.2 decompile (linked) shows each state-changing function requiring msg.sender to be a fixed account, then the sender's enrolled passkey; a third constant account, 0xe550bcfb777b448a3117931abadf9f47aa1e2528, also called it. 0x26a0ffad75b26fedd4a4175920a7a3a3e23cad2f staticcalled lockStatus 33 times. The system's vault 0x487933c0a80da996d7bcb304666fe8b09a666719 holds about $1 of USDC; the rest hold nothing.

### Checks

- eth_getCode at block 26,590,000: 8,084 bytes; not verified; no proxy, no owner.
- Callers: the two masters and 0xe550bcfb777b448a3117931abadf9f47aa1e2528 (five calls), and 0x26a0ffad75b26fedd4a4175920a7a3a3e23cad2f (33 staticcalls).
- Value at block 26,590,000: $0.

### History

- 2026-12-09: filed for task #465: created at block 26,585,436, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.

### Questions

- Does every vote need both the master's own call and its passkey, as the decompiled code suggests, and what does the lock stop in the system?
- Which team runs this system: no verified source or team statement names it.
