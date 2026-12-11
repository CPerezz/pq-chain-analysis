---
id: contract-3da1aef3-signed-shortcut-lost
format: 2
title: A module takes signed calls beside direct ones
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3da1aef3f5ac3e48e79f044407c45b60a735b830"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503#code
  proxy_of: "0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503"
  copies: 1
  family: "0x197ac394910a64713220df059b49901c3cd57ab7395861e0889d2e9a78fa7ef8"
  upgradeable: "no"
  admin: "0x7b00d28b3a3507e93aebcfaf155ed252aa7ede91"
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
- id: impl-constant
  bytecode: "0x3da1aef3f5ac3e48e79f044407c45b60a735b830"
  has: "737de903cc9a20b4cd79e83ac5b0e60c1b0d6c75035af4"
  says: the proxy runtime embeds its implementation address as a constant (PUSH20, GAS, DELEGATECALL)
  for:
  - proxy_of
  - upgradeable
- id: eip712
  bytecode: "0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
- id: prefix
  bytecode: "0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503"
  has: "7f19457468657265756d205369676e6564204d6573736167653a0a3332"
  says: the code hashes over the EIP-191 "\x19Ethereum Signed Message:\n32" prefix, so the signature is over a 32-byte digest wrapped that way
  for: [what, evidence-2]
- id: revert
  bytecode: "0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503"
  has: "6340cd048360e01b5f526001600160a01b03831660045260245ffd"
  says: the attestation check reverts BadAttestation(address) with the failing address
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

This proxy module recovers a signer beside direct functions; a signer whose account takes real code loses the signed paths.

## Evidence

- The [proxy bytecode](https://etherscan.io/address/0x3da1aef3f5ac3e48e79f044407c45b60a735b830#code) embeds its implementation address as a constant.
- The [implementation bytecode](https://etherscan.io/address/0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503#code) hashes over the EIP-191 "\x19Ethereum Signed Message:\n32" prefix and reverts BadAttestation(address) on a failed check.

## Reviewer notes

### Mechanism

An unverified proxy whose runtime embeds its implementation 0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503 as a constant and dispatches to it. The implementation's signed entry hashes the payload over the EIP-191 32-byte-message prefix, recovers with the ecrecover precompile (0x60015afa staticcall), and reverts BadAttestation(address) with the failing address, so the recovered address is compared against a stored attestation record keyed by that address rather than an open caller argument. Which record holds the expected address, and whether an account with code can be named there, stays unread; that one storage read is the narrowed open question. Path state at the block: live as far as its read guards go — no flag, cap or window guard was found on the attestation path.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The proxy runtime embeds the implementation address as a constant (PUSH20, GAS, DELEGATECALL): no implementation slot, no upgrade path.
- The prefix and BadAttestation(address) revert bytes above sit on the same path as the recovery.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: proxy_of read from the proxy runtime's embedded implementation constant; upgradeable set from the same read. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-10: read the signed entry's hashing and revert at the block; the compare target is a stored attestation record. parithosh:01a25b36-9d47 (Zhipu (GLM)).
