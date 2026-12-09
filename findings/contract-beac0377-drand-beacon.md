---
id: contract-beac0377-drand-beacon
format: 2
title: DrandRegistry checks drand rounds with a key a quantum computer can recover
status: confirmed
severity: MEDIUM
justification: A recovered drand key gives foresight of rounds; the code has no owner or upgrade, so users must move.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xbeac0377d6fe8b753767616749aee539e80f6be6"
  name: "DrandRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbeac0377d6fe8b753767616749aee539e80f6be6#code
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
evidence_level: source
checks:
- id: post
  source: "0xbeac0377d6fe8b753767616749aee539e80f6be6"
  file: DrandRegistry.sol
  line: 61
  has: "(bool callSuccess, bool pairingSuccess) = BLS12381.verify("
  says: postBeacon caches a round's randomness only after its BLS12-381 signature verifies against the pinned key
  for: [what, evidence-1, name]
- id: immutable
  source: "0xbeac0377d6fe8b753767616749aee539e80f6be6"
  file: DrandRegistry.sol
  line: 14
  has: "Permissionless, immutable contract"
  says: the verified source names the contract DrandRegistry and declares it immutable
  for: [name, notes]
- id: open-to-anyone
  source: "0xbeac0377d6fe8b753767616749aee539e80f6be6"
  file: DrandRegistry.sol
  line: 58
  has: "function postBeacon(uint64 _round, bytes calldata _signature) external {"
  says: postBeacon takes no caller check, so any contract may use it as its round verifier
  for: [what, notes]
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
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: postBeacon (DrandRegistry.sol:61) verifies a BLS12-381 signature against the pinned quicknet key; no owner or proxy; pairing and map-to-G1 calls confirmed in bytecode"
  claims: "c55938bcbdc54d0b3fe2a8bd9f7ff66051db176b2e70f02112d71c81d6d32fc4"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: postBeacon has no caller check (DrandRegistry.sol 58) and the contract is immutable with no proxy, so the verifier is public and MEDIUM stands; the earlier stamp recorded the same claims."
  claims: "e413c9f4b28b30f8a480c47eeee1d98edbbd41dad32806ed18777d905a3e197d"
related: []
---

## What happens

DrandRegistry returns a drand round's randomness once its BLS12-381 signature verifies against drand's
public key. A quantum computer recovers drand's secret key and computes every round in advance; BLS signatures are
unique, so it learns rounds early but cannot choose them.

## Evidence

- Its [bytecode](https://etherscan.io/address/0xbeac0377d6fe8b753767616749aee539e80f6be6#code) calls the BLS12-381 pairing and map-to-G1 precompiles and carries the BLS signature domain tag.
- Its [address](https://etherscan.io/address/0xbeac0377d6fe8b753767616749aee539e80f6be6) is no proxy, and its [verified source](https://etherscan.io/address/0xbeac0377d6fe8b753767616749aee539e80f6be6#code) has no owner or setter.

## Reviewer notes

### Mechanism

From the verified source (DrandRegistry.sol): postBeacon (58-72), open to anyone, checks a round's signature
(hash to G1, pairing 0x0f) against the pinned quicknet key and caches sha256(signature); randomnessOf returns it. No owner, no proxy slot. No call in the 90 days
to the block and no consumer found whose code embeds it. Rated MEDIUM as an immutable verifier.

### Checks

- Block 26,588,000: the bytecode markers, source lines and calls above. The contract was verified after this entry was scaffolded; the name and code fields now follow the verified source.
- Activity from XATU traces of the 90 days to the block.

### History

- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: question closed: postBeacon has no caller check (DrandRegistry.sol 58), so the verifier is public to any consumer, known or not, and the rating rests on that and on its immutability rather than on one identified reader; the study's code search found no consumer.
- 2026-12-09: confirmed MEDIUM with its earlier stamp kept only as history; re-read at the block and stamped again.
