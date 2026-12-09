---
id: contract-55761288-signed-shortcut-lost
format: 2
title: A SafeERC20 module takes signed calls beside direct ones
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5576128881cb593d430a193981970e5d65bf1854"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x328fe42e7e16892ec30b45b0299f1777c10078b0#code
  proxy_of:
  copies: 1
  family: "0x39ef0c4518572c4499bcce01853b5faa7dfc4eabc536f277cfd33ee19ff8472c"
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
  bytecode: "0x328fe42e7e16892ec30b45b0299f1777c10078b0"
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

This standalone module (6 KB) recovers a signer beside direct SafeERC20 operations; a signer whose account takes real code loses the signed paths.

## Evidence

- The [bytecode](https://etherscan.io/address/0x328fe42e7e16892ec30b45b0299f1777c10078b0#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its ABI resolves SafeERC20FailedOperation and token-operation errors; the code carries the ecrecover precompile call. The decompilation could not resolve the signed entry points or the compare target.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
