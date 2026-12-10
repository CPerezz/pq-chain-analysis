---
id: contract-51ef2fab-signed-shortcut-lost
format: 2
title: Token holders lose permit if their account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x51ef2fabd68c08b3eb2fe4200bb5b16d6425d813"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2#code
  proxy_of: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  copies: 1
  family: "0xeda6626721155f11edfab1184d54b39b9a04e74fa2a0383cd4bd44155d068203"
  upgradeable: "yes"
  admin: "0xac03c870410343c0ba200b9b66a1a428dcf88760"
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
  bytecode: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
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

This sale token instance carries EIP-2612 permit beside approve and transfer. A holder whose account takes real code loses the signed path and keeps the direct ones.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified token (no proxy). The decompilation resolves permit (0xd505accf) with ecrecover, beside approve (0x095ea7b3) and transfer (0xa9059cbb), with a sale-and-twab wrapper (OnlySale, FailedTwabRange, an UUPS upgrade path and an owner).

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
