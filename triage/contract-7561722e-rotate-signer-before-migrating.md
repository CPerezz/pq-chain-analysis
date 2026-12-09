---
id: contract-7561722e-rotate-signer-before-migrating
format: 2
title: An interop module checks signatures against token ownership
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7561722ecb27d7e4ee9ea85bbdcae30c1094406c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x376bec09f9fb60da30649cc15e7641453da8a561#code
  proxy_of:
  copies: 1
  family: "0x102b54a6dc004aaef7e9a00591807baa2115116fa73fdba011761d9f9a0d4ca4"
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
  bytecode: "0x376bec09f9fb60da30649cc15e7641453da8a561"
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

This interop module validates ERC-1271 signatures whose signer must own the module token; the signer key holder taking code stops the check until the token changes hands.

## Evidence

- The [bytecode](https://etherscan.io/address/0x376bec09f9fb60da30649cc15e7641453da8a561#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). The decompilation shows isValidSignature (0x1626ba7e) recovering a 65-byte signature with ecrecover (v 27/28 enforced) and then calling ownerOf(tokenId) on the module token, plus NotHomeChain and EXECUTOR errors. The tokenId and the entry that reaches the check were not resolved.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
