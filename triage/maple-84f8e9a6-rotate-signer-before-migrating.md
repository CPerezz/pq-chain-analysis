---
id: maple-84f8e9a6-rotate-signer-before-migrating
format: 2
title: "Maple swap authorizations stop when the stored signer's account takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the stored signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  name: "Maple"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x84f8e9a6c9cc12fe911259372efca5582c4ae557#code
  proxy_of:
  copies: 1
  family: "0x325d8185d43ebe20498c0d080ada6f290381c8c1ee514911ac9eed3d69a20e67"
  upgradeable:
  admin: "0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another signer with setCoinListAddress before the signer's account takes code."
evidence_level: "source"
checks:
- id: swap-verify
  source: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  file: src/swap/v2/Swap.sol
  lines: [104, 123]
  has: "require(ECDSA.recover(digest, r, vs) == coinList, Unauthorized());"
  says: every swap must carry a signature that recovers to the stored coinList address
  for: [what, evidence-1]
- id: signer-set
  source: "0x84f8e9a6c9cc12fe911259372efca5582c4ae557"
  file: src/swap/v2/Swap.sol
  lines: [85, 91]
  has: "function setCoinListAddress(address addr) external onlyOwner returns (bool) {"
  says: the owner rotates the stored signer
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

This Maple swap contract checks every swap against a signature from its stored coinList address, recovered with ecrecover over the user's request. A signer whose account takes real code is no longer recovered, so swaps stop for every user until the owner sets another signer.

## Evidence

- [verify](https://etherscan.io/address/0x84f8e9a6c9cc12fe911259372efca5582c4ae557#code) requires the swap's signature to recover to the stored coinList address; [setCoinListAddress](https://etherscan.io/address/0x84f8e9a6c9cc12fe911259372efca5582c4ae557#code) is the owner's rotation.

## Reviewer notes

### Mechanism

swap() builds the EIP-712 VerifyRequest digest over the side, payment token, sender, attribution, the user's nonce, expiry and amount, and verify() requires ECDSA.recover(digest, r, vs) to return the stored coinList address (Solady ECDSA, tryRecover semantics inside). The coinList address is set in the constructor and changed only by setCoinListAddress (onlyOwner). Under EIP-8151 a coinList signer whose account has real code is not recovered, and every swap reverts Unauthorized until rotation; an EIP-7702 delegation still recovers. The owner can also pause swaps by level.

### Checks

- Header facts at block 26,590,000; row 336 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x325d8185`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
