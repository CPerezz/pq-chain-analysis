---
id: swapescrow-d67fc2e3-rotate-signer-before-migrating
format: 2
title: SwapEscrow stops opening deposit orders if its quote signer moves to code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the quote signer's account moves to code, and the owner can rotate it at once.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd67fc2e33d73838a381b0c7fd16fe60189564d74"
  name: "SwapEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd67fc2e33d73838a381b0c7fd16fe60189564d74#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc3150d425b0e7eee88774703d27997aeee4cee60"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new quote signer with setQuoteSigner before moving the quote signer's account to code.
evidence_level: source
checks:
- id: recover
  source: "0xd67fc2e33d73838a381b0c7fd16fe60189564d74"
  file: src/SwapEscrow.sol
  lines: [230, 231]
  has: "signer != quoteSigner"
  says: every opened order's quote signature is recovered with ECDSA and must match the stored quoteSigner
  for: [what, evidence-1, justification]
- id: signer
  call: "0xd67fc2e33d73838a381b0c7fd16fe60189564d74"
  fn: quoteSigner()(address)
  is: "0x55d2a108e35cb97f051639d7f92b884c609d3d47"
  says: the stored quote signer at the block
  for: [what, evidence-1]
- id: signer-code
  code: "0x55d2a108e35cb97f051639d7f92b884c609d3d47"
  is: empty
  says: the quote signer's account has no code today, so it still signs
  for: [justification]
- id: live
  call: "0xd67fc2e33d73838a381b0c7fd16fe60189564d74"
  fn: paused()(bool)
  is: false
  says: the escrow is not paused, so the signed path is open
  for: [what]
- id: rotate
  source: "0xd67fc2e33d73838a381b0c7fd16fe60189564d74"
  file: src/SwapEscrow.sol
  line: 138
  has: "function setQuoteSigner(address quoteSigner_) external onlyOwner"
  says: the owner replaces the quote signer at once
  for: [action, justification]
- id: refund
  source: "0xd67fc2e33d73838a381b0c7fd16fe60189564d74"
  file: src/SwapEscrow.sol
  lines: [107, 117]
  has: "function refund(bytes32 orderId) external nonReentrant"
  says: an opened order refunds to its user without any signature, once refundAt passes
  for: [what, notes]
- id: upgradeable
  source: "0xd67fc2e33d73838a381b0c7fd16fe60189564d74"
  file: src/SwapEscrow.sol
  line: 18
  has: "contract SwapEscrow is ISwapEscrow, OwnedByContract, ReentrancyGuard"
  says: a standalone contract with no proxy or upgrade function in its verified source
  for: [upgradeable]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L3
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

This escrow holds deposits for swap orders. Opening an order needs a quote signature from the stored `quoteSigner`.
If that signer's account takes real code, EIP-8151 stops the recovery and no new order opens until the owner sets
another signer; opened orders still settle and refund.

## Evidence

- The [verified source](https://etherscan.io/address/0xd67fc2e33d73838a381b0c7fd16fe60189564d74#code) recovers each
  order's quote signature with ECDSA and requires the stored `quoteSigner`.
- [`setQuoteSigner`](https://etherscan.io/address/0xd67fc2e33d73838a381b0c7fd16fe60189564d74#code) lets the owner
  replace the signer at once; `refund` pays an opened order back without any signature.

## Reviewer notes

### Mechanism

`open` and `openFor` (the latter only for the `swapper`) hash the deposit under EIP-712 and recover the quote
signature with `ECDSA.tryRecoverCalldata`; the recovered address must equal the stored `quoteSigner`. Guards on the
path: not paused (false at the block), the order's `openDeadline` not passed, the asset listed, the amount between
`minAmount` and uint128. Once open, an order pays out through `settle` (only `oracle`) or `refund` (the owner, or an
enabled refunder after `refundAt`) — neither checks a signature, so a migrated quote signer stops new orders and
touches no held deposit. Under EIP-8151 an account with real code is not recovered; an EIP-7702 delegation still
recovers.

### Checks

- eth_getCode at block 26,590,000: 9,384 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,590,000: 0xc3150d425b0e7eee88774703d27997aeee4cee60
- Sourcify/Blockscout for 0xd67fc2e33d73838a381b0c7fd16fe60189564d74: verified, name SwapEscrow
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- quoteSigner() at block 26,590,000: 0x55d2a108e35cb97f051639d7f92b884c609d3d47, a plain key (no code), so the signed
  path is live
- paused() at block 26,590,000: false

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 401 to 500).
