---
id: joinsplitfluid-dead4a77-proof-verifier
format: 2
title: AZTEC JoinSplitFluid accepts BN254 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xdead4a7794cb48a74115ecfa5e62449c6ed75446"
  name: "JoinSplitFluid"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdead4a7794cb48a74115ecfa5e62449c6ed75446#code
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
- id: static
  source: "0xdead4a7794cb48a74115ecfa5e62449c6ed75446"
  file: JoinSplitFluid.sol
  line: 14
  has: "* The intended use case is to call this externally via `staticcall`."
  says: the validator is meant to be called on its own, by staticcall
  for: [what, notes]
- id: pairing
  source: "0xdead4a7794cb48a74115ecfa5e62449c6ed75446"
  file: JoinSplitFluid.sol
  line: 827
  has: "let success := staticcall(gas, 8, 0x20, 0x180, 0x20, 0x20)"
  says: it checks proofs with the BN254 pairing precompile
  for: [what, evidence-1]
- id: no-proxy
  storage: "0xdead4a7794cb48a74115ecfa5e62449c6ed75446"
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

This AZTEC protocol JoinSplitFluid validator checks note proofs with a BN254 pairing against AZTEC's trusted setup, and is
called on its own by the AZTEC Cryptography Engine. With the setup's trapdoor a quantum computer proves false
note transfers for the assets that rely on it.

## Evidence

- In the [verified source](https://etherscan.io/address/0xdead4a7794cb48a74115ecfa5e62449c6ed75446#code), the validator is called by staticcall and checks proofs with the pairing precompile.

## Reviewer notes

### Mechanism

JoinSplitFluid has no storage and makes no calls but to precompiles; the ACE routes proofs of its type to it. No owner,
no proxy. No call since block 15,000,000.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces, grouped by call type.

### Questions

- Which ACE routes proofs to this validator today, and which zero-knowledge assets hold value through it?

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
