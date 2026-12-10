---
id: contract-32c43083-rotate-signer-before-migrating
format: 2
title: Market operations rest on stored council keys the owner can replace
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x32c4308306c508b3f403140f766dfe075e80c3de"
  name: "registry"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3#code
  proxy_of: "0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3"
  copies: 1
  family: "0x0d865d907e317b3aee48e64c98febd722679273b63813c0a9c3d646802352646"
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
- id: selector
  bytecode: "0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3"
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

This money-market facet registry gates asset listings, oracle configs and redemption changes behind stored risk-council signatures; a council key whose holder migrates stops counting until the owner re-keys.

## Evidence

- The [bytecode](https://etherscan.io/address/0x88cf7ac8d6eef6e331b93964cbeed88179bddbb3#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its ABI resolves InvalidRiskCouncil, getOracleConfigs, assetConfigFacet, credentialManager and executeDelayChange; the code carries the ecrecover precompile call. The council key storage and its setter were not resolved.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
