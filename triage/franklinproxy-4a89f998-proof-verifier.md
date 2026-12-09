---
id: franklinproxy-4a89f998-proof-verifier
format: 2
title: Franklin prototype rollup accepts BN254 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  name: "FranklinProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4a89f998dce2453e96b795d47603c4b5a16144b0#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 190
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
  source: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  file: FranklinProxy.sol
  line: 378
  has: "function verifyProof(Circuit circuitType, uint256[8] memory proof, bytes32 oldRoot, bytes32 newRoot, bytes32 finalHash)"
  says: blocks are accepted on a Groth16 proof per circuit
  for: [what, evidence-1]
- id: pairing
  source: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  file: FranklinProxy.sol
  line: 232
  has: "success := staticcall(sub(gas, 2000), 8, input, 768, out, 0x20)"
  says: the check calls the BN254 pairing precompile
  for: [what]
- id: exit
  source: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  file: FranklinProxy.sol
  line: 450
  has: "function exit() public payable {"
  says: exits go to the exitor module
  for: [what, evidence-1]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This early Matter Labs rollup (Franklin) accepts deposit, transfer and exit blocks on Groth16 proofs over BN254 and
pays exits from the ETH it holds. With the setup's trapdoor a quantum computer proves a false block and exits ETH
it does not own.

## Evidence

- In the [verified source](https://etherscan.io/address/0x4a89f998dce2453e96b795d47603c4b5a16144b0#code), verifyProof checks each block with a Groth16 verifier over BN254, and exit delegates to the exitor module.

## Reviewer notes

### Mechanism

FranklinProxy delegates deposit, transfer and exit to modules fixed in its constructor and verifies each block with
Verify (Groth16, pairing precompile 0x08) against verification keys in code. Two other copies are filed under #415
(franklinproxy-d3e44a63, franklinproxy-7390e3a0). No call since block 15,000,000.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces, grouped by call type.

### Questions

- Who may commit and verify blocks, and can users still exit what they hold here?

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
