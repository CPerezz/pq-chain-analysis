---
id: agglayermanager-8da537b4-sp1-proof
format: 2
title: AgglayerManager settles a rollup on SP1 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8da537b4806962951de147880f15d87e9a761a7d"
  name: "AgglayerManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8da537b4806962951de147880f15d87e9a761a7d#code
  proxy_of: "0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa5050ef49e8a3d6adb0bd55c37b8efb05ff619a9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: selector
  bytecode: '0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: manager-verify
  source: '0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b'
  file: AgglayerManager.sol
  line: 1375
  has: ISP1Verifier(rollup.verifier).verifyProof(
  says: the manager checks a rollup's pessimistic proof with the rollup's SP1 verifier
  for: [what, evidence-1]
- id: manager-set
  source: '0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b'
  file: AgglayerManager.sol
  line: 776
  has: rollup.verifier = verifier;
  says: a rollup's verifier can be set
  for: [what, notes]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related:
- agglayergateway-130efdcb-sp1-proof
---

## What happens

AgglayerManager verifies its rollups' pessimistic proofs with each rollup's SP1 verifier. SP1's v6.1.0 verifier runs Groth16 on BN254, which a quantum computer could forge to settle a false state. Which verifier its rollup uses and who can change it are not established here.

## Evidence

- [AgglayerManager](https://etherscan.io/address/0x8da537b4806962951de147880f15d87e9a761a7d#code) calls SP1's verifyProof (seen in its bytecode).
- SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) works over BN254.

## Reviewer notes

### Mechanism

Proxy with implementation 0xf6b2870f (AgglayerManager.sol). verifyPessimisticTrustedAggregator calls rollup.verifier (1375); rollup verifiers are set at 684, 776 and 952. XATU traces show it as the only caller of AgglayerGateway 0x130efdcb (57 transactions, blocks 26,400,000 to 26,588,000). Per #350 it has one rollup.

### Checks

- eth_getCode at block 26,588,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b
- EIP-1967 admin slot at block 26,588,000: 0xa5050ef49e8a3d6adb0bd55c37b8efb05ff619a9
- Sourcify/Blockscout for 0x8da537b4806962951de147880f15d87e9a761a7d: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b: verified, name AgglayerManager
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Its rollup's verifier: traces show it as the only caller of AgglayerGateway 0x130efdcb; which roles can change a rollup's verifier or type, and is there a timelock?
- What does the rollup's bridge hold (#350: its bridge 0xf2ac62e8 holds no ETH; tokens not read)?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
