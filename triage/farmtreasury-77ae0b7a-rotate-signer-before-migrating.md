---
id: farmtreasury-77ae0b7a-rotate-signer-before-migrating
format: 2
title: "FarmTreasury redemptions stop when the payout signer's account takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the payout signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  name: "FarmTreasury"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a#code
  proxy_of:
  copies: 1
  family: "0x3520ab1c223dcd01753dc2bc0613c5716b7111c1e818eb3deda44d57e6f43a3b"
  upgradeable: "no"
  admin: "0xaebc7898c3774f8a968045bed077a1cf1837f78e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "funds-locked"
action: "The owner sets another payout signer with setSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: redeem-recover
  source: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  file: src/FarmTreasury.sol
  lines: [110, 111]
  has: "if (recoverError != ECDSA.RecoverError.NoError || recovered != signer) revert InvalidSignature();"
  says: every redemption requires the stored signer's signature over the account's cumulative amount
  for: [what, evidence-1]
- id: signer-set
  source: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  file: src/FarmTreasury.sol
  lines: [147, 149]
  has: "function setSigner(address newSigner) external onlyOwner {"
  says: the owner rotates the payout signer
  for: [justification, action]
- id: ownership-guard
  source: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  file: src/FarmTreasury.sol
  lines: [159, 166]
  has: "if (newOwner == signer) revert SignerMustNotBeOwner();"
  says: ownership cannot pass to the signer and cannot be renounced, so a rotation key stays
  for: [notes]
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

This treasury pays a channel's redeemed donations only against a signature from its stored payout signer, recovered with ecrecover. A signer whose account takes real code is no longer recovered, so redemptions stop and the owed amounts stay in the treasury until the owner sets another signer; ownership cannot be renounced or handed to the signer, so a rotation key remains.

## Evidence

- [redeem](https://etherscan.io/address/0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a#code) requires the stored signer's signature; [setSigner](https://etherscan.io/address/0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a#code) is the owner's rotation, and ownership cannot be renounced or merged with the signer.

## Reviewer notes

### Mechanism

redeem hashes the EIP-712 REDEEM_TYPEHASH digest over the account, its cumulative amount and a deadline, and requires ECDSA.tryRecover to return the stored signer; it pays the owed difference under a daily cap (1% of the balance, fixed). setSigner (onlyOwner) rotates the key; transferOwnership refuses the signer itself and renounceOwnership reverts, so the owner key that can rotate always exists. Under EIP-8151 a payout signer whose account has real code is not recovered, and redeem reverts InvalidSignature until rotation; an EIP-7702 delegation still recovers. If nobody rotates, user redemptions stay in the treasury, hence funds-locked; the owner's convertEth and convertToken move funds to other addresses, not to users.

### Checks

- Header facts at block 26,590,000; row 339 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x3520ab1c`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
