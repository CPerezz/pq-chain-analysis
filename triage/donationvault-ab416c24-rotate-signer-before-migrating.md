---
id: donationvault-ab416c24-rotate-signer-before-migrating
format: 2
title: "DonationVault wallet bindings stop until the payout signer rotates"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the payout signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  name: "DonationVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab416c24718882d9d324c5c499f2c95cb36cd40f#code
  proxy_of:
  copies: 1
  family: "0x2a7ba58265854834e39a33069b8a5e42c04a837c9a3d67a6dcb300ac17487d89"
  upgradeable: "no"
  admin: "0xaebc7898c3774f8a968045bed077a1cf1837f78e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another payout signer with setSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: bind-recover
  source: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  file: src/DonationVault.sol
  lines: [232, 233]
  has: "if (recoverError != ECDSA.RecoverError.NoError || recovered != signer) revert InvalidSignature();"
  says: binding a payout wallet requires the stored signer's signature over the binding digest
  for: [what, evidence-1]
- id: signer-set
  source: "0xab416c24718882d9d324c5c499f2c95cb36cd40f"
  file: src/DonationVault.sol
  lines: [398, 400]
  has: "function setSigner(address newSigner) external onlyOwner {"
  says: the owner rotates the payout signer, bumping the signer epoch
  for: [justification, action]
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

This donation vault lets a channel owner bind the wallet that receives redemptions of their donations only against a signature from its stored payout signer. A signer whose account takes real code is no longer recovered, so new wallet bindings stop until the owner sets another signer; redemptions of already-active bindings continue, and a rotation voids bindings that are not due yet.

## Evidence

- [bindWallet](https://etherscan.io/address/0xab416c24718882d9d324c5c499f2c95cb36cd40f#code) requires the stored signer's signature; [setSigner](https://etherscan.io/address/0xab416c24718882d9d324c5c499f2c95cb36cd40f#code) is the owner's rotation and bumps the signer epoch.

## Reviewer notes

### Mechanism

bindWallet hashes the EIP-712 BIND_TYPEHASH digest over the channel key, wallet, per-key nonce and deadline, and requires ECDSA.tryRecover to return the stored signer. The bound wallet activates after BINDING_DELAY; redeem pays the active wallet. setSigner (onlyOwner) writes the signer and increments signerEpoch, which voids pending bindings not yet due at the rotation. Under EIP-8151 a payout signer whose account has real code is not recovered, so bindWallet reverts InvalidSignature until rotation; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 320 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x2a7ba582`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
