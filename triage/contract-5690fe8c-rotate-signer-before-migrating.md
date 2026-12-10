---
id: contract-5690fe8c-rotate-signer-before-migrating
format: 2
title: Profile changes rest on stored council keys the owner can replace
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5690fe8c34fe8804ec3a80b2e76c342142452c4d"
  name: "measurementprofileregistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5#code
  proxy_of: "0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5"
  copies: 1
  family: "0x43942c65be332a03977d37f6302ab376740f3a0bb83ed02c3dfe3522f577653a"
  upgradeable: "yes"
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
  bytecode: "0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5"
  has: "2b0c1a1e"
  says: the code dispatches its credentialManager getter, the credential layer the signature checks read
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

This clearing-engine profile registry of the same market gates deployment and profile changes behind stored signatures; a council key whose holder migrates stops counting until the owner re-keys.

## Evidence

- The [bytecode](https://etherscan.io/address/0xddaafe2ba7d7b09b371be6b4d9e2b71e2ceb17c5#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy) of the same market family. Its ABI resolves clearingEngineProfiles, credentialManager, OP_SET_PROFILE, OP_UPGRADE and executeDelayChange; the code carries the ecrecover precompile call.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
