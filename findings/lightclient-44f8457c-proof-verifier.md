---
id: lightclient-44f8457c-proof-verifier
format: 2
title: Succinct light client stores roots on BN254 proofs a quantum computer forges
status: confirmed
severity: MEDIUM
justification: "The client has no owner or upgrade path; whoever reads it must move to another deployment instead."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x44f8457cf6be599e5726856b632016d102c8d9ec"
  name: "LightClient"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x44f8457cf6be599e5726856b632016d102c8d9ec#code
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
action: "Have any contract that reads it use a light client that checks a post-quantum proof; this one cannot change."
evidence_level: source
checks:
- id: step
  source: "0x44f8457cf6be599e5726856b632016d102c8d9ec"
  file: LightClient.sol
  line: 94
  has: "function step(LightClientStep memory update) external {"
  says: anyone may submit a step update
  for: [what, evidence-1]
- id: verify
  source: "0x44f8457cf6be599e5726856b632016d102c8d9ec"
  file: LightClient.sol
  line: 159
  has: "require(verifyProofStep(proof.a, proof.b, proof.c, inputs));"
  says: a step needs a Groth16 proof to verify
  for: [what, evidence-1]
- id: rotate
  source: "0x44f8457cf6be599e5726856b632016d102c8d9ec"
  file: LightClient.sol
  line: 179
  has: "require(verifyProofRotate(proof.a, proof.b, proof.c, inputs));"
  says: so does a sync-committee rotation
  for: [notes]
- id: store
  source: "0x44f8457cf6be599e5726856b632016d102c8d9ec"
  file: LightClient.sol
  line: 209
  has: "executionStateRoots[slot] = root;"
  says: a verified step stores an execution state root
  for: [what, evidence-1]
- id: pairing
  source: "0x44f8457cf6be599e5726856b632016d102c8d9ec"
  file: StepVerifier.sol
  line: 129
  has: "staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what]
- id: never-stepped
  call: "0x44f8457cf6be599e5726856b632016d102c8d9ec"
  fn: "head()(uint256)"
  is: 0
  says: the head slot is still zero; no step has ever succeeded
  for: [what, evidence-2]
- id: committee-set
  call: "0x44f8457cf6be599e5726856b632016d102c8d9ec"
  fn: "syncCommitteePoseidons(uint256)(bytes32)"
  args: [943]
  is: "0x36962be9f6fae80eddf5ea3b792dc22d7bda0835d9e582c27ce38e4cba319225"
  says: the constructor's sync committee commitment for period 943 is still stored
  for: [what, evidence-2]
- id: noupgrade
  storage: "0x44f8457cf6be599e5726856b632016d102c8d9ec"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: no EIP-1967 implementation is set; this light client has no owner of its own
  for: [justification, action, evidence-3]
- id: router-chains
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "sourceChainIdsLength()(uint256)"
  is: 3
  says: Telepathy's mainnet router has exactly three registered source chains
  for: [notes, evidence-2]
- id: router-chain1
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "lightClients(uint32)(address)"
  args: [1]
  is: "0xaa1383Ee33c81Ef2274419dd5e0Ea5cCe4baF6cC"
  says: the router's chain-1 entry is a different copy, not this one
  for: [notes]
- id: router-chain5
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "lightClients(uint32)(address)"
  args: [5]
  is: "0x34b5378DE786389a477b40dD710812c250185f83"
  says: the router's chain-5 entry is a different copy, not this one
  for: [notes]
- id: router-chain100
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "lightClients(uint32)(address)"
  args: [100]
  is: "0x3F5ab4ac5B4bf6c390cFa857DE5E524D48DA9c3B"
  says: the router's chain-100 entry is a different copy, not this one
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: step (LightClient 94) is open and stores roots (209) once a Groth16 proof passes 0x08 (159, StepVerifier 129); node: head 0, period-943 committee stored, no EIP-1967 slot, not in the router"
  claims: "a76c584894b40c5a107d378946a6c454d40c9e78613f5fa911d18bc2e750c6e8"
related: []
---

## What happens

This Succinct (Telepathy) light client stores Ethereum consensus roots once a Groth16 proof over BN254 verifies,
once its sync committee has stepped. A quantum computer could prove a false root; anyone, now or later, may read
this deployment, which has no owner to move it off BN254.

## Evidence

- In the [verified source](https://etherscan.io/address/0x44f8457cf6be599e5726856b632016d102c8d9ec#code), step (open to anyone) verifies a Groth16 proof and stores the execution state root for the slot.
- Its [constructor's](https://etherscan.io/address/0x44f8457cf6be599e5726856b632016d102c8d9ec#code) sync committee commitment is still stored at the block; no step has advanced its head past 0.
- Its own [code](https://etherscan.io/address/0x44f8457cf6be599e5726856b632016d102c8d9ec#code) is not an EIP-1967 proxy and names no admin: nothing can upgrade it off BN254.

## Reviewer notes

### Mechanism

step and rotate (LightClient.sol 94-128) verify Groth16 proofs (StepVerifier and RotateVerifier, pairing precompile
0x08) over the sync committee's Poseidon commitment and store finalized header and execution state roots; step is
permissionless. The constructor (line 86) called setSyncCommitteePoseidon with a period and a poseidon commitment;
syncCommitteePoseidons(943) still returns that nonzero value at the block, so the client was initialized, not
left blank. head() is nonetheless still 0: no step has ever advanced it, so no execution state root is stored
today. Telepathy's mainnet TelepathyRouter has exactly three registered source chains (1, 5, 100), each pointed at
a different LightClient address; none is this one, so the router itself does not currently read it -- but nothing
stops any other contract from reading it, now or after a future step succeeds, and it has no EIP-1967 slot and no
admin, so no upgrade can move it off BN254 for whoever eventually does. Three other copies of this code family
exist in the census rows.

### Checks

- Block 26,588,000: the source lines above; head(), syncCommitteePoseidons(943), the EIP-1967 slot, the router's
  sourceChainIdsLength and its three lightClients entries; the scaffold's header facts.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: rated for #666 by CPerezz:01a257f1; head() is still 0 (never stepped) and the mainnet router's three
  registered chains all point elsewhere: nothing reads this copy and nothing can be taken through it: LOW.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; impact classified as funds-loss (what a wired step would let
  executeMessage release), matching the pattern's general shape, though nothing currently reads this copy; action
  reworded to lead with initializing it rather than "leave retired" (activity never sets a rating or its wording).
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; the model check rejected "never initialized" as false:
  syncCommitteePoseidons(943) is nonzero, set by the constructor, and still stored at the block -- only head() = 0
  (never stepped) holds. Dropped every never-initialized claim. Re-rated LOW -> MEDIUM: the client has no EIP-1967
  slot and no admin, so "the router names other light clients" does not show nothing can be taken -- any contract
  may read it, now or later, and the fix is a new deployment whoever reads it must move to (AGENTS.md MEDIUM: "a
  new deployment that users move to"), same reasoning as zkmptvalidator-8d00d755.
