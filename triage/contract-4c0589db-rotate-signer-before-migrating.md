---
id: contract-4c0589db-rotate-signer-before-migrating
format: 2
title: Claims rest on stored controller keys the owner can replace
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4c0589dbc22862babb25eb72d11bba49d84aabe8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcebb4e0d289462e848cfef6233e3233b252f66e2#code
  proxy_of: "0xcebb4e0d289462e848cfef6233e3233b252f66e2"
  copies: 1
  family: "0x00712ef36f87e579cb0679e200ceebbb7d9681e2e0a572bf0ed6090eb8804964"
  upgradeable: "yes"
  admin: "0xc945516fde9a832d0a56ac35a2d4726e5916e082"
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
  bytecode: "0xcebb4e0d289462e848cfef6233e3233b252f66e2"
  has: "a7fc7a07"
  says: the code dispatches addController, the setter of the stored controller keys
  for: [what, evidence-1]
- id: claimtypehash
  bytecode: "0xcebb4e0d289462e848cfef6233e3233b252f66e2"
  has: "80636b0509b1"
  says: the code dispatches the CLAIM_TYPEHASH getter beside the claim state
  for: [what, evidence-1]
- id: approvetypehash
  bytecode: "0xcebb4e0d289462e848cfef6233e3233b252f66e2"
  has: "8063c9f10f8c"
  says: the code dispatches the APPROVE_TYPEHASH getter beside the approve state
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

This token module pays claims against CLAIM_TYPEHASH vouchers of stored controllers beside approve-typehash paths; a controller key whose holder migrates stops counting until an admin re-keys.

## Evidence

- The [implementation bytecode](https://etherscan.io/address/0xcebb4e0d289462e848cfef6233e3233b252f66e2#code) dispatches addController and the CLAIM_TYPEHASH and APPROVE_TYPEHASH getters.

## Reviewer notes

### Mechanism

A UUPS proxy whose implementation 0xcebb4e0d289462e848cfef6233e3233b252f66e2 resolves CLAIM_TYPEHASH, APPROVE_TYPEHASH, addController, controllers, GRACE_PERIOD and STEALTH_SCHEME_ID. The claim path validates CLAIM_TYPEHASH vouchers against the stored controllers mapping: the recovered address is compared with the controller stored for the account the voucher names, and addController is the setter that re-keys it (the admin in the header is the setter's authority). The narrowed open question is the controllers() entry for the account a live claimWithSig voucher names. Path state at the block: live as far as its read guards go — the controller mapping and its addController setter are the stored re-key path, and no flag, cap or window guard was read on the claim path.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The addController dispatch and the two typehash getters above sit in the implementation bytecode.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the typehash getters and the controller setter at the block; the compare target is the controllers mapping entry for the voucher's account. parithosh:01a25b36-9d47 (Zhipu (GLM)).
