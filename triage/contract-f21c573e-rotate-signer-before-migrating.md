---
id: contract-f21c573e-rotate-signer-before-migrating
format: 2
title: Round payouts rest on stored keys the owner can replace
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9109670719d25b10da5fc42e4e31be0889aee8f5#code
  proxy_of: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  copies: 1
  family: "0x1ebe6908b88efec1b068f9ddec8ff1c036da8c709d1d30467d67277a5696ee6e"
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
  bytecode: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  has: "301cf6e7"
  says: the code dispatches its payoutsPaused getter beside the signed order state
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

This UUPS payout module consumes signed orders per round (orderUsed, rounds, redeemed, payoutsPaused); a signer key whose holder migrates stops counting until the owner re-keys.

## Evidence

- The [bytecode](https://etherscan.io/address/0x9109670719d25b10da5fc42e4e31be0889aee8f5#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its ABI resolves orderUsed, payoutsPaused, rounds, redeemed, a domain separator, an owner with a pending owner and a UUPS slot; the code carries the ecrecover precompile call. The compare target was not resolved.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
