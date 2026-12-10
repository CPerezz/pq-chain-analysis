---
id: contract-20de5c0c-signed-order-entry
format: 2
title: Floor orders are only signed; an account with code cannot place one
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-21
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7f3c6153afbadab33b99b1372e68cd1b00b26678#code
  proxy_of: "0x7f3c6153afbadab33b99b1372e68cd1b00b26678"
  copies: 1
  family: "0x48781ebd5d63a445efe35acac8812ba2978de80a14b298c4980035128da5e612"
  upgradeable: "yes"
  admin: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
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
  bytecode: "0x7f3c6153afbadab33b99b1372e68cd1b00b26678"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-21
reviews: []
related: []
---

## What happens

This order-book module places floor orders only on a signature of the order trader; an account whose owner takes real code stops recovering and cannot place orders. Nothing it holds is affected.

## Evidence

- The [bytecode](https://etherscan.io/address/0x7f3c6153afbadab33b99b1372e68cd1b00b26678#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). The decompilation resolves a floor-order path whose signature is recovered with ecrecover (its errors read "Floor: bad order signature" and "Floor: signature expired"), beside the order-book views (firstOf, head, priceOf, nonces). The recovered address is compared with the order trader named in the call.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
