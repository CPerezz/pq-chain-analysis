---
id: securespot-be5e6536-rotate-signer-before-migrating
format: 2
title: 'SecureSpot: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe5e6536acb6c5e3971b9d6008bc5bfe0ebe597e'
  name: SecureSpot
  code: verified
  code_url: https://etherscan.io/address/0xbe5e6536acb6c5e3971b9d6008bc5bfe0ebe597e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcba859fde1cdf08771d6612585e9c81d48813da6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setCouponOwner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbe5e6536acb6c5e3971b9d6008bc5bfe0ebe597e'
  file: contracts/SecureSpot.sol
  line: 148
  has: address signer = ECDSA.recover(digest, coupon.v, coupon.r, coupon.s);
  says: _isValidCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbe5e6536acb6c5e3971b9d6008bc5bfe0ebe597e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbe5e6536acb6c5e3971b9d6008bc5bfe0ebe597e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbe5e6536acb6c5e3971b9d6008bc5bfe0ebe597e'
  file: contracts/SecureSpot.sol
  line: 149
  has: return (signer == _couponOwner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xbe5e6536acb6c5e3971b9d6008bc5bfe0ebe597e'
  file: contracts/SecureSpot.sol
  line: 207
  has: function setCouponOwner
  says: setCouponOwner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _isValidCoupon recovers via ECDSA (line 148) and compares to stored _couponOwner (line 149, slot 4 set); no 1271 selector; owner-only setCouponOwner (line 207) replaces it."
  claims: "c54261e0819ea6b551e95334c9766a9b9aef91562990fba3c45b24e211fc959c"
related: []
---

## What happens

SecureSpot checks an ECDSA signature in _isValidCoupon and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setCouponOwner changes the signer.

## Evidence

- [_isValidCoupon](https://etherscan.io/address/0xbe5e6536acb6c5e3971b9d6008bc5bfe0ebe597e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCouponOwner](https://etherscan.io/address/0xbe5e6536acb6c5e3971b9d6008bc5bfe0ebe597e#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

_isValidCoupon (contracts/SecureSpot.sol, line 140) recovers a signer on line 148 and tests it on line 149 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setCouponOwner (contracts/SecureSpot.sol, line 207) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
