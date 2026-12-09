---
id: contract-2606bc7d-rotate-signer-before-migrating
format: 2
title: A module trusts a stored key that a setter can replace
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2606bc7dd0a9a3eef882e5a0964fe483b0985132"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3eb79328545c6cadf230f629c7ce07f48d791374#code
  proxy_of:
  copies: 1
  family: "0x01b576d8ccf2276b0f3fad47ef0340e6e447bbb93a78e9d4adff4ca7f246c00f"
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
  bytecode: "0x3eb79328545c6cadf230f629c7ce07f48d791374"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews: []
related: []
---

## What happens

This small standalone module recovers a signer and compares it with stored state; the holder must rotate the key before its account takes code.

## Evidence

- The [bytecode](https://etherscan.io/address/0x3eb79328545c6cadf230f629c7ce07f48d791374#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). The code carries the ecrecover precompile call; the decompilation could not resolve the compare target. The scan flagged the stored-comparison shape.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
