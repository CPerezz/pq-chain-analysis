---
id: beaconlightclient-85239a5d-proof-verifier
format: 2
title: Beacon light client stores state roots on BN254 proofs a quantum computer forges
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x85239a5db8d2b01a67e2e2e195a78cc36f8ac86b"
  name: "BeaconLightClient"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x85239a5db8d2b01a67e2e2e195a78cc36f8ac86b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbd9f6e267906ab82f19646542e0080e569d34a1d"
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
- id: gate
  source: "0x85239a5db8d2b01a67e2e2e195a78cc36f8ac86b"
  file: BeaconLightClient.sol
  line: 65
  has: "if (msg.sender != adapterAddress && msg.sender != owner()) {"
  says: only the adapter or the owner may submit an update
  for: [what, evidence-1, notes]
- id: verify
  source: "0x85239a5db8d2b01a67e2e2e195a78cc36f8ac86b"
  file: BeaconLightClient.sol
  line: 70
  has: "!verifyUpdate("
  says: an update needs a Groth16 proof to verify
  for: [what, evidence-1]
- id: store
  source: "0x85239a5db8d2b01a67e2e2e195a78cc36f8ac86b"
  file: BeaconLightClient.sol
  line: 90
  has: "executionStateRoots[currentIndex] = update.finalizedExecutionStateRoot;"
  says: a verified update stores a new execution state root
  for: [what, evidence-1]
- id: pairing
  source: "0x85239a5db8d2b01a67e2e2e195a78cc36f8ac86b"
  file: Verifier.sol
  line: 153
  has: "let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what]
- id: owner
  call: "0x85239a5db8d2b01a67e2e2e195a78cc36f8ac86b"
  fn: "owner()(address)"
  is: "0xbd9f6e267906ab82f19646542e0080e569d34a1d"
  says: the owner, which also deployed it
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

This light client stores Ethereum beacon headers and execution state roots for a bridge once a Groth16 proof over
BN254 verifies. With the setup's trapdoor a quantum computer proves a false state root; only the owner or its adapter
may submit updates, so a forger also needs one of them.

## Evidence

- In the [verified source](https://etherscan.io/address/0x85239a5db8d2b01a67e2e2e195a78cc36f8ac86b#code), lightClientUpdate (adapter or owner only) verifies a Groth16 proof and stores the finalized execution state root.

## Reviewer notes

### Mechanism

lightClientUpdate checks the caller (adapter or owner), runs verifyUpdate (LightClientUpdateVerifier, a Groth16
verifier ending in pairing precompile 0x08) and stores the attested header, slot, finalized header and execution state
root. The owner can change the adapter. Three copies by the same deployer exist; this is one of them. No call in the
90 days to the block.

### Checks

- Block 26,588,000: owner; the source lines above. adapterAddress is not public.
- Activity from XATU traces.

### Questions

- Which bridge reads these state roots, and what does it release on them? Is this copy still the one it reads?

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
