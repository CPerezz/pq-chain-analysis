---
id: coredaoblockupdater-0f6b662a-proof-verifier
format: 2
title: zkBridge Core DAO light client takes blocks on proofs a quantum computer forges
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  name: "CoredaoBlockUpdater"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0f6b662ad69800a70aad9093dd990bb525f03525#code
  proxy_of: "0xaa1b88034c2f5c695a9537009156efdf8275bf50"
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
evidence_level: bytecode
checks:
- id: impl
  storage: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000aa1b88034c2f5c695a9537009156efdf8275bf50"
  says: the proxy runs an unverified implementation
  for: [what, notes]
- id: import
  selector: "0xaa1b88034c2f5c695a9537009156efdf8275bf50"
  fn: "importBlock(bytes)"
  says: the implementation has importBlock(bytes)
  for: [what, evidence-1]
- id: check
  selector: "0xaa1b88034c2f5c695a9537009156efdf8275bf50"
  fn: "checkBlock(bytes32,bytes32)"
  says: and checkBlock(bytes32,bytes32), which apps ask
  for: [what, evidence-1]
- id: old-verify
  source: "0x32e20a6586cf8618c3188ecdf88003a938c4f080"
  file: CoredaoBlockUpdater.sol
  line: 970
  has: "require(verifyProof(proofData.a, proofData.b, proofData.c, compressInput), \"invalid proof\");"
  says: the proxy's earlier, verified implementation imported blocks on a Groth16 proof
  for: [notes, evidence-2]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This zkBridge proxy records Core DAO blocks through importBlock and answers apps through checkBlock. Its earlier, verified implementation imported a block once a Groth16 proof over BN254 verified; the
current one is unverified. With the setup's trapdoor a quantum computer proves a false block.

## Evidence

- The [proxy](https://etherscan.io/address/0x0f6b662ad69800a70aad9093dd990bb525f03525) runs an unverified [implementation](https://etherscan.io/address/0xaa1b88034c2f5c695a9537009156efdf8275bf50#code) with importBlock and checkBlock.
- Its earlier [implementation](https://etherscan.io/address/0x32e20a6586cf8618c3188ecdf88003a938c4f080#code) verified a Groth16 proof before storing a block.

## Reviewer notes

### Mechanism

The proxy delegated to CoredaoBlockUpdater 0x32e2...f080 (two calls in 2024) and now to 0xaa1b...bf50 (unverified;
heimdall decompile under code/ shows importBlock 0x36fbafad, checkBlock, validatorHashes and blockInfos, as in the
verified version). The proxy's owner can upgrade it. No call in the 90 days to the block.

### Checks

- Block 26,588,000: the implementation slot; selectors in the implementation's code.
- Activity from XATU traces.

### Questions

- Does the current implementation still verify a Groth16 proof over BN254, and which apps read checkBlock?

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
