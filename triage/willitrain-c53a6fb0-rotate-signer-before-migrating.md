---
id: willitrain-c53a6fb0-rotate-signer-before-migrating
format: 2
title: "WillItRain mints stop until the mint signer rotates"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the mint signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda"
  name: "WillItRain"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda#code
  proxy_of:
  copies: 1
  family: "0x3b1a4da0e734ba534f30e80385eb7c0b4d12cdfc7fd95bb5b43d39521708f32c"
  upgradeable: "no"
  admin: "0x0f16dd08f362102938385544a9ea678a2d2fe764"
value:
  usd: 28
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another mint signer with setMintSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: mint-recover
  source: "0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda"
  file: contracts/WillItRain.sol
  lines: [86, 87]
  has: "require(err == ECDSA.RecoverError.NoError && got == mintSigner, \"Bad signature\");"
  says: every mint carries a signed price quote that must recover to the stored mintSigner
  for: [what, evidence-1]
- id: signer-set
  source: "0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda"
  file: contracts/WillItRain.sol
  line: 107
  has: "function setMintSigner(address v) external onlyOwner { mintSigner = v; }"
  says: the owner rotates the mint signer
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

This NFT drop mints only against a signed price quote from its stored mint signer, checked with ecrecover. A signer whose account takes real code is no longer recovered, so new mints stop until the owner sets another signer; printing for already-minted tokens continues without a signature.

## Evidence

- [_mintSeed](https://etherscan.io/address/0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda#code) requires the stored mintSigner's signature over the sender, seed, price and expiry; [setMintSigner](https://etherscan.io/address/0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda#code) is the owner's rotation.

## Reviewer notes

### Mechanism

_mintSeed hashes the EIP-712 MINT_TYPEHASH digest over the sender, seed, price and expiry, and requires ECDSA.tryRecover to return the stored mintSigner; the mint also gates on msg.sender == tx.origin (under EIP-8141 a migrated account sends its own frame transaction and is tx.origin, so the gate keeps working for it and only locks out a relay), a blocklist and the supply cap. setMintSigner (onlyOwner) rotates the key. Under EIP-8151 a mint signer whose account has real code is not recovered, and every mint reverts Bad signature until rotation; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 350 of the post-snapshot rows (#465 scan, #527 file, task #535), family `3b1a4da0`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
