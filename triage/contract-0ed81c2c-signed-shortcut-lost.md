---
id: contract-0ed81c2c-signed-shortcut-lost
format: 2
title: A small module takes signed calls beside direct ones
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b#code
  proxy_of: "0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b"
  copies: 1
  family: "0x34dcd1e55d4e301fed5e7ff45a9ecf01a09fb34cce6090d04a651fed35d10302"
  upgradeable: "no"
  admin: "0xbccbe8af1d71d05f6ea1d9be0e957cad7b487b8f"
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
  bytecode: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  has: "732ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b5af4"
  says: the proxy runtime embeds its implementation address as a constant (PUSH20, GAS, DELEGATECALL)
  for:
  - proxy_of
  - upgradeable
- id: eip712
  bytecode: "0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b"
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

This small proxy module recovers a signer beside direct functions; a signer whose account takes real code loses the signed paths.

## Evidence

- The [proxy bytecode](https://etherscan.io/address/0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da#code) embeds its implementation address as a constant.
- The [implementation bytecode](https://etherscan.io/address/0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

An unverified proxy whose runtime embeds its implementation 0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b as a constant and dispatches to it. The implementation decompiles to two small signed entries: a recovery helper (0x19045a25, ecrecover with the 65-byte and EIP-2 checks) and an entry (0x60843031) that requires the signer's account to hold code. Filed on the shape; the compare target is the open question.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The proxy runtime embeds the implementation address as a constant (PUSH20, GAS, DELEGATECALL): no implementation slot, no upgrade path.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: proxy_of read from the proxy runtime's embedded implementation constant; upgradeable set from the same read. parithosh:01a25b36-9d47 (Zhipu (GLM)).
