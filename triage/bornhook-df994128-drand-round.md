---
id: bornhook-df994128-drand-round
format: 2
title: 'BornHook pays each hour''s pot on a drand round a key holder knows early'
status: candidate
severity: CRITICAL
justification: 'Whoever recovers drand''s group key knows each winning house in advance; the hook has no setter or upgrade.'
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xdf994128a26dd123a07f86ef2ebb7462322498cc"
  name: "BornHook"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdf994128a26dd123a07f86ef2ebb7462322498cc#code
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
impact: funds-loss
action: 'No upgrade or admin path exists; stakers can only leave their houses. A new hook needs a post-quantum beacon.'
evidence_level: source
checks:
- id: verify
  source: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  file: src/BornHook.sol
  line: 532
  has: 'rand = Drand.verify(round, sig);'
  says: measure takes the hour's randomness from the drand signature the caller supplies
  for:
  - what
  - evidence-1
- id: outcome
  source: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  file: src/BornHook.sol
  line: 537
  has: 'landed = uint8(Register.sample(at, uint256(keccak256(abi.encode(rand, OUTCOME)))));'
  says: the randomness draws the house the shot lands on
  for:
  - what
  - evidence-1
- id: prize
  source: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  file: src/BornHook.sol
  line: 556
  has: 'acc[landed] += per;'
  says: the landed house's stakers are credited the prize
  for:
  - what
  - justification
- id: pairing
  source: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  file: src/libs/Drand.sol
  line: 113
  has: 'let paired := staticcall(400000, 0x0f, q, 0x300, add(q, 0x680), 0x20)'
  says: the signature is checked with one BLS12-381 pairing call against a fixed key
  for:
  - what
  - evidence-2
- id: no-setter
  source: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  file: src/BornHook.sol
  line: 110
  has: 'No setter, no pause, no upgrade, no withdraw.'
  says: the source states the hook has no setter, pause or upgrade
  for:
  - justification
  - action
- id: live
  call: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  fn: live()(bool)
  is: true
  says: the hook is live
  for:
  - evidence-3
  - notes
- id: last-drand
  call: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  fn: lastDrandShot()(uint256)
  is: 498815
  says: the last shot measured was measured with drand
  for:
  - evidence-3
  - notes
- id: pot
  call: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  fn: pot()(uint256)
  is: 1150868274878221
  says: the pot holds 0.00115 ETH at the block
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Uniswap v4 hook takes 0.7% of each trade into a pot and, every hour, pays it to the stakers of one of 32 houses, drawn from a drand quicknet signature checked with BLS12-381. A quantum attacker who recovers drand's group key signs every round early and stakes on the house it will draw.

## Evidence

- [measure](https://etherscan.io/address/0xdf994128a26dd123a07f86ef2ebb7462322498cc#code) verifies the caller's drand signature, draws the landed house from it, and credits that house the prize.
- The check is one EIP-2537 pairing call against drand quicknet's key, fixed in the hook's [Drand library](https://etherscan.io/address/0xdf994128a26dd123a07f86ef2ebb7462322498cc#code).
- The [hook](https://etherscan.io/address/0xdf994128a26dd123a07f86ef2ebb7462322498cc#readContract) is live and its last shot was measured with drand; its source says it has no setter, pause or upgrade.

## Reviewer notes

### Mechanism

measure (BornHook.sol 512-560) takes the hour's drand signature, verifies it (Drand.verify, 532; the pairing call at Drand.sol 113), and derives both the measuring moment and, through Register.sample, the landed house (537). The prize goes to that house's stakers (acc, 556) and the rest rolls over. Stakes count from the next hour, so the defence against picking a house after the fact is that the round is unknown at the close; a holder of drand's group secret key computes every future round's signature (BLS signatures are unique, so it learns the outcome rather than choosing it) and can stake in the house that round will draw, every hour. Anyone may call measure. The hook has no setter, pause, upgrade or withdraw (110); its owner only collects 0.3% of volume. Rated CRITICAL by the quantum-exposure table, as the drand-settled Forecast is: the pot can be taken by whoever holds the beacon's key, and nothing can change the check.

### Checks

- eth_getCode at block 26,588,000: 20,859 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xdf994128a26dd123a07f86ef2ebb7462322498cc: verified, name BornHook
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- live() true, lastDrandShot() 498,815 equal to lastShot(), pot() 0.00115 ETH; the pot is held as PoolManager claims, not in the hook's balance.
- Found from the curve census (bls_map_fp, bls_pairing) and Sourcify: BornHook embeds its own quicknet check (libs/Drand.sol).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #365; proposed CRITICAL.

### Questions

- The key constants in libs/Drand.sol were not compared with drand quicknet's published key here.
- Which team runs it? The source names none.
