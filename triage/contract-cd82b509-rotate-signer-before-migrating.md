---
id: contract-cd82b509-rotate-signer-before-migrating
format: 2
title: A hook module trusts stored signer keys its owner can replace
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xcd82b509a099b69e612ebc8c20bbe9f900b17402"
  name: "basicaccount"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3500b5a7b73d691b32cec7bb7346dc16e78808a3#code
  proxy_of:
  copies: 1
  family: "0x417a57b54862fbe843a73d6114e0517f84db602477d6dfa4e42209d1e97bf7c1"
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
  bytecode: "0x3500b5a7b73d691b32cec7bb7346dc16e78808a3"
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

This hook-and-roles module validates signed meta-transactions against stored permissions; a signer key whose holder migrates stops counting until the owner re-keys.

## Evidence

- The [bytecode](https://etherscan.io/address/0x3500b5a7b73d691b32cec7bb7346dc16e78808a3#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its ABI resolves hook and role limits (MAX_HOOKS_PER_SELECTOR, MAX_ROLES), meta-tx permissions and ECDSA signature errors; the code carries the ecrecover precompile call. The stored comparison and the setter guard are the open questions.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
