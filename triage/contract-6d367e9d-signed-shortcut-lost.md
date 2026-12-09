---
id: contract-6d367e9d-signed-shortcut-lost
format: 2
title: A gated-call module takes signed permissions beside direct ones
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6d367e9d7e160a38dd593d1d41eb3c9d4f8930a6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1#code
  proxy_of: "0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1"
  copies: 1
  family: "0x3628f947ef36e7c23fef764332410a56abff02dfa88d82c5cb2e8fe9190d5c39"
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
  bytecode: "0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1"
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

This UUPS module gates handler calls behind stored permissions and signed entries; a signer whose account takes real code loses the signed paths.

## Evidence

- The [bytecode](https://etherscan.io/address/0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its ABI resolves getGCHandlerAddress, isPermitted, isPermittedPersistent, isPermittedTransient, pause and an owner with a pending owner; the code carries the ecrecover precompile call. The compare target was not resolved.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
