---
id: contract-cf3804fb-rotate-signer-before-migrating
format: 2
title: Token override authorizations rest on stored keys the owner can replace
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xcf3804fba3708b0a767f4ca208440828d6cdfea3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8182469bc38ff6f275f074b304ae393a3607df5a#code
  proxy_of: "0x8182469bc38ff6f275f074b304ae393a3607df5a"
  copies: 1
  family: "0x176a637a6f5e3e8c103acc3b8db3df4fd82921cc269ea3a378abaf66906fb4a8"
  upgradeable: "yes"
  admin: "0xbd1bcb03b8de3ef3a1b30da4308b8ea244eb39ba"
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
  bytecode: "0x8182469bc38ff6f275f074b304ae393a3607df5a"
  has: "8da5cb5b"
  says: the code dispatches owner, the admin whose key the authorization path trusts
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

This UUPS token module gates override flow-limit changes behind an EIP-712 authorization with nonces; a signer key whose holder migrates stops counting until the owner re-keys.

## Evidence

- The [bytecode](https://etherscan.io/address/0x8182469bc38ff6f275f074b304ae393a3607df5a#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its ABI resolves OVERRIDE_TYPEHASH, OVERRIDE_DOMAIN_SEPARATOR, isOverrideNonceUsed, getOverrideFlowLimit, an owner with a pending owner and a UUPS slot; the code carries the ecrecover precompile call. The recovered address is compared with stored authorisation state.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
