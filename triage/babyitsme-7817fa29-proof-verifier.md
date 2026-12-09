---
id: babyitsme-7817fa29-proof-verifier
format: 2
title: BabyItsMe puzzle accepts BN254 proofs a quantum computer could forge
status: candidate
severity: LOW
justification: A forged proof only marks its sender as a solver; the contract holds and pays nothing.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7817fa297edd88a21f9f99c0422f26c02af3f1a5"
  name: "BabyItsMe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7817fa297edd88a21f9f99c0422f26c02af3f1a5#code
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
- id: verify-proof
  source: "0x7817fa297edd88a21f9f99c0422f26c02af3f1a5"
  file: BabyItsMe.sol
  line: 26
  has: "bool user_solved = 0 == verify([PK_X, PK_Y, start, uint256(uint160(msg.sender))], _proof);"
  says: verifyProof runs a Groth16 check over BN254 with the fixed public key as input
  for: [what, evidence-1]
- id: solved
  source: "0x7817fa297edd88a21f9f99c0422f26c02af3f1a5"
  file: BabyItsMe.sol
  line: 28
  has: "solved[msg.sender] = start;"
  says: a passing proof records the caller as a solver
  for: [what, evidence-1]
- id: read
  source: "0x7817fa297edd88a21f9f99c0422f26c02af3f1a5"
  file: BabyItsMe.sol
  line: 16
  has: "return solved[address(uint160(_solution))] == _start;"
  says: verify only reads that record; nothing is paid
  for: [what, justification]
- id: pairing
  source: "0x7817fa297edd88a21f9f99c0422f26c02af3f1a5"
  file: Verifier.sol
  line: 104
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

BabyItsMe is a puzzle: a caller proves with a Groth16 proof over BN254 that it knows a signature for a fixed key,
and the contract records it as a solver. A quantum computer can forge such a proof, so anyone could be recorded as a
solver; nothing is paid.

## Evidence

- In the [verified source](https://etherscan.io/address/0x7817fa297edd88a21f9f99c0422f26c02af3f1a5#code), verifyProof checks a Groth16 proof and, if it passes, records `solved[msg.sender]`; verify only reads that record.

## Reviewer notes

### Mechanism

verifyProof (BabyItsMe.sol 25-35) runs the Groth16 verifier (Verifier.sol, pairing precompile 0x08) on the fixed
BabyJubjub key, a per-sender message and the sender, and stores the sender's start value. verify (16-18) answers
whether an address solved it. No owner, no proxy, no transfer in the source; it holds nothing. 43 transactions called
it from block 17,331,018 to 17,365,342, none in the 90 days to block 26,588,000. Rated LOW: the check guards an
auxiliary feature through which nothing can be taken.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces.

### Questions

- Does any contract (a puzzle platform) give anything for a recorded solve?

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
