---
id: contract-3da1aef3-signed-shortcut-lost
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
  address: "0x3da1aef3f5ac3e48e79f044407c45b60a735b830"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503#code
  proxy_of:
  copies: 1
  family: "0x197ac394910a64713220df059b49901c3cd57ab7395861e0889d2e9a78fa7ef8"
  upgradeable:
  admin: "0x7b00d28b3a3507e93aebcfaf155ed252aa7ede91"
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
  bytecode: "0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503"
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

This standalone module (3 KB) recovers a signer beside direct functions; a signer whose account takes real code loses the signed paths.

## Evidence

- The [bytecode](https://etherscan.io/address/0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its code carries the ecrecover precompile call; the decompilation could not resolve the compare target.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
