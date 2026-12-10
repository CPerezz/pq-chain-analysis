---
id: contract-faf57a0b-rotate-signer-before-migrating
format: 2
title: An ACL module trusts a stored signer set its owner can replace
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x77223f8738bcb5141f8bdfce65a3ed2b295985aa#code
  proxy_of: "0x77223f8738bcb5141f8bdfce65a3ed2b295985aa"
  copies: 1
  family: "0x0f43369019a3d16b08c78735a8281af3b026ef335f8dcb56e8602e1fea2e308e"
  upgradeable: "yes"
  admin: "0x5fdbec90d8b00a4b83e2fc0cccddcd1e2a1b34e2"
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
  bytecode: "0x77223f8738bcb5141f8bdfce65a3ed2b295985aa"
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

This UUPS ACL module exposes a stored signer set (getSigners, getT, isSigner) whose signatures gate its permissions; a signer key whose holder migrates stops counting until the owner re-keys.

## Evidence

- The [bytecode](https://etherscan.io/address/0x77223f8738bcb5141f8bdfce65a3ed2b295985aa#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its ABI resolves getSigners, getT, isSigner, a domain separator, an owner with a pending owner and a UUPS slot; the code carries the ecrecover precompile call. What the signatures authorise was not resolved.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
