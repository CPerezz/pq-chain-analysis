---
id: contract-beac0377-drand-beacon
format: 2
title: Unverified drand beacon checks rounds with a key a quantum computer can recover
status: candidate
severity: MEDIUM
justification: A recovered drand key gives foresight of rounds; the code has no owner or upgrade, so users must move.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xbeac0377d6fe8b753767616749aee539e80f6be6"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xb5c9238eb0e485ab7b0f71f2be600d86c73d67034c3abe4bd54a3a3b1a77e638.sol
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
action: Contracts that read rounds from it move to a post-quantum randomness source; this code cannot change.
evidence_level: bytecode
checks:
- id: m-600f5afa
  bytecode: "0xbeac0377d6fe8b753767616749aee539e80f6be6"
  has: 600f5afa
  says: the code calls the BLS12-381 pairing precompile 0x0f
  for: [what, evidence-1]
- id: m-60105afa
  bytecode: "0xbeac0377d6fe8b753767616749aee539e80f6be6"
  has: 60105afa
  says: and the map-to-G1 precompile 0x10, hashing a round to the curve
  for: [what, evidence-1]
- id: m-424c535f
  bytecode: "0xbeac0377d6fe8b753767616749aee539e80f6be6"
  has: 424c535f534947
  says: the code carries the BLS signature domain tag ("BLS_SIG")
  for: [what, evidence-1]
- id: m-5f584d44
  bytecode: "0xbeac0377d6fe8b753767616749aee539e80f6be6"
  has: 5f584d443a534841
  says: and its hash-to-curve suite ("_XMD:SHA")
  for: [what, evidence-1]
- id: no-proxy
  storage: "0xbeac0377d6fe8b753767616749aee539e80f6be6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [justification, action, evidence-2]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified beacon returns a drand round's randomness once its BLS12-381 signature verifies against drand's
public key. A quantum computer recovers drand's secret key and computes every round in advance; BLS signatures are
unique, so it learns rounds early but cannot choose them.

## Evidence

- Its [bytecode](https://etherscan.io/address/0xbeac0377d6fe8b753767616749aee539e80f6be6#code) calls the BLS12-381 pairing and map-to-G1 precompiles and carries the BLS signature domain tag.
- Its [address](https://etherscan.io/address/0xbeac0377d6fe8b753767616749aee539e80f6be6) is no proxy, and the decompile shows no owner or setter.

## Reviewer notes

### Mechanism

Read from the decompile: currentRound, roundAt, roundTimestamp and randomnessOf; randomnessOf checks a round's
signature (hash to G1 with 0x10, G1 addition 0x0b, pairing 0x0f). No owner, no proxy slot. No call in the 90 days
to the block and no consumer found whose code embeds it. Rated MEDIUM as an immutable verifier.

### Checks

- Block 26,588,000: the bytecode markers and calls above; the heimdall 0.9.2 decompile under code/.
- Activity from XATU traces of the 90 days to the block.

### Questions

- Does any contract read rounds from it, and what does a round decide there?

### History

- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
