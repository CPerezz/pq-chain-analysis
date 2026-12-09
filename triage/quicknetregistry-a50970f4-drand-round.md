---
id: quicknetregistry-a50970f4-drand-round
format: 2
title: Drand registry stores rounds checked with a BLS key a quantum computer recovers
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xa50970f475f530fa9a93e0c55ebafef588b07ce3"
  name: "QuicknetRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa50970f475f530fa9a93e0c55ebafef588b07ce3#code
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
evidence_level: source
checks:
- id: verify
  source: "0xa50970f475f530fa9a93e0c55ebafef588b07ce3"
  file: QuicknetRegistry.sol
  line: 27
  has: "(bool callSuccess, bool pairingSuccess) = BLS2.verifySingle("
  says: a round is stored only if its BLS12-381 signature verifies against the fixed drand key
  for: [what, evidence-1]
- id: store
  source: "0xa50970f475f530fa9a93e0c55ebafef588b07ce3"
  file: QuicknetRegistry.sol
  line: 34
  has: "roundRandomness[roundNumber] = sha256(signature);"
  says: a proven round is stored as randomness anyone can read
  for: [what, evidence-1]
- id: key
  source: "0xa50970f475f530fa9a93e0c55ebafef588b07ce3"
  file: QuicknetRegistry.sol
  line: 11
  has: "function PUBLIC_KEY() public pure returns (BLS2.PointG2 memory) {"
  says: the drand public key is fixed in code
  for: [what]
- id: no-proxy
  storage: "0xa50970f475f530fa9a93e0c55ebafef588b07ce3"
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

This registry stores drand quicknet rounds once their BLS12-381 signature verifies against drand's public key, fixed
in code, for other contracts to read. A quantum computer recovers drand's key and learns every round in advance;
BLS signatures are unique, so it cannot choose them.

## Evidence

- In the [verified source](https://etherscan.io/address/0xa50970f475f530fa9a93e0c55ebafef588b07ce3#code), proveRound verifies the round's signature against a fixed key and stores its hash as the round's randomness.

## Reviewer notes

### Mechanism

proveRound (QuicknetRegistry.sol 26-37) hashes sha256(round) to G1, runs the pairing (EIP-2537) against the constant
key and stores sha256(signature). The source sits in a demos folder; no owner, no proxy, holds nothing. 2 calls since
block 15,000,000, at block 23,188,016.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces since block 15,000,000, grouped by call type.

### Questions

- Does any contract read its rounds? Severity waits on that.

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
