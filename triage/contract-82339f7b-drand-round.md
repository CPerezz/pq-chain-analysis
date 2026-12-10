---
id: contract-82339f7b-drand-round
format: 2
title: Unverified masque game draws seeds from drand rounds a quantum computer foresees
status: candidate
severity:
justification:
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
impact:
action:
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
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified masque game takes its daily seeds from drand rounds checked by masque's Beacon, and pays players in
ETH and a token. A quantum computer that recovers drand's key knows each round in advance; whether that lets it take
what the game pays is not established.

## Evidence

- Its [bytecode](https://etherscan.io/address/0x82339f7bcf6312407b33bcdb5989058447ac7b9a#code) calls masque's [Beacon](https://etherscan.io/address/0x7e780e162ab9d682429eb3920c339491cfa8c0c5#code), which checks rounds with a BLS12-381 pairing.

## Reviewer notes

### Mechanism

Read from the decompile: seal, epochs, seedOf and roundOf tie each day (86,400 s) to a quicknet round through
Beacon.roundAt; 0x5525f5d4 pays a fixed 0.004 ETH and a token (0x1e41...6ae4) to the caller. No owner, no proxy slot.
No call in the 90 days to the block; it holds no ETH at the block.

### Checks

- Block 26,588,000: the bytecode markers and calls above; the heimdall 0.9.2 decompile under code/.
- Activity from XATU traces of the 90 days to the block.

### Questions

The finalizer 0x6d94e87e reads the day's round from masque's Beacon at (dayStart + 60 s) - roundAt, then
randomness - and marks the epoch record finalized, while the withdrawal 0x5525f5d4 pays a fixed 0.004 ETH and a token
to whoever presents a matching 4-word proof for a finalized record. Whether that seed selects which records pay, rather
than only stamping the epoch, is not established from the decompile: the record state it checks is the finalized flag,
not a seed comparison.

### History

- 2026-12-10: re-read at block 26,588,000: the finalizer (0x6d94e87e) reads Beacon.roundAt(dayStart + 60 s) and
  randomness, and marks the epoch finalized; the withdrawal (0x5525f5d4) pays a fixed 0.004 ETH plus a token, not a pot.
  Six proxy slots and the upgrade selectors are empty/absent. The seed's role is still unread.
- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: re-read at block 26,588,000: the day-to-round mapping (Beacon.roundAt through 0x7e78...c0c5) and the 0.004 ETH payout to the caller are as filed; what the round selects is still unestablished, so it stays a candidate.
