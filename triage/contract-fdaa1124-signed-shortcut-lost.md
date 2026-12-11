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
- id: flag
  bytecode: "0xfdaa1124aeb19ba7f3d3aa4c1afbaf57798c0b44"
  has: "205460ff16"
  says: the signed entry reads a single-use flag before verifying, so each authorization is consumed once
  for: [what, evidence-2]
- id: prefix
  bytecode: "0xfdaa1124aeb19ba7f3d3aa4c1afbaf57798c0b44"
  has: "60405161190160f01b"
  says: the code hashes over the EIP-191 25-byte-message prefix, so the signature is over a wrapped EIP-712 digest
  for: [what, evidence-2]
- id: compare
  bytecode: "0xfdaa1124aeb19ba7f3d3aa4c1afbaf57798c0b44"
  has: "90811691168181036105755700"
  says: after the recovery the code compares the recovered address with an address taken from the call's arguments, no storage read between
  for: [what, evidence-2]
- id: markused
  bytecode: "0xfdaa1124aeb19ba7f3d3aa4c1afbaf57798c0b44"
  has: "60ff19166001179055"
  says: the entry marks the authorization used after the check, so the single-use flag pairs with the compare above
  for: [what, evidence-2]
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
- The [bytecode](https://etherscan.io/address/0xfdaa1124aeb19ba7f3d3aa4c1afbaf57798c0b44#code) compares the recovered address with an address named in the call and marks the authorization used.

## Reviewer notes

### Mechanism

A standalone unverified contract (no proxy), one of two same-code addresses. The error names in its decompiled ABI (ERC2612ExpiredSignature, AuthorizationAlreadyUsed, AuthorizationExpired, AuthorizationNotYetValid, CallerMustBePayee, AccessNotListed) and the permit selector (0xd505accf) show a payments flow with signed, single-use, time-windowed authorizations beside permit. The signed entry 0xe73c7187 reads a single-use flag, hashes over the EIP-191 25-byte prefix, recovers with the ecrecover precompile, and compares the recovered address against an address taken directly from the call's arguments (no storage read between recovery and compare; error 0x25c00723 on mismatch), then marks the authorization used. So the compare target is the signer named in each authorization's own calldata; the narrowed open question is which argument position a live authorization puts it in, read from one live transaction's calldata. Path state at the block: live as far as its read guards go — the guards are per-authorization (a single-use flag set after use and the validity windows behind the AuthorizationExpired and AuthorizationNotYetValid errors), all satisfiable by a fresh authorization, and no global guard was found on the entry.

### Checks

- Header facts: the family counts 2 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The flag read, EIP-191 prefix, compare and mark-used bytes above all sit in the signed entry's bytecode range.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the signed entry's flag, prefix, compare and mark-used bytes at the block; the compare target is the signer named in the call. parithosh:01a25b36-9d47 (Zhipu (GLM)).
