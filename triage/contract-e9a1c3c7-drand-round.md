---
id: contract-e9a1c3c7-drand-round
format: 2
title: Unverified drand relay pays on rounds a quantum computer can foresee for a hook
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xe9a1c3c7455bc9b2d706fa68e511080863c58937"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0x3090d2054d3ba3c081bb03c8abb30de7e4cf560d1b27e44a0bcbaf5072b9e1bc.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: m-600f6001
  bytecode: "0xe9a1c3c7455bc9b2d706fa68e511080863c58937"
  has: 600f6001600160a01b
  says: the code calls the BLS12-381 pairing precompile 0x0f
  for: [what, evidence-1]
- id: m-60106001
  bytecode: "0xe9a1c3c7455bc9b2d706fa68e511080863c58937"
  has: 60106001600160a01b
  says: and the map-to-G1 precompile 0x10
  for: [what, evidence-1]
- id: m-424c535f
  bytecode: "0xe9a1c3c7455bc9b2d706fa68e511080863c58937"
  has: 424c535f534947
  says: the code carries the BLS signature domain tag ("BLS_SIG")
  for: [what, evidence-1]
- id: m-5f584d44
  bytecode: "0xe9a1c3c7455bc9b2d706fa68e511080863c58937"
  has: 5f584d443a534841
  says: and its hash-to-curve suite ("_XMD:SHA")
  for: [what, evidence-1]
- id: m-5b1f03f1
  bytecode: "0xe9a1c3c7455bc9b2d706fa68e511080863c58937"
  has: 5b1f03f12172f1953f69aa8a3cbba99aaff02676
  says: the code holds the token whose hook and fee vault it reads
  for: [what, evidence-2]
- id: m-1f9840a8
  bytecode: "0xe9a1c3c7455bc9b2d706fa68e511080863c58937"
  has: 1f9840a85d5af5bf1d1762f925bdaddc4201f984
  says: the code pays in UNI
  for: [what, evidence-2]
- id: token
  code: "0x5b1f03f12172f1953f69aa8a3cbba99aaff02676"
  is: empty
  says: the token whose hook it reads has no code at the block, so its payout calls cannot run yet
  for: [notes]
- id: no-proxy
  storage: "0xe9a1c3c7455bc9b2d706fa68e511080863c58937"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified contract records drand rounds for a token's hook after checking them with a BLS12-381 pairing, and
pays UNI from the hook's fee vault. A quantum computer that recovers drand's key knows each round in advance; what a
round decides in the hook is not established.

## Evidence

- Its [bytecode](https://etherscan.io/address/0xe9a1c3c7455bc9b2d706fa68e511080863c58937#code) calls the BLS12-381 pairing and map-to-G1 precompiles and carries the BLS signature domain tag.
- It reads the hook of [a token](https://etherscan.io/address/0x5b1f03f12172f1953f69aa8a3cbba99aaff02676) and pays UNI (0x1f98...f984).

## Reviewer notes

### Mechanism

Read from the decompile: 0x7bb336ca and 0xce50a163 check a round (0x10, 0x0f), record randomnessOf and paidOf, read
the token's hook and its feeVault, and transfer UNI to the given address. No owner, no proxy slot. no transaction called it in
the 90 days to the block. The token address has no code at the block.

### Checks

- Block 26,588,000: the bytecode markers and calls above; the heimdall 0.9.2 decompile under code/.
- Activity from XATU traces of the 90 days to the block.

### Questions

- What does a round decide in the hook, and who is paid? Severity and impact wait on that.
- Is this copy in use while its token has no code?

### History

- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
