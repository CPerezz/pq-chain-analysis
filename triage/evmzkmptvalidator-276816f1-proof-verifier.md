---
id: evmzkmptvalidator-276816f1-proof-verifier
format: 2
title: zkBridge receipt validator accepts BN254 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x276816f1931afac123bdaea54aff02be6fd73e14"
  name: "EvmZkMptValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x276816f1931afac123bdaea54aff02be6fd73e14#code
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
  source: "0x276816f1931afac123bdaea54aff02be6fd73e14"
  file: EvmZkMptValidator.sol
  line: 24
  has: "require(verifyProof(proofData.a, proofData.b, proofData.c, compressInput), \"invalid zkProof\");"
  says: verifyTx returns a receipt only if its Groth16 proof verifies
  for: [what, evidence-1]
- id: pairing
  source: "0x276816f1931afac123bdaea54aff02be6fd73e14"
  file: EvmZkMptVerifier.sol
  line: 132
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the check ends in the BN254 pairing precompile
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

This Polyhedra zkBridge validator returns a source-chain receipt to its caller when a Groth16 proof over BN254 of
its inclusion verifies. With the setup's trapdoor a quantum computer proves a receipt that never happened.

## Evidence

- In the [verified source](https://etherscan.io/address/0x276816f1931afac123bdaea54aff02be6fd73e14#code), verifyTx decodes a Groth16 proof and returns the receipt only if it verifies.

## Reviewer notes

### Mechanism

verifyTx (EvmZkMptValidator.sol 16-30) decodes the proof and inputs, verifies it (pairing precompile 0x08) and
returns the parsed receipt; it holds nothing and has no owner. No call since block 15,000,000.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces, grouped by call type.

### Questions

- Which zkBridge receiver calls this validator, and what does it release on a receipt?

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
