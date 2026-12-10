---
id: silentkeyregistry-b67c702d-signed-shortcut-lost
format: 2
title: "SilentKey owners' signed check-ins stop when their accounts take real code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the owner's account takes real code; the owner still checks in by direct call."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2"
  name: "SilentKeyRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2#code
  proxy_of:
  copies: 1
  family: "0x1de2deb340a9869ac4ea8652d0a3eae69d734720767306bbebc5589e9afb0fba"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "An owner whose account takes code checks in with a direct call, or makes its new code answer ERC-1271."
evidence_level: "source"
checks:
- id: checkin-sig
  source: "0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2"
  file: contracts/SilentKeyRegistry.sol
  lines: [262, 266]
  has: "if (!_signedBy(owner, digest, signature)) revert BadSignature();"
  says: checkInBySig recovers the owner's EIP-712 signature with a nonce and deadline
  for: [what, evidence-1]
- id: signed-by
  source: "0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2"
  file: contracts/SilentKeyRegistry.sol
  lines: [608, 612]
  has: "return SignatureChecker.isValidERC1271SignatureNow(owner, digest, signature);"
  says: _signedBy tries ECDSA first and falls back to the owner's own ERC-1271 answer
  for: [what]
- id: checkin-direct
  source: "0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2"
  file: contracts/SilentKeyRegistry.sol
  lines: [257, 259]
  has: "_checkIn(msg.sender);"
  says: checkIn takes the same act directly from the owner's own account, with no signature
  for: [what, evidence-1, action]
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
related: [silentkeyregistry-b67c702d-revealed-secret-blocked]
---

## What happens

SilentKey is a dead-man switch registry: an owner checks in on a clock or their heirs are released. checkInBySig lets a third party pay the gas for that check-in, recovering the owner's EIP-712 signature with ecrecover, with an ERC-1271 fallback. An owner whose account takes real code is no longer recovered, so their signed check-ins stop unless their new code answers ERC-1271; the owner's own checkIn call still works.

## Evidence

- [checkInBySig](https://etherscan.io/address/0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2#code) recovers the owner's signature and falls back to ERC-1271; [checkIn](https://etherscan.io/address/0xb67c702da5e9091ee6edcbfc2e244a68a56cdda2#code) takes the same act directly from the owner's account.

## Reviewer notes

### Mechanism

checkInBySig builds the CHECKIN_TYPEHASH digest over the owner, a per-owner nonce and a deadline, and passes it to _signedBy, which calls ECDSA.tryRecover first and, when that fails or recovers another key, SignatureChecker.isValidERC1271SignatureNow on the owner. Under EIP-8151 an owner whose account has real code is not recovered by ecrecover; the signed check-in then survives only when the owner's new code answers ERC-1271 for the digest, which a plain EIP-7702 delegate need not implement. The direct checkIn takes no signature and is unaffected. An EIP-7702 delegation still recovers, so only real code stops the signed path. The registry's other recovery, reportLeak, checks a share key against its keyAddress, which ecrecover computed as curve arithmetic; that is the separate PQ-35 issue already filed on this address.

### Checks

- Header facts at block 26,590,000; row 303 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x1de2deb3`, 1 address of the sweep runs this code.
- The same address is filed as PQ-35 (silentkeyregistry-b67c702d-revealed-secret-blocked), a different issue: the revealed share key, not the check-in signature.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
