---
id: unibridgevault-abd636b0-rotate-signer-before-migrating
format: 2
title: UniBridgeVault payouts stop if its approver's account moves to code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the approver's account takes real code, and the same key can set a new approver first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  name: "UniBridgeVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xabd636b03fc1f8e14f44366886512a34d81d94b8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9af0232d757ee335a692a5348a9570582bd14426"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Set a new approver with setApprover before replacing the approver account's delegation with real code.
evidence_level: source
checks:
- id: recover
  source: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  file: project/contracts/Unibridgevault.sol
  line: 103
  has: "ECDSA.recover(digest, signature) == approver"
  says: every withdrawal is recovered with ECDSA and must match the stored approver
  for: [what, evidence-1, justification]
- id: approver
  call: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  fn: approver()(address)
  is: "0x9af0232d757ee335a692a5348a9570582bd14426"
  says: the stored approver at the block
  for: [what, evidence-1]
- id: approver-code
  code: "0x9af0232d757ee335a692a5348a9570582bd14426"
  is: delegation
  says: the approver's account is an EIP-7702 delegation, which still recovers under EIP-8151
  for: [what, justification]
- id: owner
  call: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  fn: owner()(address)
  is: "0x9af0232d757ee335a692a5348a9570582bd14426"
  says: the approver is also the owner, so both the signed path and the rotation die with one migration
  for: [notes]
- id: live
  call: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  fn: paused()(bool)
  is: false
  says: the vault is not paused, so the signed path is open
  for: [what]
- id: rotate
  source: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  file: project/contracts/Unibridgevault.sol
  line: 162
  has: "function setApprover(address approver_) external onlyOwner"
  says: the owner replaces the approver at once
  for: [action, justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L9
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

This custodial bridge vault pays out deposits against a signature from its stored `approver`. If the approver's
account takes real code, the recovery fails and payouts stop; the approver is also the owner, so the rotation path
dies with it unless a new approver is set first.

## Evidence

- The [verified source](https://etherscan.io/address/0xabd636b03fc1f8e14f44366886512a34d81d94b8#code) recovers each
  withdrawal with ECDSA and requires the stored `approver`.
- `approver()` and `owner()` are the same account at the block, an EIP-7702 delegation today; [`setApprover`](link) ([the account](https://etherscan.io/address/0xabd636b03fc1f8e14f44366886512a34d81d94b8))
  is `onlyOwner`.

## Reviewer notes

### Mechanism

Users deposit by plain ERC-20 transfer; a relayer signs EIP-712 withdrawals and anyone submits them. `withdraw`
gates on `whenNotPaused` (false at the block), the token listed, the deadline, the amount range and the unused `ref`,
then requires `ECDSA.recover(digest, signature) == approver`. The owner (the same key) can pay without a signature
only through `withdrawFor` and `recoverToken`, so if the key migrates unprepared, held deposits cannot leave through
any path: the approver that must sign is gone and the owner that could pay or rotate is gone with it. Under EIP-8151
the account's EIP-7702 delegation still recovers today; replacing the delegation with real code is what breaks both.

### Checks

- eth_getCode at block 26,590,000: 7,193 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x9af0232d757ee335a692a5348a9570582bd14426
- Sourcify/Blockscout for 0xabd636b03fc1f8e14f44366886512a34d81d94b8: verified, name UniBridgeVault
- value at block 26,590,000: 0.00 ETH + 1 priced token = $1
- approver() and owner() at block 26,590,000: the same 0x9af0232d…; its code is the 23-byte EIP-7702 designator
  0xef0100… for delegate 0x000000005c84f8fd50b21cac312528a64437030e
- paused() at block 26,590,000: false

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 401 to 500).
