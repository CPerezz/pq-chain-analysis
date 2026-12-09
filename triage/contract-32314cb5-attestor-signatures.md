---
id: contract-32314cb5-attestor-signatures
format: 2
title: Deposit attestations rest on a set of stored attestor keys
status: candidate
severity: LOW
justification: Forging the attestor keys fakes a processed deposit; the owner re-keys by a call.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x32314cb5d9d2facd281722d1b357cfa85ac090f6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3b76db8a7c0e4f9f0e0fdea5d62ba221ca716894#code
  proxy_of:
  copies: 1
  family: "0x03c98b0943b6dd18c9470b6bbbce31f1fc90a252375e39259b3f19ee49d329f3"
  upgradeable:
  admin: "0x02b5133649219ca056f7283f91189e2a92d67950"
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
  bytecode: "0x3b76db8a7c0e4f9f0e0fdea5d62ba221ca716894"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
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

This deposit registry marks withdrawals as processed on attestor signatures beside an owner signature; forging the attestor keys fakes a deposit.

## Evidence

- The [bytecode](https://etherscan.io/address/0x3b76db8a7c0e4f9f0e0fdea5d62ba221ca716894#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its ABI resolves MAX_ATTESTORS, isDepositProcessed, isNonceUsed, a domain separator, an owner and a retired flag; the code carries the ecrecover precompile call. The attestor set and its setter were not resolved.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
