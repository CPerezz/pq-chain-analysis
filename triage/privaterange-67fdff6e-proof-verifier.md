---
id: privaterange-67fdff6e-proof-verifier
format: 2
title: AZTEC PrivateRange validator accepts BN254 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x67fdff6e044de5684256992e0f2cb4c9f441ef0e"
  name: "PrivateRange"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x67fdff6e044de5684256992e0f2cb4c9f441ef0e#code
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
- id: static
  source: "0x67fdff6e044de5684256992e0f2cb4c9f441ef0e"
  file: PrivateRange.sol
  line: 285
  has: "* The intended use case is to call this externally via `staticcall`."
  says: the validator is meant to be called on its own, by staticcall
  for: [what, notes]
- id: pairing
  source: "0x67fdff6e044de5684256992e0f2cb4c9f441ef0e"
  file: PrivateRange.sol
  line: 546
  has: "let success := staticcall(gas, 8, 0x20, 0x180, 0x20, 0x20)"
  says: it checks proofs with the BN254 pairing precompile
  for: [what, evidence-1]
- id: no-proxy
  storage: "0x67fdff6e044de5684256992e0f2cb4c9f441ef0e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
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

This AZTEC protocol PrivateRange validator checks private range proofs on notes with a BN254 pairing against AZTEC's trusted setup, and
is called on its own by the AZTEC Cryptography Engine. With the setup's trapdoor a quantum computer proves false
statements about notes for assets relying on it.

## Evidence

- In the [verified source](https://etherscan.io/address/0x67fdff6e044de5684256992e0f2cb4c9f441ef0e#code), the validator is called by staticcall and checks proofs with the pairing precompile.

## Reviewer notes

### Mechanism

PrivateRange has no storage and makes no calls but to precompiles; the ACE routes proofs of its type to it. No owner,
no proxy. Its deployer 0xe9cd...91a2 also deployed the sibling range validator six blocks apart (XATU). No call
since block 15,000,000.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces since block 15,000,000, grouped by call type.

### Questions

- Which ACE routes proofs to this validator today, and which zero-knowledge assets hold value through it?

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
