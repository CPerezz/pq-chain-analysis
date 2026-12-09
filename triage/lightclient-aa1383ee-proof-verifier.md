---
id: lightclient-aa1383ee-proof-verifier
format: 2
title: Succinct light client stores roots on BN254 proofs a quantum computer forges
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  name: "LightClient"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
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
- id: step
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 94
  has: "function step(LightClientStep memory update) external {"
  says: anyone may submit a step update
  for: [what, evidence-1]
- id: verify
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 163
  has: "require(verifyProofStep(proof.a, proof.b, proof.c, inputs));"
  says: a step needs a Groth16 proof to verify
  for: [what, evidence-1]
- id: rotate
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 183
  has: "require(verifyProofRotate(proof.a, proof.b, proof.c, inputs));"
  says: so does a sync-committee rotation
  for: [notes]
- id: store
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: LightClient.sol
  line: 218
  has: "executionStateRoots[slot] = executionStateRoot;"
  says: a verified step stores an execution state root
  for: [what, evidence-1]
- id: pairing
  source: "0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc"
  file: StepVerifier.sol
  line: 129
  has: "staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Succinct (Telepathy) light client stores Ethereum consensus execution state roots once a Groth16 proof over
BN254 verifies. With the setup's trapdoor a quantum computer proves a false root, and any bridge that reads this
client accepts messages proven against it.

## Evidence

- In the [verified source](https://etherscan.io/address/0xaa1383ee33c81ef2274419dd5e0ea5cce4baf6cc#code), step (open to anyone) verifies a Groth16 proof and stores the execution state root for the slot.

## Reviewer notes

### Mechanism

step and rotate (LightClient.sol 94-128) verify Groth16 proofs (StepVerifier and RotateVerifier, pairing precompile
0x08) over the sync committee's Poseidon commitment and store finalized header and execution state roots. Four
copies of this code family exist in the census rows; none was called in the 90 days to the block.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces, grouped by call type.

### Questions

- Which bridge (Telepathy's target AMB) still reads this copy, and what does it release? Severity waits on that.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
