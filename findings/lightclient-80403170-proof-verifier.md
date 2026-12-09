---
id: lightclient-80403170-proof-verifier
format: 2
title: Succinct light client stores roots on BN254 proofs a quantum computer forges
status: confirmed
severity: LOW
justification: "Never initialized and not wired into the live Telepathy router; no consumer trusts this copy."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x80403170e25a60428782cca7bfb190c28b9b2f6e"
  name: "LightClient"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x80403170e25a60428782cca7bfb190c28b9b2f6e#code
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
action: "Initialize it and wire it into a router only once it checks a post-quantum proof."
evidence_level: source
checks:
- id: step
  source: "0x80403170e25a60428782cca7bfb190c28b9b2f6e"
  file: LightClient.sol
  line: 94
  has: "function step(LightClientStep memory update) external {"
  says: anyone may submit a step update
  for: [what, evidence-1]
- id: verify
  source: "0x80403170e25a60428782cca7bfb190c28b9b2f6e"
  file: LightClient.sol
  line: 159
  has: "require(verifyProofStep(proof.a, proof.b, proof.c, inputs));"
  says: a step needs a Groth16 proof to verify
  for: [what, evidence-1]
- id: rotate
  source: "0x80403170e25a60428782cca7bfb190c28b9b2f6e"
  file: LightClient.sol
  line: 179
  has: "require(verifyProofRotate(proof.a, proof.b, proof.c, inputs));"
  says: so does a sync-committee rotation
  for: [notes]
- id: store
  source: "0x80403170e25a60428782cca7bfb190c28b9b2f6e"
  file: LightClient.sol
  line: 209
  has: "executionStateRoots[slot] = root;"
  says: a verified step stores an execution state root
  for: [what, evidence-1]
- id: pairing
  source: "0x80403170e25a60428782cca7bfb190c28b9b2f6e"
  file: StepVerifier.sol
  line: 129
  has: "staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what]
- id: never-stepped
  call: "0x80403170e25a60428782cca7bfb190c28b9b2f6e"
  fn: "head()(uint256)"
  is: 0
  says: the head slot is still zero; no step has ever succeeded
  for: [what, justification, evidence-1]
- id: router-chains
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "sourceChainIdsLength()(uint256)"
  is: 3
  says: Telepathy's mainnet router has exactly three registered source chains
  for: [justification, evidence-2]
- id: router-chain1
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "lightClients(uint32)(address)"
  args: [1]
  is: "0xaa1383Ee33c81Ef2274419dd5e0Ea5cCe4baF6cC"
  says: the router's chain-1 entry is a different copy, not this one
  for: [justification, action]
- id: router-chain5
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "lightClients(uint32)(address)"
  args: [5]
  is: "0x34b5378DE786389a477b40dD710812c250185f83"
  says: the router's chain-5 entry is a different copy, not this one
  for: [justification, action]
- id: router-chain100
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "lightClients(uint32)(address)"
  args: [100]
  is: "0x3F5ab4ac5B4bf6c390cFa857DE5E524D48DA9c3B"
  says: the router's chain-100 entry is a different copy, not this one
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

This Succinct (Telepathy) light client would store Ethereum consensus execution state roots once a Groth16 proof
over BN254 verifies. With the setup's trapdoor a quantum computer could prove a false root, but no step has ever
succeeded here and no router is wired to read it.

## Evidence

- In the [verified source](https://etherscan.io/address/0x80403170e25a60428782cca7bfb190c28b9b2f6e#code), step (open to anyone) verifies a Groth16 proof and stores the execution state root for the slot.
- Its head slot is still 0 (no step ever succeeded), and Telepathy's [mainnet router](https://etherscan.io/address/0x41EA857C32c8Cb42EEFa00AF67862eCFf4eB795a#code) points its three registered chains elsewhere.

## Reviewer notes

### Mechanism

step and rotate (LightClient.sol 94-128) verify Groth16 proofs (StepVerifier and RotateVerifier, pairing precompile
0x08) over the sync committee's Poseidon commitment and store finalized header and execution state roots; step is
permissionless, but head() is still 0 here, so no step has ever succeeded (no genesis sync committee was set).
Telepathy's mainnet TelepathyRouter has exactly three registered source chains (1, 5, 100), each pointed at a
different LightClient address; none is this one. Three other copies of this code family exist in the census rows.

### Checks

- Block 26,588,000: the source lines above; head(), the router's sourceChainIdsLength and its three lightClients
  entries; the scaffold's header facts.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: rated for #666 by CPerezz:01a257f1; head() is still 0 (never stepped) and the mainnet router's three
  registered chains all point elsewhere: nothing reads this copy and nothing can be taken through it: LOW.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; impact classified as funds-loss (what a wired step would let
  executeMessage release), matching the pattern's general shape, though nothing currently reads this copy; action
  reworded to lead with initializing it rather than "leave retired" (activity never sets a rating or its wording).
