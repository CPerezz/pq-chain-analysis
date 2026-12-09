---
id: pantherpoolv1-d56a3b10-shielded-pool
format: 2
title: Panther shielded pool accepts BN254 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  name: "PantherPoolV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75#code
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
  txs_90d: 248
  last:
impact:
action:
evidence_level: source
checks:
- id: onboard
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/trees/facets/forestTrees/BusTree.sol
  line: 205
  has: "verifyOrRevert(onboardingQueueCircuitId, inputs, proof);"
  says: onboarding a queue of notes into the bus tree needs a Groth16 proof
  for: [what, evidence-1]
- id: verify
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/verifier/Verifier.sol
  line: 20
  has: "require(verify(circuitId, input, proof), \"verification-failed\");"
  says: the proof check reverts unless it verifies
  for: [what]
- id: pairing
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/verifier/Verifier.sol
  line: 40
  has: "pairingProd4("
  says: and is a BN254 pairing product
  for: [what]
- id: facet
  call: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x59cd73f8"]
  is: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  says: Panther's pool routes onboardBusQueue to the ForestTree facet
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

Panther's shielded pool (a diamond) keeps users' notes in trees whose updates are accepted on Groth16 proofs over
BN254. With the setup's trapdoor a quantum computer proves false tree updates, which could put notes it does not own
into the trees users withdraw from.

## Evidence

- The [pool](https://eth.blockscout.com/address/0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75?tab=contract) routes onboardBusQueue to the [ForestTree facet](https://etherscan.io/address/0x22a50adf1974515a048430d9ae48b964e805d4ba#code), which checks a Groth16 proof with a BN254 pairing.

## Reviewer notes

### Mechanism

PantherPoolV1 is an EIP-2535 diamond (Blockscout lists nine facets). The ForestTree facet's onboardBusQueue verifies a
Groth16 proof (Verifier.verify, pairingProd4) before adding a queue of notes to the bus tree. The facets that check
users' spend proofs (0x3520...85db, 0x93c2...28e2) are unverified and not read. The diamond's owner can cut facets.
248 delegatecalls into the ForestTree facet in the 90 days to the block.

### Checks

- Block 26,588,000: the source lines and calls above; the scaffold's header facts.
- Activity from XATU traces, grouped by call type.

### Questions

- What does the pool hold, and which facet checks withdrawal proofs? Severity and impact wait on that.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
