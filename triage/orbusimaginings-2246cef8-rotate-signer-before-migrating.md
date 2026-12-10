---
id: orbusimaginings-2246cef8-rotate-signer-before-migrating
format: 2
title: OrbusImaginings mints stop if its content approver moves to code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the approver's account takes real code, and the recovery authority can replace the approver at once.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2246cef86beb6583fdd7c2bee9ace9445f065003"
  name: "OrbusImaginings"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2246cef86beb6583fdd7c2bee9ace9445f065003#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace the content approver before moving that approver's account to code, or keep the account a plain key.
evidence_level: source
checks:
- id: recover
  source: "0x2246cef86beb6583fdd7c2bee9ace9445f065003"
  file: OrbusCollectibles.sol
  line: 113
  has: "SignatureChecker.isValidSignatureNow(contentApprover, digest, r.signature)"
  says: every mint needs a signature the stored contentApprover signs, checked by the OpenZeppelin v5.4 checker
  for: [what, evidence-1, justification]
- id: rotate
  source: "0x2246cef86beb6583fdd7c2bee9ace9445f065003"
  file: OrbusCollectibles.sol
  line: 87
  has: "function replaceContentApprover(address nextApprover) external"
  says: the immutable recoveryAuthority replaces the approver and bumps the epoch, voiding older tickets
  for: [action, justification]
- id: approver
  call: "0x2246cef86beb6583fdd7c2bee9ace9445f065003"
  fn: contentApprover()(address)
  is: "0xa5cc79bd1cd150df1c8046725f105d8a0a38238a"
  says: the stored content approver at the block
  for: [what, evidence-1]
- id: approver-code
  code: "0xa5cc79bd1cd150df1c8046725f105d8a0a38238a"
  is: empty
  says: the approver's account has no code today, so it is checked with ECDSA
  for: [justification]
- id: epoch
  call: "0x2246cef86beb6583fdd7c2bee9ace9445f065003"
  fn: signerEpoch()(uint256)
  is: 0
  says: no approver rotation has happened yet
  for: [notes]
- id: minted
  call: "0x2246cef86beb6583fdd7c2bee9ace9445f065003"
  fn: totalMinted()(uint256)
  is: 29
  says: the signed mint path has run 29 times
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L16
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

OrbusImaginings mints its NFTs only against a mint request the stored `contentApprover` signs. If the approver's
account takes real code, the OpenZeppelin checker asks that account through ERC-1271 instead of ECDSA, and mints stop
until the recovery authority replaces the approver, unless the new code answers.

## Evidence

- The [verified source](https://etherscan.io/address/0x2246cef86beb6583fdd7c2bee9ace9445f065003#code) checks every
  mint with `SignatureChecker.isValidSignatureNow(contentApprover, digest, r.signature)` (OpenZeppelin v5.4: ECDSA for
  a signer without code, ERC-1271 for one with code).
- [`replaceContentApprover`](https://etherscan.io/address/0x2246cef86beb6583fdd7c2bee9ace9445f065003#code) is open
  only to the immutable recovery authority and voids older tickets by epoch.

## Reviewer notes

### Mechanism

The two immutable mint routes are the only `mint` callers; each request carries the recipient, kind, content, deadline
and the `signerEpoch` it was signed under. `mint` re-checks the epoch, hashes MINT_TYPEHASH with EIP-712 and passes the
signature to the OpenZeppelin v5.4 SignatureChecker: an approver account without code is checked with `ECDSA.tryRecover`
(a migrated account stops recovering here), an approver account with code is checked only through ERC-1271 on the
account, so the path continues exactly when the new code answers this collection's domain. `replaceContentApprover`
(only the immutable `recoveryAuthority`) swaps the approver and bumps `signerEpoch`. At the block the approver
0xa5cc79bd… and the recovery authority 0xde523dd6… are both plain keys, no rotation has happened (epoch 0), 29 NFTs
have been minted through the signed path, and the collection holds nothing.

### Checks

- eth_getCode at block 26,590,000: 15,869 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x2246cef86beb6583fdd7c2bee9ace9445f065003: verified, name OrbusImaginings
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- contentApprover() and recoveryAuthority() at block 26,590,000: 0xa5cc79bd… and 0xde523dd6…, both plain keys (no code)
- signerEpoch() at block 26,590,000: 0; totalMinted(): 29

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 401 to 500).
