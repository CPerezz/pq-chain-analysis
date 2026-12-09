---
id: diamondproxy-7d01e9a2-batch-proof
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
  address: "0x7d01e9a20ad49737b22962c53187e5ded5978887"
  name: "DiamondProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7d01e9a20ad49737b22962c53187e5ded5978887#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 796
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
  call: "0x7d01e9a20ad49737b22962c53187e5ded5978887"
  fn: "getVerifier()(address)"
  is: "0x3914ccd7ee306d4806c1cd46d124b26f58700264"
  says: the diamond checks batch proofs with this verifier
  for: [what, evidence-1]
- id: pairing
  bytecode: "0x3914ccd7ee306d4806c1cd46d124b26f58700264"
  has: "60085afa"
  says: the verifier calls the BN254 pairing precompile
  for: [what]
- id: governor
  call: "0x7d01e9a20ad49737b22962c53187e5ded5978887"
  fn: "getGovernor()(address)"
  is: "0x1a40147c8da078f903e75963b53e8464968db605"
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
proven against executed batches. It holds 0.55 ETH at the block. With the setup's trapdoor a quantum computer
proves a false batch.

## Evidence

- The [diamond](https://etherscan.io/address/0x7d01e9a20ad49737b22962c53187e5ded5978887) names its [verifier](https://etherscan.io/address/0x3914ccd7ee306d4806c1cd46d124b26f58700264), which runs the BN254 pairing; its governor can replace it.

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
