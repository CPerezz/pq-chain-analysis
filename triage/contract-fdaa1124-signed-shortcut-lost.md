---
id: contract-fdaa1124-signed-shortcut-lost
format: 2
title: Payee-side permit stops if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed authorization path stops for a signer whose account takes code; the direct calls stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xfdaa1124aeb19ba7f3d3aa4c1afbaf57798c0b44"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfdaa1124aeb19ba7f3d3aa4c1afbaf57798c0b44#code
  proxy_of:
  copies: 2
  family: "0x0a56207a002c0816010ee41ca601783a3575f10c1367eff4986a3048b5d822e0"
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
  bytecode: "0xfdaa1124aeb19ba7f3d3aa4c1afbaf57798c0b44"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
- id: permit-sel
  bytecode: "0xfdaa1124aeb19ba7f3d3aa4c1afbaf57798c0b44"
  has: "d505accf"
  says: the code dispatches the EIP-2612 permit selector
  for: [what]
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

This payment module takes EIP-2612 permits and signed authorizations with validity windows (AuthorizationExpired, AuthorizationAlreadyUsed) beside direct paths. A signer whose account takes real code stops recovering in the signed paths; the direct calls stay.

## Evidence

- The [bytecode](https://etherscan.io/address/0xfdaa1124aeb19ba7f3d3aa4c1afbaf57798c0b44#code) carries the permit selector and the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified contract (no proxy), one of two same-code addresses. The error names in its decompiled ABI (ERC2612ExpiredSignature, AuthorizationAlreadyUsed, AuthorizationExpired, AuthorizationNotYetValid, CallerMustBePayee, AccessNotListed) and the permit selector (0xd505accf) beside the ecrecover precompile call show a payments flow with signed, single-use, time-windowed authorizations beside permit. Which stored key each authorization must recover to was not fully established from the decompilation; the shape is the signed-shortcut family, with the direct call beside it.

### Checks

- Header facts: the family counts 2 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the recovered address each signed authorization is compared with.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
