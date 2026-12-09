---
id: polygonblockupdater-bfd4521d-proof-verifier
format: 2
title: "Polygon block updater stores headers on forgeable Groth16 proofs"
status: candidate
severity: MEDIUM
justification: "A forged proof records a false Polygon block; the proxy admin can upgrade the verifier."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f"
  name: "PolygonBlockUpdater"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f#code
  proxy_of: "0xd8e25a31ebf1760f970799fb595d01713e31bec2"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xcb8c15889afa4126b80e10dc411148e455f36bfa"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Retire this updater, or have its proxy admin upgrade it to a post-quantum proof before anything reads it again."
evidence_level: source
checks:
- id: block-proof
  source: "0xd8e25a31ebf1760f970799fb595d01713e31bec2"
  file: contracts/block/polygon/PolygonBlockUpdater.sol
  line: 121
  has: 'require(verifyBlockProof(proofData.a, proofData.b, proofData.c, compressInput), "invalid proof");'
  says: importBlock requires a Groth16 proof
  for: [what, evidence-1]
- id: store
  source: "0xd8e25a31ebf1760f970799fb595d01713e31bec2"
  file: contracts/block/polygon/PolygonBlockUpdater.sol
  line: 123
  has: "blockInfos[parsedInput.blockHash][parsedInput.receiptHash] = parsedInput.blockConfirmation;"
  says: a verified proof records the block hash and receipts root, which checkBlock then confirms
  for: [what, evidence-1]
- id: validator-proof
  source: "0xd8e25a31ebf1760f970799fb595d01713e31bec2"
  file: contracts/block/polygon/PolygonBlockUpdater.sol
  line: 101
  has: 'require(verifyValidatorProof(proofData.a, proofData.b, proofData.c, compressInput), "invalid proof");'
  says: the next validator set is accepted on a second Groth16 proof
  for: [notes]
- id: pairing
  source: "0xd8e25a31ebf1760f970799fb595d01713e31bec2"
  file: contracts/block/polygon/PolygonBlockVerifier.sol
  line: 135
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile 0x08
  for: [what, evidence-1]
- id: fixed-key
  source: "0xd8e25a31ebf1760f970799fb595d01713e31bec2"
  file: contracts/block/polygon/PolygonBlockVerifier.sol
  line: 167
  has: "function verifyingKeyBlock() internal pure returns (VerifyingKeyBlock memory vk) {"
  says: the verifying key is fixed in the implementation, so changing it takes an upgrade
  for: [justification, action]
- id: impl
  storage: "0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0xd8e25a31ebf1760f970799fb595d01713e31bec2"
  says: the proxy runs the implementation above
  for: [justification, notes]
- id: proxy-admin
  storage: "0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0xcb8c15889afa4126b80e10dc411148e455f36bfa"
  says: the proxy admin, verified as ZkBridgeAdmin, can upgrade it
  for: [justification, action]
- id: owner
  call: "0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f"
  fn: "owner()(address)"
  is: "0x9de3a3728639a948cf79a62d89f545c43df75a49"
  says: the owner, who can change only the minimum block confirmation
  for: [notes]
- id: owner-power
  source: "0xd8e25a31ebf1760f970799fb595d01713e31bec2"
  file: contracts/block/polygon/PolygonBlockUpdater.sol
  line: 172
  has: "function setBlockConfirmation(uint256 _minBlockConfirmation) external onlyOwner {"
  says: the owner's one function sets the minimum confirmation count
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This updater records Polygon block hashes and receipts roots once a Groth16 proof over BN254 verifies, so that a
bridge can confirm Polygon events. With the setup's trapdoor a quantum computer proves a block that never happened.

## Evidence

- In the [verified source](https://etherscan.io/address/0xd8e25a31ebf1760f970799fb595d01713e31bec2#code), importBlock requires verifyBlockProof (pairing precompile 0x08) and stores the block's receipts root.

## Reviewer notes

### Mechanism

importBlock and batchImportBlock (PolygonBlockUpdater.sol 73-125) decode a Groth16 proof with seven public inputs,
check the confirmation count, require verifyBlockProof (constant verifying key, pairing at PolygonBlockVerifier.sol
135) and store blockInfos[blockHash][receiptHash]; checkBlock and checkBlockConfirmation serve them to readers.
importNextValidatorSet moves the validator-set hash on a second proof. The circuit checks Polygon validators'
signatures, a separate issue. The proxy is a transparent proxy; its admin (ZkBridgeAdmin) can upgrade it; the owner
can set only minBlockConfirmation. Rated MEDIUM: an upgrade by one admin, no protocol change. Unlike the live Polygon
updater 0xcc069839, which calls separate verifier contracts, this one embeds its verifiers.

### Checks

- eth_getCode at block 26,588,000: 2,214 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xd8e25a31ebf1760f970799fb595d01713e31bec2
- EIP-1967 admin slot at block 26,588,000: 0xcb8c15889afa4126b80e10dc411148e455f36bfa
- Sourcify/Blockscout for 0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f: verified, name OptimizedTransparentUpgradeableProxy
- Sourcify/Blockscout for 0xd8e25a31ebf1760f970799fb595d01713e31bec2: verified, name PolygonBlockUpdater
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified implementation 0xd8e25a31. Proxy slots and owner() at block 26,588,000.
- Blockscout: the last importBlock was at block 19,290,034 (2024-02-23); the last transaction is transferOwnership at
  block 22,756,165.
- The source names no team; the admin's verified name (ZkBridgeAdmin) points to Polyhedra's zkBridge, left unset.

### Questions

- Does any zkBridge endpoint or oracle still read this updater, and what would it release on a confirmed block?
- Is the team Polyhedra?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
