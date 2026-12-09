---
id: contract-888fa9ea-rotate-signer-before-migrating
format: 2
title: Betting claims rest on stored keys the owner can replace
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x888fa9ea1368466254cc10b4b2bd91785dcf4ca6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9630a066a605b20fd5b0e95f09b88310cc033994#code
  proxy_of: "0x9630a066a605b20fd5b0e95f09b88310cc033994"
  copies: 1
  family: "0x42c76c3dfe8261243fc2c654afb8838f2cf58cfab657ce207c9524db9737ff80"
  upgradeable: "yes"
  admin: "0xd46239da5d7839a309bc05bea1d17df80ed3958a"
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
  bytecode: "0x9630a066a605b20fd5b0e95f09b88310cc033994"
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

This UUPS betting-pool module settles options and pays claims with a paused state and a domain separator; a signer key whose holder migrates stops counting until the owner re-keys.

## Evidence

- The [bytecode](https://etherscan.io/address/0x9630a066a605b20fd5b0e95f09b88310cc033994#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its ABI resolves BETTING_CUTOFF, PROFIT_FEE_BPS, balances, an owner and a UUPS slot; the code carries the ecrecover precompile call. What the signatures authorise was not resolved.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
