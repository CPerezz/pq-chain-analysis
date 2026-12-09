---
id: diamondproxy-32400046-batch-proof
format: 2
title: Early ZK Stack chain diamond settles on BN254 proofs a quantum computer forges
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x32400046d061e27823c2a8a77172740a1b000324"
  name: "DiamondProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x32400046d061e27823c2a8a77172740a1b000324#code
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
evidence_level: bytecode
checks:
- id: verifier
  call: "0x32400046d061e27823c2a8a77172740a1b000324"
  fn: "getVerifier()(address)"
  is: "0xcf0b94b491ac70c382469bed76e13988e07d977e"
  says: the diamond checks batch proofs with this verifier
  for: [what, evidence-1]
- id: pairing
  bytecode: "0xcf0b94b491ac70c382469bed76e13988e07d977e"
  has: "60085afa"
  says: the verifier calls the BN254 pairing precompile
  for: [what]
- id: governor
  call: "0x32400046d061e27823c2a8a77172740a1b000324"
  fn: "getGovernor()(address)"
  is: "0xc301f8b2a2c08958e6e7a286ab49a986c1f7ef6a"
  says: the governor, who can upgrade facets and the verifier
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

This early zkSync / ZK Stack diamond accepts L2 batches once a SNARK over BN254 verifies, and pays withdrawals
proven against executed batches. It holds 0 ETH at the block. With the setup's trapdoor a quantum computer
proves a false batch.

## Evidence

- The [diamond](https://etherscan.io/address/0x32400046d061e27823c2a8a77172740a1b000324) names its [verifier](https://etherscan.io/address/0xcf0b94b491ac70c382469bed76e13988e07d977e), which runs the BN254 pairing; its governor can replace it.

## Reviewer notes

### Mechanism

Diamond facets (Executor, Getters, Mailbox) commit, prove and execute batches; the Executor checks the proof with
the verifier from getVerifier, a BN254 PLONK or Groth16 verifier. The governor can upgrade facets and the verifier.
zkSync Era's own diamond 0x3240...0324 has cards for its verifiers; this is another deployment, with no call in the
90 days to the block.

### Checks

- Block 26,588,000: getVerifier, getGovernor, the pairing marker in the verifier's code; the scaffold's value.
- Activity from XATU traces.

### Questions

- Is this chain live, and does the governor still act?

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
