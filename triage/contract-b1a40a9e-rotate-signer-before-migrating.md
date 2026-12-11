---
id: contract-b1a40a9e-rotate-signer-before-migrating
format: 2
title: Ticket game's stored signer stops verifying if its account takes code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner re-keys the signer without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x09d373c4b269dbf64eb6e31cc34df3fe31e87547"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new signer before replacing the signer account's code; the owner can do it at once.
evidence_level: bytecode
checks:
- id: signer-getter
  selector: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  fn: signer()
  says: the code has a stored signer beside the ECDSA invalid-signature errors
  for: [what]
- id: set-signer
  selector: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  fn: setSigner(address)
  says: the code has a function that replaces the signer
  for: [action]
- id: signer
  call: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  fn: signer()(address)
  is: "0x7974cda045fd708ebe4c5e5e1780c72cb568c151"
  says: the stored signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x7974cda045fd708ebe4c5e5e1780c72cb568c151"
  is: empty
  says: the signer's account is a plain key today, so it still signs
  for: [justification]
- id: level-up
  bytecode: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  has: 636c4f356a
  says: the code dispatches 0x6c4f356a(address,uint8,uint256,bytes), the only function that reaches the recovery
  for: [what, evidence-1]
- id: guard
  call: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  data: "0x6c19e7830000000000000000000000001111111111111111111111111111111111111111"
  from: "0x09d373c4b269dbf64eb6e31cc34df3fe31e87547"
  is: "0x"
  says: a read-only simulation of setSigner by the owner succeeds, while a random caller reverts with OwnableUnauthorizedAccount
  for: [action, justification]
- id: owner-code
  code: "0x09d373c4b269dbf64eb6e31cc34df3fe31e87547"
  is: delegation
  says: the owner is an EIP-7702-delegated account at the block, which still calls directly
  for: [justification, notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L440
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

An unverified ticket-and-levels game raises a player's level for a token on a signature from the signer it stores, a plain key at the block. If that account takes real code, level-ups stop until the owner re-keys. Whether any token is set up, which the path needs, is not read yet.

## Evidence

- The [code](https://etherscan.io/address/0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875#code) carries `signer()`, `setSigner(address)`, `draw(address)`, `claim()`, `fund(address)` and a signed level-up, 0x6c4f356a(address,uint8,uint256,bytes).
- `signer()` reads 0x7974cda0…c151, a plain key, and a simulated setSigner succeeds only from the owner, at block 26,590,000 ([the account](https://etherscan.io/address/0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875)).

## Reviewer notes

### Mechanism

Decoded from bytecode: 0x6c4f356a(token, level, deadline, signature) requires the deadline not passed, a configuration for the token (cfgOf, slot 4), a level up to 20 and above the caller's current one (slot 8), then recovers a personal-message signature over (chain id, this contract, caller, token, level, deadline) and requires it to equal the stored signer (slot 3, nonzero). It then stores the caller's new level and emits an event. It is the only external function that reaches the recovery, and the contract makes no ERC-1271 call. setSigner is owner-gated; the owner is an EIP-7702-delegated account whose direct calls keep working.

### Checks

- eth_getCode at block 26,590,000: 17,982 bytes; no EIP-7702 designator on the account itself; not a proxy; Sourcify and Blockscout hold no verified source
- totalHeld() reads 0 at the block; unit() reads 2,450,000,000,000,000; pendingOwner() reads zero
- Ruled out: a direct twin. No other function raises a player's level.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: second reading on #1553: the signed function decoded (0x6c4f356a, a level-up); hook() and router() dropped from the evidence; it stays a candidate until the token guard is read.

### Questions

- Does any token have a configuration (cfgOf) at the block? The level-up requires one. 0xcdfecd4c(address,address) writes it; its caller and events are not read.
