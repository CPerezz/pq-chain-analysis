---
id: prizevault-76b3deb0-rotate-signer-before-migrating
format: 2
title: "PrizeVault claims stop when the ticket signer's account takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the ticket signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x76b3deb04bde97374f7a9fffe31305a2468fe62f"
  name: "PrizeVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x76b3deb04bde97374f7a9fffe31305a2468fe62f#code
  proxy_of:
  copies: 1
  family: "0x44f5383832af7cfe7ff52a64ed5770eeb5d1b337353da6f1b053908ccbc54a1b"
  upgradeable: "no"
  admin: "0xf6c02f0fdac5c03ee9f1cc60a5d9875efc4c83e3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another ticket signer with setSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: claim-ticket
  source: "0x76b3deb04bde97374f7a9fffe31305a2468fe62f"
  file: src/PrizeVault.sol
  line: 310
  has: "if (!SignatureCheckerLib.isValidSignatureNowCalldata(signer, digest, signature)) revert InvalidTicket();"
  says: a prize claim requires the stored signer's ticket over the cycle, opening, prize and caller
  for: [what, evidence-1]
- id: signer-set
  source: "0x76b3deb04bde97374f7a9fffe31305a2468fe62f"
  file: src/PrizeVault.sol
  lines: [273, 276]
  has: "function setSigner(address signer_) external onlyOwner {"
  says: the owner rotates the ticket signer
  for: [justification, action]
- id: carry-over
  source: "0x76b3deb04bde97374f7a9fffe31305a2468fe62f"
  file: src/PrizeVault.sol
  lines: [333, 335]
  has: "function release(uint64 cycleId) external {"
  says: unclaimed prizes carry over to a later cycle and the owner can withdraw them
  for: [justification]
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

This prize vault pays a cycle's prizes to winners who present the stored signer's EIP-712 ticket over the cycle, the winning opening, the prize index and the caller. A signer whose account takes real code is no longer recovered, so claims stop until the owner sets another signer or the cycle's window passes and the prizes carry over.

## Evidence

- [claim](https://etherscan.io/address/0x76b3deb04bde97374f7a9fffe31305a2468fe62f#code) requires the stored signer's ticket; [setSigner](https://etherscan.io/address/0x76b3deb04bde97374f7a9fffe31305a2468fe62f#code) is the owner's rotation, and [release](https://etherscan.io/address/0x76b3deb04bde97374f7a9fffe31305a2468fe62f#code) lifts unclaimed prizes after the window.

## Reviewer notes

### Mechanism

claim() gates on the pause, the cycle's window (start to end + CLAIM_GRACE) and the prize's chain, hashes the EIP-712 _CLAIM_TYPEHASH digest over (cycleId, openIndex, prizeIndex, msg.sender), and requires SignatureCheckerLib.isValidSignatureNowCalldata(signer, digest, signature) — a code-bearing signer is asked by ERC-1271, a plain key is recovered with ecrecover — then marks the prize claimed and pays it. setSigner (onlyOwner) rotates the key. release() lifts a cycle's unclaimed prizes after the deadline, so a dead signer delays claims until the window passes rather than locking them. Under EIP-8151 a plain-key ticket signer whose account has real code stops every claim until rotation or release; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 369 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x44f53838`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
