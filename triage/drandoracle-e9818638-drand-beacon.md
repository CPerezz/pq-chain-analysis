---
id: drandoracle-e9818638-drand-beacon
format: 2
title: DrandOracle checks drand evmnet rounds with a key a quantum computer recovers
status: candidate
severity: MEDIUM
justification: A recovered drand key gives foresight of rounds; the verifier cannot change, so its users must move.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  name: "DrandOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144#code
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
  txs_90d: 5
  last:
impact: funds-loss
action: Contracts that read rounds from it move to a post-quantum randomness source; this code cannot change.
evidence_level: source
checks:
- id: verify
  source: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  file: DrandOracle.sol
  line: 65
  has: "function verifyRound(uint64 round, bytes calldata signature) public view returns (bytes32 randomness) {"
  says: verifyRound checks a round's BLS signature over BN254 and returns its randomness
  for: [what, evidence-1]
- id: hash
  source: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  file: DrandOracle.sol
  line: 70
  has: "BLS.hashToPoint(DST, abi.encodePacked(keccak256(abi.encodePacked(round))));"
  says: the round is hashed to G1
  for: [what]
- id: key
  source: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
  file: DrandOracle.sol
  line: 38
  has: "function publicKey() public pure returns (BLS.PointG2 memory) {"
  says: the drand public key is fixed in code
  for: [justification, action]
- id: no-proxy
  storage: "0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144"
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

DrandOracle checks drand's BN254 (evmnet) rounds on chain with a BLS pairing against drand's public key, fixed in
code. A quantum computer recovers drand's secret key and computes every round in advance; BLS signatures are
unique, so it learns rounds early but cannot choose them.

## Evidence

- In the [verified source](https://etherscan.io/address/0xe9818638f92af6b0ed71cdc57aa5ef526c0ba144#code), verifyRound hashes the round to G1 and checks its signature against a public key fixed in code.

## Reviewer notes

### Mechanism

verifyRound (DrandOracle.sol 65+) unmarshals the G1 signature, hashes keccak(round) to G1 and runs the BN254 pairing
against the constant key; no owner, no proxy. 0x25a1...0e6f called it 5 times in the 90 days to the block. Rated
MEDIUM as an immutable verifier.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces, grouped by call type.

### Questions

- What does 0x25a1...0e6f decide with these rounds?

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
