---
id: beacon-7e780e16-drand-beacon
format: 2
title: masque's drand beacon checks rounds with a key a quantum computer can recover
status: candidate
severity: MEDIUM
justification: A recovered drand key lets its holder know rounds early; the beacon cannot change, so consumers must move.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  name: "Beacon"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7e780e162ab9d682429eb3920c339491cfa8c0c5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: Consumers move to a post-quantum randomness source; this immutable beacon cannot change its key or check.
evidence_level: source
checks:
- id: pairing
  source: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  file: Beacon.sol
  line: 201
  has: "called := staticcall(PAIRING_GAS, PAIRING, pin, 0x300, scratch, 0x20)"
  says: a round's signature is checked with the BLS12-381 pairing precompile
  for: [what, evidence-1]
- id: randomness
  source: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  file: Beacon.sol
  line: 126
  has: "function randomness(uint64 round, bytes calldata signature) external view returns (bytes32) {"
  says: randomness returns sha256 of a signature that passes, so the round's output is the signature's hash
  for: [what, evidence-1]
- id: immutable-key
  source: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  file: Beacon.sol
  line: 86
  has: "uint256 public immutable PK_0;"
  says: the drand public key is an immutable, set once
  for: [justification, action, evidence-2, upgradeable]
- id: no-proxy
  storage: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not a proxy
  for: [justification, action, upgradeable]
- id: period
  call: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  fn: DRAND_PERIOD()(uint256)
  is: 3
  says: rounds every 3 seconds, drand quicknet's period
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

masque's Beacon checks drand quicknet rounds on chain with a BLS12-381 pairing against drand's public key, fixed in
code. A quantum computer recovers drand's secret key and computes every round in advance.
BLS signatures are unique, so it learns rounds early but cannot choose them.

## Evidence

- In the [verified source](https://etherscan.io/address/0x7e780e162ab9d682429eb3920c339491cfa8c0c5#code), a round's signature passes a BLS12-381 pairing check and its sha256 becomes the randomness.
- The [Beacon](https://etherscan.io/address/0x7e780e162ab9d682429eb3920c339491cfa8c0c5#code) has no owner, setter or upgrade: the key is an immutable.

## Reviewer notes

### Mechanism

_check (Beacon.sol 132-210) decompresses the 48-byte G1 signature, hashes the round to G1 (map_fp_to_g1, 0x10) and
runs the pairing (0x0f, line 201) against the immutable key PK_0..PK_7 (86-93); randomness (126-130) returns
sha256(signature). Holding the trapdoor of drand's key gives foresight of every round to consumers that pay on one.
No proxy, owner or storage; the fix is consumers moving to another source: MEDIUM, as an immutable verifier.
Its consumer 0x82339f7b is unverified and is a separate entry.

### Checks

- Block 26,588,000: implementation slot empty, DRAND_PERIOD 3.
- XATU: no call in the 90 days to the block. Value: holds nothing; what a known round moves sits with consumers.

### History

- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
