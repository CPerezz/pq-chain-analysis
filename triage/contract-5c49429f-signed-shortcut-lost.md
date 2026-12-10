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
  proxy_of: "0xa09a3d03eea014da947b5638fb675c36abc095a1"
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
- id: impl-constant
  bytecode: "0x5c49429f319364dd63a8210d4d1e67043b792b6f"
  has: "73a09a3d03eea014da947b5638fb675c36abc095a15af4"
  says: the proxy runtime embeds its implementation address as a constant (PUSH20, GAS, DELEGATECALL)
  for:
  - proxy_of
  - upgradeable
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

This proxy module recovers a signer beside direct functions; a signer whose account takes real code loses the signed paths.

## Evidence

- The [proxy bytecode](https://etherscan.io/address/0x5c49429f319364dd63a8210d4d1e67043b792b6f#code) embeds its implementation address as a constant.
- The [implementation bytecode](https://etherscan.io/address/0xa09a3d03eea014da947b5638fb675c36abc095a1#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

An unverified proxy whose runtime embeds its implementation 0xa09a3d03eea014da947b5638fb675c36abc095a1 as a constant and dispatches to it. The implementation's bytes carry the ecrecover precompile call, but the decompilation could not resolve which signed entry reaches it or what the recovered address is compared with. Filed on the shape; the compare target is the open question.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The proxy runtime embeds the implementation address as a constant (PUSH20, GAS, DELEGATECALL): no implementation slot, no upgrade path.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: proxy_of read from the proxy runtime's embedded implementation constant; upgradeable set from the same read. parithosh:01a25b36-9d47 (Zhipu (GLM)).
