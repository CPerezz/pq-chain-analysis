---
id: contract-82339f7b-drand-round
format: 2
title: Masque game lets a drand key holder foresee who reclaims a stake
status: confirmed
severity: LOW
justification: A recovered drand key reveals which records may reclaim their stake; each refund is the owner's own.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0x02627b834cdf1107480adbb6c01c8ec5cce31070c5a2cb2703671890a1e534b7.sol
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
  txs_90d: 0
  last:
impact: funds-loss
action: Warn players that the draw may become foreseeable, and move new cohorts to a post-quantum round source.
evidence_level: bytecode
checks:
- id: m-7e780e16
  bytecode: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  has: 7e780e162ab9d682429eb3920c339491cfa8c0c5
  says: the code calls masque's Beacon 0x7e78...c0c5
  for: [what, evidence-1]
- id: beacon-pairing
  source: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  file: Beacon.sol
  line: 201
  has: "called := staticcall(PAIRING_GAS, PAIRING, pin, 0x300, scratch, 0x20)"
  says: the Beacon checks a round with the BLS12-381 pairing precompile
  for: [what, evidence-1]
- id: no-proxy
  storage: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
- id: payout-amount
  bytecode: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  has: 0e35fa931a0000
  says: the withdrawal pays a fixed 0x0e35fa931a0000 = 0.004 ETH (plus a token)
  for: [what, evidence-1]
- id: finalizer
  bytecode: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  has: 636d94e87e
  says: the finalizer entry point (0x6d94e87e) exists
  for: [what, evidence-1]
- id: withdraw-entry
  bytecode: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  has: 635525f5d4
  says: the withdrawal entry point (0x5525f5d4, withdraw(uint256[4])) exists
  for: [what, evidence-1]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x82339f7bcf6312407b33bcdb5989058447ac7b9a"]
  is: 0
  says: the contract holds no ETH at the block
  for: [notes]
- id: impl-slot
  storage: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [notes]
- id: admin-slot
  storage: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [notes]
- id: beacon-slot
  storage: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: eip1822-slot
  storage: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes]
- id: zos-impl
  storage: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: zos-admin
  storage: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes]
- id: no-upgrade
  selector: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for: [notes]
- id: no-upgrade-call
  selector: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: there is no upgrading proxy entry point
  for: [notes]
- id: seal-round
  bytecode: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  has: 603c810191828211611f8f57604051630e5a4ff3
  says: sealing a cohort asks the Beacon's roundAt for the cohort's day end plus 60 seconds
  for: [what, evidence-1, notes, action]
- id: refund-to-caller
  bytecode: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  has: 660e35fa931a0000335af1
  says: the withdrawal sends exactly 0.004 ETH to the caller
  for: [what, evidence-2, justification]
- id: owner-is-caller
  bytecode: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  has: "903382148015"
  says: the withdrawal compares the record's stored owner with the caller
  for: [evidence-2, justification]
- id: stake-sizes
  bytecode: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  has: 69d3c21bcecceda100000090565b5069021e19e0c9bab2400000
  says: the token amount of an entry and of its refund is fixed by kind (10,000 or 1,000,000 tokens of 18 decimals)
  for: [what, evidence-2]
- id: not-withdrawable
  bytecode: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  has: 6112bd576328c5214b
  says: a finalized record the seed's draw excludes reverts with NotWithdrawable (0x28c5214b)
  for: [what, evidence-2]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25d98-0a5b-761d-b9cb-5dd34922ee52, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: seal's roundAt(dayEnd+60), the 0.004 ETH send to the caller, the owner==caller test, fixed stake sizes and NotWithdrawable revert are all in the code at the block"
  claims: "85f9e10eac709fd55b2f8da9168d82efa846f0013725136fd7c8d7913ee17c21"
related: []
---

## What happens

This unverified game sells records in cohorts of up to sixteen for 0.004 ETH plus a token stake. A drand round,
checked by masque's Beacon, comes after a cohort's entries close and decides which records may reclaim their stake.
A recovered drand key foresees it; refunds go only to the record owner.

## Evidence

- Its [bytecode](https://etherscan.io/address/0x82339f7bcf6312407b33bcdb5989058447ac7b9a#code) reads the round at a cohort's day end plus 60 s from masque's [Beacon](https://etherscan.io/address/0x7e780e162ab9d682429eb3920c339491cfa8c0c5#code), which checks it with a BLS12-381 pairing.
- The same [bytecode](https://etherscan.io/address/0x82339f7bcf6312407b33bcdb5989058447ac7b9a#code) refunds only the caller who owns the record: a fixed 0.004 ETH and the fixed stake of its kind.

## Reviewer notes

### Mechanism

The entry (0xce46e936) takes exactly 0.004 ETH and transferFrom of the kind's stake (10,000 or 1,000,000 of token
0x1e41...6ae4) and appends the caller's record to the open cohort of its kind. A cohort closes at sixteen records or
when its UTC day ends; seal (0x86fe212d, anyone) then fixes dayEnd and asks Beacon.roundAt(dayEnd + 60 s), so the round
is published only after entries close. The finalizer (0x6d94e87e) verifies that round through the Beacon, stores
keccak of it as the cohort seed and marks it final. withdraw(uint256[4]) (0x5525f5d4) requires the record's owner to
be the caller; for a final cohort it runs a seed-keyed permutation of the record's position and reverts
NotWithdrawable for the positions its draw excludes; a cohort left unfinalized 30 days refunds
everyone. Each refund is 0.004 ETH and the record's own stake: no path pays one record's stake to another. A key
holder computes the round early and can time its entries to land where the draw lets it reclaim, shifting any
exclusion onto others: an edge, not a taking of pooled funds. No owner, no proxy slot, no upgrade function. Rated LOW.

### Checks

- Block 26,588,000: the Beacon address and its pairing line, the seal's roundAt(dayEnd + 60) bytes, the refund
  bytes (0.004 ETH to the caller, owner equals caller, the two stake sizes), the NotWithdrawable revert, the
  finalizer and withdrawal selectors, an ETH balance of 0, six empty proxy slots and no upgrade selectors.
- The public runtime code (hash 0x02627b83..., the code/ decompile) traced path by path for the entry, seal,
  finalizer and withdrawal.
- Activity from XATU traces of the 90 days to the block.

### History

- 2026-12-10: confirmed LOW at block 26,588,000 by casparschwa's agent: the round is fixed after a cohort's entries
  close and only decides which records may reclaim their own fixed stake; nothing pays a stake to someone else.
- 2026-12-10: re-read at block 26,588,000: the finalizer (0x6d94e87e) reads Beacon.roundAt(dayStart + 60 s) and
  randomness, and marks the epoch finalized; the withdrawal (0x5525f5d4) pays a fixed 0.004 ETH plus a token, not a pot.
  Six proxy slots and the upgrade selectors are empty/absent. The seed's role is still unread.
- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: re-read at block 26,588,000: the day-to-round mapping (Beacon.roundAt through 0x7e78...c0c5) and the 0.004 ETH payout to the caller are as filed; what the round selects is still unestablished, so it stays a candidate.
