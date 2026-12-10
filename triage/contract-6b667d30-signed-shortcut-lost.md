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
  proxy_of: "0x5fe31dbb68cb1a7c1616454fd967b0525c5f976c"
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
- id: impl-constant
  bytecode: "0x6b667d30b7c5c204b3053259b9da831a5026a5f5"
  has: "735fe31dbb68cb1a7c1616454fd967b0525c5f976c5af4"
  says: the proxy runtime embeds its implementation address as a constant (PUSH20, GAS, DELEGATECALL)
  for:
  - proxy_of
  - upgradeable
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

This tiny proxy module recovers a signer beside direct functions; a signer whose account takes real code loses the signed path.

## Evidence

- The [proxy bytecode](https://etherscan.io/address/0x6b667d30b7c5c204b3053259b9da831a5026a5f5#code) embeds its implementation address as a constant.
- The [implementation bytecode](https://etherscan.io/address/0x5fe31dbb68cb1a7c1616454fd967b0525c5f976c#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

An unverified proxy whose runtime embeds its implementation 0x5fe31dbb68cb1a7c1616454fd967b0525c5f976c as a constant and dispatches to it. The implementation is 861 bytes and decompiles to the same two signed entries as 0x2ebd7651 (a recovery helper beside an entry that asks the signer's account). Filed on the shape; the compare target is the open question.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The proxy runtime embeds the implementation address as a constant (PUSH20, GAS, DELEGATECALL): no implementation slot, no upgrade path.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: proxy_of read from the proxy runtime's embedded implementation constant; upgradeable set from the same read. parithosh:01a25b36-9d47 (Zhipu (GLM)).
