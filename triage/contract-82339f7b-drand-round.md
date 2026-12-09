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

- What a day's quicknet round decides (which seal pays), and whether the day's round is fixed before entries close?

### History

- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: re-read at block 26,588,000: the day-to-round mapping (Beacon.roundAt through 0x7e78...c0c5) and the 0.004 ETH payout to the caller are as filed; what the round selects is still unestablished, so it stays a candidate.
