---
id: agglayergateway-130efdcb-sp1-proof
format: 2
title: AgglayerGateway passes pessimistic proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x130efdcbfe401064c85788850e2465c0228189e5"
  name: "AgglayerGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x130efdcbfe401064c85788850e2465c0228189e5#code
  proxy_of: "0x85c6948c944bb077f908156c6fbb7aeacfd60e07"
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
  bytecode: '0x85c6948c944bb077f908156c6fbb7aeacfd60e07'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: gateway-verify
  source: '0x85c6948c944bb077f908156c6fbb7aeacfd60e07'
  file: AgglayerGateway.sol
  line: 236
  has: ISP1Verifier(route.verifier).verifyProof(
  says: the gateway checks the proof with its route's SP1 verifier
  for: [what, evidence-1]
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
- agglayermanager-8da537b4-sp1-proof
---

## What happens

AgglayerGateway checks Agglayer's pessimistic proofs with the SP1 verifier its route names. SP1's v6.1.0 verifier runs Groth16 on BN254, which a quantum computer could forge. Which verifiers its routes name, who can change them, and what the manager releases are not established here.

## Evidence

- [AgglayerGateway](https://etherscan.io/address/0x130efdcbfe401064c85788850e2465c0228189e5#code) calls SP1's verifyProof (seen in its bytecode).
- SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) works over BN254.

## Reviewer notes

### Mechanism

Proxy with implementation 0x85c6948c (AgglayerGateway.sol); verifyPessimisticProof routes by selector to route.verifier (230-236) and routes are set at 254-272. XATU traces: 57 calls to v6.1.0, blocks 25,940,000 to 26,588,000, all from AgglayerManager 0x8da537b4's traffic (#350).

### Checks

- eth_getCode at block 26,588,000: 2,517 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x85c6948c944bb077f908156c6fbb7aeacfd60e07
- EIP-1967 admin slot at block 26,588,000: 0xa5050ef49e8a3d6adb0bd55c37b8efb05ff619a9
- Sourcify/Blockscout for 0x130efdcbfe401064c85788850e2465c0228189e5: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x85c6948c944bb077f908156c6fbb7aeacfd60e07: verified, name AgglayerGateway
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Which verifier does each pessimistic route name (XATU traces show only v6.1.0)?
- Who can add or freeze its routes and upgrade it (the proxy's admin and the route admin role)?
- AgglayerManager has one rollup; what does that rollup's bridge hold (#350 read no ETH in 0xf2ac62e8)?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
