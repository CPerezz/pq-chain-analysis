---
id: witplans-7fad7e06-rotate-signer-before-migrating
format: 2
title: "WITPlans discount vouchers stop until the discount signer rotates"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the discount signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7fad7e0623528a8ef5be6b21b53fc61239bcae19"
  name: "WITPlans"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7fad7e0623528a8ef5be6b21b53fc61239bcae19#code
  proxy_of:
  copies: 1
  family: "0x20ee4acb0414c894d86901db94d47e3839d18854a56ee26fa0634de28dbb6f05"
  upgradeable: "no"
  admin: "0x0aabd8db2015d394e2da7a8aa7f70fdf87fce393"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Rotate the discount signer with setDiscountSigner before its account takes code."
evidence_level: "source"
checks:
- id: voucher-recover
  source: "0x7fad7e0623528a8ef5be6b21b53fc61239bcae19"
  file: src/payments/DiscountVouchers.sol
  lines: [60, 63]
  has: "if (signer == address(0) || signer != discountSigner) revert BadVoucher();"
  says: a redeemed voucher must recover to the stored discountSigner
  for: [what, evidence-1]
- id: signer-set
  source: "0x7fad7e0623528a8ef5be6b21b53fc61239bcae19"
  file: src/payments/WITPlans.sol
  lines: [207, 209]
  has: "function setDiscountSigner(address signer) external onlyOwner {"
  says: the owner can replace the discount signer
  for: [justification, action]
- id: no-voucher
  source: "0x7fad7e0623528a8ef5be6b21b53fc61239bcae19"
  file: src/payments/DiscountVouchers.sol
  line: 58
  has: "if (v.signature.length == 0) return 0;"
  says: a purchase without a voucher still goes through at full price
  for: [what, justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This payments contract applies a purchase discount only against a voucher signed by its stored discount signer. A signer whose account takes real code is no longer recovered by ecrecover, so discounted purchases stop for everyone until the owner sets another signer; purchases without a voucher continue at full price.

## Evidence

- [_redeem](https://etherscan.io/address/0x7fad7e0623528a8ef5be6b21b53fc61239bcae19#code) recovers each voucher with ecrecover and requires the stored discountSigner; [setDiscountSigner](https://etherscan.io/address/0x7fad7e0623528a8ef5be6b21b53fc61239bcae19#code) lets the owner replace it.

## Reviewer notes

### Mechanism

WITPlans inherits DiscountVouchers. A purchase carries an optional voucher; _redeem recovers the EIP-712 digest over buyer, discount, expiry and nonce with ECDSA.recover and requires the recovered address to equal the stored discountSigner, marking one-time vouchers used. An empty signature returns a zero discount, so only the discounted path depends on the key. setDiscountSigner, restricted to the owner, rotates the key. Under EIP-8151 a discount signer whose account has real code is not recovered, and every voucher fails until rotation; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 307 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x20ee4acb`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
