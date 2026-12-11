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

- The [bytecode](https://etherscan.io/address/0xcebb4e0d289462e848cfef6233e3233b252f66e2#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

The implementation 0xcebb4e0d checks claimWithSig and approveWithSig through OpenZeppelin 4.x SignatureChecker: tryRecover (ecrecover staticcall at pc 0x4183) first, then isValidSignature on the signer. Which address the signature is checked against (the name's owner, an approved operator, or a controller) was not decoded.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the typehash getters and the controller setter at the block; the compare target is the controllers mapping entry for the voucher's account. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): runtime read from the node at the block and matched; compare target and guard traced in the disassembly; question narrowed.
- 2026-12-11: rebased on #1563's reading; this reading keeps the question of whose signature is checked; the controllers lead is not yet read in code.

### Questions

- Whose signature do claimWithSig and approveWithSig check: the name owner's, or a controller's from controllers(address)? The first makes it a signed shortcut (ERC-1271 still answers for an account with code), the second a stored key the owner can replace.
