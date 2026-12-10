---
id: quantumchipsv2-36ca4d5f-rotate-signer-before-migrating
format: 2
title: "QuantumChipsV2 claims stop when the voucher signer's account takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the voucher signer's account takes real code; the owner can set another before lock."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  name: "QuantumChipsV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7#code
  proxy_of:
  copies: 1
  family: "0x487fca94457fa40e85e193c441d0657efa96527eafedcb0f7a50a326c7dec3ba"
  upgradeable: "no"
  admin: "0x3f665386b41fa15c5cccee983050a236e6a10108"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another voucher signer with setVoucherSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: claim-recover
  source: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  file: contracts/QuantumChipsV2.sol
  lines: [257, 258]
  has: "require(signer != address(0) && signer == voucherSigner, \"BAD_VOUCHER\");"
  says: a claim requires the stored voucherSigner's signature over the wallet and deadline
  for: [what, evidence-1]
- id: claim-gated
  source: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  file: contracts/QuantumChipsV2.sol
  lines: [247, 248]
  has: "require(setupLocked, \"NOT_READY\");"
  says: claims open only once the owner locks the setup, which is not done at the block
  for: [what, justification]
- id: signer-set
  source: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  file: contracts/QuantumChipsV2.sol
  lines: [156, 158]
  has: "function setVoucherSigner(address s) external onlyOwner onlyBeforeLock {"
  says: the owner rotates the voucher signer while the setup is unlocked
  for: [justification, action]
- id: signer
  call: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  fn: voucherSigner()(address)
  is: "0x000000000000000000000000b7212eba6e01d7e125ed56099266ed375bb0bdc4"
  says: the stored voucher signer at the block
  for: [what]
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

This NFT contract hands out chips to wallets that present a signature from its stored voucher signer, but claims open only when the owner locks the setup. At the block the setup is unlocked, so no claim can run yet; once the owner locks it, a voucher signer whose account takes real code is no longer recovered by ecrecover, and claims stop until the owner sets another signer.

## Evidence

- [claim](https://etherscan.io/address/0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7#code) requires the stored voucherSigner's signature; [setVoucherSigner](https://etherscan.io/address/0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7#code) and [lockSetup](https://etherscan.io/address/0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7#code) are the owner's setup controls.

## Reviewer notes

### Mechanism

claim(deadline, v, r, s) requires setupLocked, checks the deadline, hashes the EIP-712 claim digest over the wallet and deadline, and requires ecrecover to return the stored voucherSigner, then mints the chip. The setup phase (setVoucherSigner, lockSetup, airdrop) is owner-only and closes for good at lockSetup, which itself requires a signer to be set. At the block setupLocked reads false, so the signed path is dormant and reopenable by the owner's lockSetup; after the lock, setVoucherSigner is no longer available, so the signer set at lock time is the last one. Under EIP-8151 a voucher signer whose account takes real code stops every claim; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 372 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x487fca94`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
