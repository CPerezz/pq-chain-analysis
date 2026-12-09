---
id: polygonblockupdater-bfd4521d-proof-verifier
format: 2
title: "Polygon block updater stores headers on forgeable Groth16 proofs"
status: confirmed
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
  for: [proxy_of, justification, notes]
- id: no-beacon
  storage: "0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: no-eip1822
  storage: "0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes]
- id: no-zos-impl
  storage: "0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: no-zos-admin
  storage: "0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes]
- id: last-import
  tx: "0x67610ef654096ef9fe929fd7e5609f2f6bcdb6150007c0e1f185ec84297af661"
  to: "0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f"
  ok: true
  says: the last importBlock to this updater landed in block 19,290,034 (2024-02-23)
  for: [what, evidence-2, notes]
- id: last-tx
  tx: "0x51767b3243e94c087278d49ee70586baf13142250f7c726eb4033fcd0dc390c1"
  to: "0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f"
  ok: true
  says: the last transaction to the updater was a transferOwnership in block 22,756,165 (2025-06-21)
  for: [notes]
- id: endpoint-routes
  call: "0xa8a4547be2ece6dde2dd91b4a5adfe4a043b21c7"
  fn: "blockUpdaters(uint16)(address)"
  args: [4]
  is: "0xcc069839654d10ebe29229a9f44bbb0a8056b28d"
  says: the zkBridge V1 endpoint reads chain 4 (Polygon) from another updater, not this one
  for: [what, justification, notes]
- id: oracle-routes
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  fn: "blockUpdaters(uint32)(address)"
  args: [30109]
  is: "0xcc069839654d10ebe29229a9f44bbb0a8056b28d"
  says: the zkBridge oracle V2 reads Polygon (EID 30109) from the same other updater
  for: [what, justification, notes]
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
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: importBlock requires the Groth16 proof (pairing 0x08) and stores blockInfos; both zkBridge readers name 0xcc069839 for Polygon, the last import is 0x67610ef6, and the proxy's slots and admin hold as stated."
  claims: "e8518d71027e41a4b728ec5ba400b9b28b97a22ab92934acfc8d80feecbec6e8"
related: []
---

## What happens

This updater records Polygon block hashes and receipts roots on a Groth16 proof over BN254, which the setup's trapdoor
lets an attacker with that classical computing forge for a block that never happened. Its admin can upgrade it and no
zkBridge reader reads it today.

## Evidence

- In the [verified source](https://etherscan.io/address/0xd8e25a31ebf1760f970799fb595d01713e31bec2#code), importBlock requires verifyBlockProof (pairing precompile 0x08) and stores the block's receipts root.
- [This transaction](https://etherscan.io/tx/0x67610ef654096ef9fe929fd7e5609f2f6bcdb6150007c0e1f185ec84297af661) was its last import, in 2024, and the zkBridge endpoint now reads another Polygon updater.

## Reviewer notes

### Mechanism

importBlock and batchImportBlock (PolygonBlockUpdater.sol 73-125) decode a Groth16 proof with seven public inputs,
check the confirmation count, require verifyBlockProof (constant verifying key, pairing at PolygonBlockVerifier.sol
135) and store blockInfos[blockHash][receiptHash]; checkBlock and checkBlockConfirmation serve them to readers.
importNextValidatorSet moves the validator-set hash on a second proof. The circuit checks Polygon validators'
signatures, a separate issue. The proxy is a transparent proxy; its admin (ZkBridgeAdmin) can upgrade it; the owner
can set only minBlockConfirmation. Rated MEDIUM: one admin upgrade, no protocol change.

### Checks

- eth_getCode at block 26,588,000: 2,214 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xd8e25a31ebf1760f970799fb595d01713e31bec2
- EIP-1967 admin slot at block 26,588,000: 0xcb8c15889afa4126b80e10dc411148e455f36bfa
- beacon, EIP-1822 and both ZeppelinOS slots empty at block 26,588,000
- Sourcify/Blockscout for 0xbfd4521d6784d35a6789f6bd3ec6cad17b1b0b4f: verified, name
  OptimizedTransparentUpgradeableProxy
- Sourcify/Blockscout for 0xd8e25a31ebf1760f970799fb595d01713e31bec2: verified, name PolygonBlockUpdater
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified implementation 0xd8e25a31. Proxy slots and owner() at block 26,588,000.
- The last importBlock is in block 19,290,034 (2024-02-23); the last transaction is transferOwnership in block
  22,756,165 (2025-06-21); from Blockscout, which lists 24 transactions in all.
- Readers at block 26,588,000: the zkBridge V1 endpoint 0xa8a4547b maps chain 4, and the oracle V2 0x8ddf05f9 maps
  EID 30109, to the live updater 0xcc069839; sweeps of V1 chain ids 1-60 and oracle EIDs 30100-30200 found no entry
  pointing at this updater. Unlike 0xcc069839, which calls separate verifier contracts, this one embeds its verifiers.
- The source names no team; the admin's verified name (ZkBridgeAdmin) points to Polyhedra's zkBridge, left unset.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
- 2026-12-09: checked for #870 by qu0b:coord-20261209 at block 26,588,000. The reader question is answered: both
  zkBridge readers name 0xcc069839 for Polygon and no mapping entry names this updater; its last import was in
  2024-02-23 and its last transaction a transferOwnership in 2025-06-21. MEDIUM kept: a reader is a setting away
  (the endpoint owner sets blockUpdaters), and one admin upgrade replaces the verifying key.
- 2026-12-09: the team question is closed as not established: this contract's verified source names no team; the
  emitting zkBridge contracts are Polyhedra's, but a reader's name is not this contract's project, so it stays empty.
