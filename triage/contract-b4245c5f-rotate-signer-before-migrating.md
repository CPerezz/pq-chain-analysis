---
id: contract-b4245c5f-rotate-signer-before-migrating
format: 2
title: Multi-owner wallet's executes stop when enough owners move to code
status: candidate
severity: INFORMATIONAL
justification: Executes need two owner signatures; the other owners can swap a migrated owner out.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e#code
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
action: Have the owners swap out any owner whose account will take real code, before that migration.
evidence_level: bytecode
checks:
- id: owners
  call: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  fn: getOwners()(address[])
  is:
  - "0xe70c0a1f37ce6ed4421a6f2b87ee47d5f11f11c0"
  - "0x293a101c65a367263141e0f354f1c6fcd190cef3"
  - "0xe04ee68a5f902eeaec32c93d001e26d8ca6a3d23"
  says: three owners are configured, each a plain key at the block
  for: [what, evidence-1]
- id: threshold
  call: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  fn: standardThreshold()(uint256)
  is: 2
  says: executes need two owner signatures
  for: [what, justification]
- id: ownercount
  call: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  fn: ownerCount()(uint256)
  is: 3
  says: the owner set has three of five possible owners
  for: [notes]
- id: ecrecover
  bytecode: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  has: 60015afa
  says: the code calls the ecrecover precompile to check owner signatures
  for: [what, evidence-1]
- id: erc1271
  bytecode: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  has: 1626ba7e
  says: the wallet also answers ERC-1271 for its own assets
  for: [notes]
- id: swap
  selector: "0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e"
  fn: SWAP_OWNER_TYPEHASH()
  says: the code has a signed owner-swap, so the remaining owners can replace a migrated one
  for: [action, justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L21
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

This multi-owner wallet executes when two of its three owners sign (thresholds both 2), and answers ERC-1271 for
what it holds. A migrated owner's key stops counting; the other two can swap that owner out, but two migrations
without a swap leave no execute able to gather the threshold again.

## Evidence

- `getOwners()` returns three plain-key owners and [`standardThreshold()`](https://etherscan.io/address/0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e#code)
  reads 2 at the block; the code checks owner signatures with ecrecover.
- The code carries a signed owner-swap (SWAP_OWNER_TYPEHASH), so the remaining owners can replace a migrated one. ([the account](https://etherscan.io/address/0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e))

## Reviewer notes

### Mechanism

The dispatch decodes to `execute(address,uint256,bytes,uint256,bytes[])` (target, value, data, nonce, signatures),
`isValidSignature`, `isOwner`, `getOwners`, `ownerCount`, `standardThreshold`/`highThreshold` (both 2 at the block),
`MAX_OWNERS`/`MIN_OWNERS` (5/3), `SWAP_OWNER_TYPEHASH`, `ADD_OWNER_TYPEHASH`, `EXECUTE_TYPEHASH`, `nonce()`,
`genesisAnchor()` and the ERC-165/721/1155 receiver hooks. `execute` recovers each signature with ecrecover and counts
the owners it matches until the threshold is met; a migrated owner's key is not recovered, so it contributes nothing.
With 3 owners and threshold 2, one migrated owner is swapped out by the other two (a signed owner change); two
migrations leave one key against threshold 2 and the wallet stops. Under EIP-8151 an EIP-7702 delegation still
recovers. The wallet holds nothing at the block.

### Checks

- eth_getCode at block 26,590,000: 5,571 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xb4245c5f812eba6b41435af5846dc5f5f7e2ea2e: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- getOwners() at block 26,590,000: 0xe70c0a1f…, 0x293a101c…, 0xe04ee68a…, each a plain key (no code); ownerCount() 3;
  standardThreshold() 2; highThreshold() 2; nonce() 0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #536, rows 401 to 500).

### Questions

- When does `highThreshold` apply instead of the standard one (which calls need it)? The bytecode was not resolved
  that far.
- What the wallet is for (the genesisAnchor value and its app) was not established.
