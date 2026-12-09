---
id: drandquicknet-9ab9cbee-drand-beacon
format: 2
title: DrandQuicknet checks drand rounds with a BLS key a quantum computer can recover
status: candidate
severity: MEDIUM
justification: A recovered drand key gives foresight of rounds; the verifier cannot change, so its users must move.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3"
  name: "DrandQuicknet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3#code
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
  txs_90d: 2033
  last:
impact: funds-loss
action: Contracts that read rounds from it move to a post-quantum randomness source; this code cannot change.
evidence_level: source
checks:
- id: verify
  source: "0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3"
  file: DrandQuicknet.sol
  line: 39
  has: "(bool pairingOk, bool callOk) = BLS2.verifySingle("
  says: a round passes only if its BLS12-381 signature verifies against the fixed drand key
  for: [what, evidence-1]
- id: key
  source: "0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3"
  file: DrandQuicknet.sol
  line: 49
  has: "function _publicKey() private pure returns (BLS2.PointG2 memory) {"
  says: the drand public key is fixed in code
  for: [justification, action]
- id: no-proxy
  storage: "0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [justification, action]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

DrandQuicknet checks drand quicknet rounds with a BLS12-381 pairing against drand's key, fixed in code. A quantum computer recovers drand's secret key and computes every round in
advance; BLS signatures are unique, so it learns rounds early but cannot choose them.

## Evidence

- In the [verified source](https://etherscan.io/address/0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3#code), verify runs BLS2.verifySingle against a public key fixed in code.

## Reviewer notes

### Mechanism

verify (DrandQuicknet.sol 34-47) hashes sha256(round) to G1 and runs the pairing (EIP-2537) against the constant key;
no owner, no proxy. A sale contract (TASSale 0x8405...9515) called it 2,033 times in the 90 days to the block
(static calls); #365 recorded that sale as sold out. Rated MEDIUM as an immutable verifier.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces, grouped by call type.

### Questions

- What does TASSale still decide with these rounds, given the 2,033 calls in the window?

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
