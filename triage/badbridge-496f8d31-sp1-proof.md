---
id: badbridge-496f8d31-sp1-proof
format: 2
title: BadBridge records Cosmos escrow on SP1 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  name: "BadBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x496f8d31ef5576a3f7057572829a74a90cf39e9a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: source
checks:
- id: verify-132
  source: '0x496f8d31ef5576a3f7057572829a74a90cf39e9a'
  file: BadBridge.sol
  line: 132
  has: client.VERIFIER().verifyProof(sp1Proof.vKey, sp1Proof.publicValues, sp1Proof.proof);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: selector
  bytecode: '0x496f8d31ef5576a3f7057572829a74a90cf39e9a'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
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
- badbridge-496f8d31-signed-shortcut-lost
---

## What happens

Anyone can submit this BadBridge a batch of Cosmos Hub escrow entries with an SP1 membership proof, checked by its IBC light client's verifier. SP1's v6.1.0 verifier runs Groth16 on BN254, which a quantum computer could forge to record entries that do not exist.

## Evidence

- [BadBridge](https://etherscan.io/address/0x496f8d31ef5576a3f7057572829a74a90cf39e9a#code) calls SP1's verifyProof (verified source).
- SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) works over BN254.

## Reviewer notes

### Mechanism

Found from XATU traces (blocks 25,940,000 to 26,588,000) calling verifyProof (0x41493c60) on the SP1 gateway or v6.1.0; listed on #350.

### Checks

- eth_getCode at block 26,588,000: 7,537 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x496f8d31ef5576a3f7057572829a74a90cf39e9a: verified, name BadBridge
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Which light client does it use, and which verifier does that client name? Who can change it?
- Do NFTs minted ahead of their owner count as funds taken? That decides the rating.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
