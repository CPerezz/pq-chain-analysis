---
id: contract-5c49429f-signed-shortcut-lost
format: 2
title: A module takes signed calls beside direct ones
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5c49429f319364dd63a8210d4d1e67043b792b6f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa09a3d03eea014da947b5638fb675c36abc095a1#code
  proxy_of:
  copies: 1
  family: "0x295e8851127796a78c17b37be307f81a50fc601e2d579480b90fce9704cf03d8"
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
  bytecode: "0xa09a3d03eea014da947b5638fb675c36abc095a1"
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

This standalone module (6 KB) recovers a signer beside direct functions; a signer whose account takes real code loses the signed paths.

## Evidence

- The [bytecode](https://etherscan.io/address/0xa09a3d03eea014da947b5638fb675c36abc095a1#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its code carries the ecrecover precompile call; the decompilation could not resolve the compare target.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
