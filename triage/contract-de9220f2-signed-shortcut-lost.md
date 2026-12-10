---
id: contract-de9220f2-signed-shortcut-lost
format: 2
title: Work-log participants lose signed paths if their account takes code
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x826dd08a0076d0dff4b35779b2dacbda34b4d61c#code
  proxy_of: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  copies: 1
  family: "0x30610c1ba27e75e23052c8b64f31044efa8984b75bd37ad42c74f066101d13c7"
  upgradeable: "yes"
  admin: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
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
  bytecode: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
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

This drand work-log instance (already triaged for its beacon trust) also carries EIP-712 signed paths beside direct ones; a signer whose account takes real code loses the signed paths.

## Evidence

- The [bytecode](https://etherscan.io/address/0x826dd08a0076d0dff4b35779b2dacbda34b4d61c#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy), already triaged as contract-826dd08a-drand-bls-work-log (PQ-6, the BLS beacon). This card covers only its ecrecover use: the code carries the ecrecover precompile call and an EIP-712 domain, with tickets and a wire path beside an endSetup. The compare target was not resolved.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
