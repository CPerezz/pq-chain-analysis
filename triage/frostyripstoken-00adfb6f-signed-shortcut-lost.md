---
id: frostyripstoken-00adfb6f-signed-shortcut-lost
format: 2
title: "FrostyRipsToken's signed approvals and voucher claims stop for a code-bearing signer"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if a signer's account takes real code; approve and the direct airdrop still work."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  name: "FrostyRipsToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00adfb6fa0d8c202e936245e675230056d94ad7f#code
  proxy_of:
  copies: 1
  family: "0x39e5f7c281651e6107cabf8aab64ed6ef252b12724ca0daf2cfa93f43b8fc070"
  upgradeable: "no"
  admin: "0x28360d204f42fd70c40e2d2de8e91c1f2e95e337"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "A signer whose account takes code approves directly, and the owner or relayer airdrops through the direct call."
evidence_level: "source"
checks:
- id: permit-recover
  source: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  file: contracts/FrostyRipsToken.sol
  lines: [560, 561]
  has: "if (recovered == address(0) || recovered != permitOwner) revert InvalidSignature();"
  says: permit requires the holder's own signature over the EIP-2612 digest
  for: [what, evidence-1]
- id: approve-direct
  source: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  file: contracts/FrostyRipsToken.sol
  line: 319
  has: "function approve(address spender, uint256 value) external returns (bool) {"
  says: approve takes the same act directly, with no signature
  for: [what, evidence-1, action]
- id: voucher-recover
  source: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  file: contracts/FrostyRipsToken.sol
  lines: [651, 652]
  has: "if (signer == address(0) || (signer != owner && signer != relayer)) revert InvalidSignature();"
  says: a cross-chain voucher claim requires the owner's or relayer's signature
  for: [what, evidence-2]
- id: airdrop-direct
  source: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  file: contracts/FrostyRipsToken.sol
  lines: [250, 252]
  has: "if (msg.sender != owner && msg.sender != relayer) revert Unauthorized();"
  says: the owner or relayer airdrops ledger items directly, with no signature
  for: [what, evidence-2, action]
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

This token takes a holder's signature to set an allowance (permit) and the owner's or relayer's signature to pay a cross-chain airdrop voucher. A signer whose account takes real code is no longer recovered by ecrecover, so those signed paths stop for them; the holder approves directly, and the owner or relayer airdrops through the unsigned call.

## Evidence

- [permit](https://etherscan.io/address/0x00adfb6fa0d8c202e936245e675230056d94ad7f#code) requires the holder's own signature; [approve](https://etherscan.io/address/0x00adfb6fa0d8c202e936245e675230056d94ad7f#code) takes the same act directly.
- [claimCrossChainVoucher](https://etherscan.io/address/0x00adfb6fa0d8c202e936245e675230056d94ad7f#code) requires the owner's or relayer's signature; the same keys airdrop directly through the onlyOwnerOrRelayer call.

## Reviewer notes

### Mechanism

permit builds the EIP-2612 digest and requires ecrecover to return the permitOwner named in the call, then sets the allowance; approve sets it directly. claimCrossChainVoucher builds the VOUCHER_TYPEHASH digest over the recipient, USD value, external transaction id, network and deadline, and requires ecrecover to return the stored owner or relayer, then airdrops the ledger item; the same keys can airdrop the item through the direct onlyOwnerOrRelayer function (line 250), which the signed claim otherwise wraps. Under EIP-8151 a permit holder or a voucher signer whose account has real code is not recovered, so those signed calls stop; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 348 of the post-snapshot rows (#465 scan, #527 file, task #535), family `39e5f7c2`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
