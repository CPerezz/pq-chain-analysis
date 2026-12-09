---
id: binarydex-f9a42c35-rotate-signer-before-migrating
format: 2
title: 'BinaryDex: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is locked. If the owner sets a sale phase, a signer with real code breaks coupon mints and reservations.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9a42c357709dbb27c77109823d7f1641d86aee9'
  name: BinaryDex
  code: verified
  code_url: https://etherscan.io/address/0xf9a42c357709dbb27c77109823d7f1641d86aee9#code
  copies: 2
  family: f0071db397231bf88adcc6ee93020384
  upgradeable: 'no'
  admin: '0x77f9f3747742af91e7c2074914c73857f93fe11c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 435
impact: liveness
action: Replace the signer with setAdminSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf9a42c357709dbb27c77109823d7f1641d86aee9'
  file: contracts/BinaryDex.sol
  line: 282
  has: address signer = ecrecover(_digest, _coupon.v, _coupon.r, _coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf9a42c357709dbb27c77109823d7f1641d86aee9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf9a42c357709dbb27c77109823d7f1641d86aee9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf9a42c357709dbb27c77109823d7f1641d86aee9'
  file: contracts/BinaryDex.sol
  line: 283
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf9a42c357709dbb27c77109823d7f1641d86aee9'
  file: contracts/BinaryDex.sol
  line: 270
  has: function setAdminSigner
  says: setAdminSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xaf7275b19eb7aa9936107320ce9768915be8aa47'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xf9a42c357709dbb27c77109823d7f1641d86aee9'
  file: 'contracts/BinaryDex.sol'
  line: 89
  has: 'require(phase == SalePhase.Main, "1010 mint not open for sale");'
  says: tenTenMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xf9a42c357709dbb27c77109823d7f1641d86aee9'
  fn: 'phase()(uint8)'
  is: 0
  says: At the block phase() is 0, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xf9a42c357709dbb27c77109823d7f1641d86aee9'
  file: 'contracts/BinaryDex.sol'
  lines:
  - 156
  - 162
  has: 'function setPhase(SalePhase _salePhase) external onlyOwner {'
  says: The owner can set a sale phase with setPhase
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xf9a42c357709dbb27c77109823d7f1641d86aee9'
  fn: 'owner()(address)'
  is: '0x77f9f3747742af91e7c2074914c73857f93fe11c'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: waitlist-flag
  call: '0xf9a42c357709dbb27c77109823d7f1641d86aee9'
  fn: 'canWaitlistClaimSpot()(bool)'
  is: false
  says: waitlistReserve, another signed entry, is off at the block too
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(phase == SalePhase.Main, \"1010 mint not open for sale\");') that fails at the block ( fn: 'phase()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function setPhase(SalePhase _salePhase) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "de94928e67ea4770e69539f15063ff390a96129ed01037b45f3d8b74ecc482a0"
related: []
---

## What happens

BinaryDex checks the signer's ECDSA signature for coupon mints and reservations, but the sale is locked. The owner can set a sale phase; then a signer that takes real code breaks coupon mints and reservations. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0xf9a42c357709dbb27c77109823d7f1641d86aee9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdminSigner and setPhase](https://etherscan.io/address/0xf9a42c357709dbb27c77109823d7f1641d86aee9#code) change the signer and set a sale phase, which is locked; only the owner can call them.
- The address recovered in its latest signature check on record is [0xaf72…aa47](https://etherscan.io/address/0xaf7275b19eb7aa9936107320ce9768915be8aa47), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (contracts/BinaryDex.sol, line 278) recovers a signer on line 282 and tests it on line 283 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAdminSigner (contracts/BinaryDex.sol, line 270) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phase() is 0, Locked, so tenTenMint, the signed entry, reverts at line 89. The owner, an account without code that has sent transactions, can set a sale phase with setPhase (line 156); the path is not closed for good. The other signed entries are shut the same way: sixtySixtyMint and waitListMint need the Main and Waitlist phases (lines 102, 115), and waitlistReserve needs canWaitlistClaimSpot, which is false (line 135).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
