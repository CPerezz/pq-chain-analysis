---
id: contract-0e4e985e-payout-signer-threshold
format: 2
title: Payouts rest on a threshold of stored signer keys
status: candidate
severity: LOW
justification: Forging the payout signer quorum takes the pool; the owner re-keys by a call.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xabc7550350c7ae5d3e986063133e8ff8f1d789c8#code
  proxy_of: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  copies: 1
  family: "0x0b0a2c5c4967c5f01760f95bfa68469824c055a2def4be7f73274092ff7565a2"
  upgradeable: "yes"
  admin:
value:
  usd: 464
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
  bytecode: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  has: "7ca548c6"
  says: the code dispatches its signerCount getter, the payout threshold the signature check reads
  for: [what, evidence-1]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-5
reviews: []
related: []
---

## What happens

This payout vault releases epoch claims on a threshold of stored signer keys beside an admin path; forging the quorum takes the pool.

## Evidence

- The [bytecode](https://etherscan.io/address/0xabc7550350c7ae5d3e986063133e8ff8f1d789c8#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its ABI resolves signerCount, threshold, epoch, claim, adminWithdraw, cancel and pauseCount; the code carries the ecrecover precompile call. The signer storage and its setter were not resolved.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds 464 dollars of priced tokens.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
