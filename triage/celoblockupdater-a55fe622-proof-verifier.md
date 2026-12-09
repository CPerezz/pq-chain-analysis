---
id: celoblockupdater-a55fe622-proof-verifier
format: 2
title: zkBridge Celo light client imports blocks on proofs a quantum computer forges
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xa55fe6221e730166c6e20b2cb6f9234c228bd388"
  name: "CeloBlockUpdater"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa55fe6221e730166c6e20b2cb6f9234c228bd388#code
  proxy_of: "0x3342a4ff1695be1cc09e6d6fb3848e0a6fe46d9c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe16d201ca134345601631d327a971a3741646b0d"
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
- id: import
  source: "0x3342a4ff1695be1cc09e6d6fb3848e0a6fe46d9c"
  file: CeloBlockUpdater.sol
  line: 892
  has: "function importBlock(bytes calldata _proof) external {"
  says: anyone may import a Celo block with a proof
  for: [what, evidence-1]
- id: verify
  source: "0x3342a4ff1695be1cc09e6d6fb3848e0a6fe46d9c"
  file: CeloBlockUpdater.sol
  line: 956
  has: "require(verifyProof(proofData.a, proofData.b, proofData.c, compressInput), \"invalid proof\");"
  says: the import needs a Groth16 proof to verify
  for: [what, evidence-1]
- id: store
  source: "0x3342a4ff1695be1cc09e6d6fb3848e0a6fe46d9c"
  file: CeloBlockUpdater.sol
  line: 957
  has: "blockInfos[parsedInput.blockHash][parsedInput.receiptHash] = parsedInput.blockConfirmation;"
  says: a verified import records the block hash and receipts root
  for: [what, evidence-1]
- id: valset
  source: "0x3342a4ff1695be1cc09e6d6fb3848e0a6fe46d9c"
  file: CeloBlockUpdater.sol
  line: 935
  has: "validatorHashes[nextEpoch] = parsedInput.nextValidatorSetHash;"
  says: the same check installs the next validator set
  for: [notes]
- id: check
  source: "0x3342a4ff1695be1cc09e6d6fb3848e0a6fe46d9c"
  file: CeloBlockUpdater.sol
  line: 902
  has: "function checkBlock(bytes32 _blockHash, bytes32 _receiptHash) external view returns (bool) {"
  says: apps ask checkBlock whether a block and receipts root were imported
  for: [what]
- id: pairing
  source: "0x3342a4ff1695be1cc09e6d6fb3848e0a6fe46d9c"
  file: CeloBlockUpdater.sol
  line: 691
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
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

This Polyhedra zkBridge light client records Celo blocks and receipts roots on Ethereum when a Groth16 proof over
BN254 verifies. With the setup's trapdoor a quantum computer proves a false block, and any app that trusts
checkBlock accepts receipts from it.

## Evidence

- In the [verified source](https://etherscan.io/address/0x3342a4ff1695be1cc09e6d6fb3848e0a6fe46d9c#code), importBlock records a block hash and receipts root once its Groth16 proof verifies; checkBlock answers apps.

## Reviewer notes

### Mechanism

importBlock and importNextValidatorSet (open to anyone) decode a Groth16 proof and eight inputs, require the
signing validator set's hash and enough confirmations, verify the proof (pairing precompile 0x08) and store the block
in blockInfos. Apps prove receipts against a stored block through checkBlock. The proxy's admin can upgrade the
verifier. No call in the 90 days to the block; the last was before it, per XATU.

### Checks

- Block 26,588,000: the scaffold's header facts (proxy, implementation, admin); the source lines above.
- Activity from XATU traces.

### Questions

- Which apps read this updater's checkBlock, and what do they release on a receipt? Severity and impact wait on that.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
