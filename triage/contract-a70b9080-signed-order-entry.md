---
id: contract-a70b9080-signed-order-entry
format: 2
title: Margin loops are entered only by signature
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-21
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa70b90806683585ea4dd899ab18dec945e1dd069"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14#code
  proxy_of:
  copies: 1
  family: "0x11de6fd01784c270786b2765c95f3c942097e8a8e1864d9b78118dda4d2e90ea"
  upgradeable:
  admin: "0x5a4888e0c1a91a55d83de24cabe2d4c96d1bfc19"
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
  bytecode: "0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14"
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

This margin module (a loan token with a collateral vault and a relayer) validates signed intents through ERC-1271-shaped checks; an account whose owner takes real code stops recovering and cannot enter. Nothing it holds is affected.

## Evidence

- The [bytecode](https://etherscan.io/address/0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). The decompilation shows isValidSignature (0x1626ba7e) and ecrecover over intents bound to the contract as the EIP-712 verifying contract, with the signature carried in the call. The recovered address is compared with the intent signer named in the call.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
