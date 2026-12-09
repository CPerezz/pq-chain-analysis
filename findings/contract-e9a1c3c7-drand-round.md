---
id: contract-e9a1c3c7-drand-round
format: 2
title: Unverified drand relay pays on rounds a quantum computer can foresee for a hook
status: confirmed
severity: LOW
justification: Its token has no code, so its hook and payout cannot resolve, and the round decides nothing that can be taken here.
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
impact: liveness
action: Nothing to fix while its token has no code; if that address is ever given a hook, move the round source to a post-quantum one.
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
  for: [notes, what]
- id: hook-reverts
  call: "0xe9a1c3c7455bc9b2d706fa68e511080863c58937"
  fn: "hook()(address)"
  reverts: true
  says: reading the token's hook reverts at the block, so no round can be paid through this copy
  for: [what, justification, evidence-2, action]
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
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Its token 0x5b1f...2676 holds no code, so hook() reverts and no round can be paid through this copy at the block: LOW, with the token address as the reopening condition."
  claims: "88058b3041a277405c9bf01490f914ae7c77c960c6a283570a0ce61a7e068304"
related: []
---

## What happens

This unverified contract checks a drand round's BLS12-381 signature, then reads the token's hook and its fee
vault to pay UNI. That token has no code at the block, so hook() reverts and no round can be paid here at all:
the round decides nothing anyone can take.

## Evidence

- Its [bytecode](https://etherscan.io/address/0xe9a1c3c7455bc9b2d706fa68e511080863c58937#code) calls the BLS12-381 pairing and map-to-G1 precompiles and carries the BLS signature domain tag.
- Its token [0x5b1f…2676](https://etherscan.io/address/0x5b1f03f12172f1953f69aa8a3cbba99aaff02676) has no code at the block, so the relay's hook() call reverts
  and no round can be paid through this copy.

## Reviewer notes

### Mechanism

Read from the decompile: 0x7bb336ca and 0xce50a163 check a round (0x10, 0x0f), record randomnessOf and paidOf, read
the token's hook and its feeVault, and transfer UNI to the given address. No owner, no proxy slot. no transaction called it in
the 90 days to the block. The token address has no code at the block.

### Checks

- Block 26,588,000: the bytecode markers and calls above; the heimdall 0.9.2 decompile under code/.
- Activity from XATU traces of the 90 days to the block.


### History

- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: question answered at block 26,588,000: the round only decides the hook's devFeeOf and who the caller names to be paid; the token at 0x5b1f03f12172f1953f69aa8a3cbba99aaff02676 has no code, so hook() reverts and nothing can be paid.
- 2026-12-09: confirmed LOW; the token address is the reopening condition, since code deployed there later would make the payout path run.
