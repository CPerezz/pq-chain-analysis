---
id: contract-6b667d30-signed-shortcut-lost
format: 2
title: A tiny module takes a signed call beside a direct one
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6b667d30b7c5c204b3053259b9da831a5026a5f5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5fe31dbb68cb1a7c1616454fd967b0525c5f976c#code
  proxy_of:
  copies: 1
  family: "0x07196cc4cc9c9540e0dc5f0b001b5052f47b0bd7bba87a0b8a11691d80fece5c"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use the direct path once the signer's account takes code.
evidence_level: bytecode
checks:
- id: eip712
  bytecode: "0x5fe31dbb68cb1a7c1616454fd967b0525c5f976c"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews: []
related: []
---

## What happens

This tiny standalone module (861 bytes) recovers a signer beside direct functions; a signer whose account takes real code loses the signed path.

## Evidence

- The [bytecode](https://etherscan.io/address/0x5fe31dbb68cb1a7c1616454fd967b0525c5f976c#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its code carries the ecrecover precompile call; the decompilation could not resolve the compare target.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
