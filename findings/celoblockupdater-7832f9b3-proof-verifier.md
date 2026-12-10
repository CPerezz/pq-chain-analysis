---
id: celoblockupdater-7832f9b3-proof-verifier
format: 2
title: zkBridge Celo updater records blocks on BN254 proofs classical computing forges
status: confirmed
severity: MEDIUM
justification: "A forged proof records a false Celo block; its admin can upgrade, and the zkBridge registries read a newer copy."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7832f9b3b5e00ce5a9f3d838271ec182361c4de6"
  name: "CeloBlockUpdater"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7832f9b3b5e00ce5a9f3d838271ec182361c4de6#code
  proxy_of: "0xa6efd51af49ca49ae35dacae4ab9edaaf7297b5b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xcb8c15889afa4126b80e10dc411148e455f36bfa"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Upgrade this copy to a post-quantum verifier, or point every app at an updater that has one."
evidence_level: source
checks:
- id: import
  source: "0xa6efd51af49ca49ae35dacae4ab9edaaf7297b5b"
  file: CeloBlockUpdater.sol
  line: 892
  has: "function importBlock(bytes calldata _proof) external {"
  says: anyone may import a Celo block with a proof
  for: [what, evidence-1]
- id: verify
  source: "0xa6efd51af49ca49ae35dacae4ab9edaaf7297b5b"
  file: CeloBlockUpdater.sol
  line: 956
  has: "require(verifyProof(proofData.a, proofData.b, proofData.c, compressInput), \"invalid proof\");"
  says: the import needs a Groth16 proof to verify
  for: [what, evidence-1]
- id: store
  source: "0xa6efd51af49ca49ae35dacae4ab9edaaf7297b5b"
  file: CeloBlockUpdater.sol
  line: 957
  has: "blockInfos[parsedInput.blockHash][parsedInput.receiptHash] = parsedInput.blockConfirmation;"
  says: a verified import records the block hash and receipts root
  for: [what, evidence-1]
- id: valset
  source: "0xa6efd51af49ca49ae35dacae4ab9edaaf7297b5b"
  file: CeloBlockUpdater.sol
  line: 935
  has: "validatorHashes[nextEpoch] = parsedInput.nextValidatorSetHash;"
  says: the same check installs the next validator set
  for: [notes]
- id: check
  source: "0xa6efd51af49ca49ae35dacae4ab9edaaf7297b5b"
  file: CeloBlockUpdater.sol
  line: 902
  has: "function checkBlock(bytes32 _blockHash, bytes32 _receiptHash) external view returns (bool) {"
  says: apps ask checkBlock whether a block and receipts root were imported
  for: [what]
- id: pairing
  source: "0xa6efd51af49ca49ae35dacae4ab9edaaf7297b5b"
  file: CeloBlockUpdater.sol
  line: 691
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what, evidence-1]
- id: impl
  storage: "0x7832f9b3b5e00ce5a9f3d838271ec182361c4de6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0xa6efd51af49ca49ae35dacae4ab9edaaf7297b5b"
  says: the proxy runs the verified implementation above
  for: [proxy_of, notes]
- id: admin
  storage: "0x7832f9b3b5e00ce5a9f3d838271ec182361c4de6"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0xcb8c15889afa4126b80e10dc411148e455f36bfa"
  says: the proxy admin, verified as ZkBridgeAdmin, can upgrade the implementation
  for: [justification, action, notes]
- id: no-beacon
  storage: "0x7832f9b3b5e00ce5a9f3d838271ec182361c4de6"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: no-eip1822
  storage: "0x7832f9b3b5e00ce5a9f3d838271ec182361c4de6"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes]
- id: no-zos-impl
  storage: "0x7832f9b3b5e00ce5a9f3d838271ec182361c4de6"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: no-zos-admin
  storage: "0x7832f9b3b5e00ce5a9f3d838271ec182361c4de6"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes]
- id: registry-v1
  call: "0xa8a4547be2ece6dde2dd91b4a5adfe4a043b21c7"
  fn: "blockUpdaters(uint16)(address)"
  args: [18]
  is: "0xa55fe6221e730166c6e20b2cb6f9234c228bd388"
  says: the zkBridge endpoint reads Celo (chain id 18) from the newer updater, not this one
  for: [what, evidence-2, justification, notes]
- id: registry-v2
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  fn: "blockUpdaters(uint32)(address)"
  args: [30125]
  is: "0xa55fe6221e730166c6e20b2cb6f9234c228bd388"
  says: the zkBridge oracle reads Celo (EID 30125) from the same newer updater
  for: [what, evidence-2, justification, notes]
- id: owner
  call: "0x7832f9b3b5e00ce5a9f3d838271ec182361c4de6"
  fn: "owner()(address)"
  is: "0x9de3a3728639a948cf79a62d89f545c43df75a49"
  says: the owner, which can set only the minimum confirmation count
  for: [notes]
- id: last-tx
  tx: "0xba7fb4eae3ea513d8c31376447e07c446ccc534a8bec89b908e0db84feee639f"
  to: "0x7832f9b3b5e00ce5a9f3d838271ec182361c4de6"
  ok: true
  says: the last transaction to this updater was a transferOwnership in block 22,756,165 (2025-06-21)
  for: [evidence-2, notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: importBlock stores a Celo block's receipts root only after a Groth16 check over BN254 (pairing 0x08); the zkBridge endpoint and oracle name the newer Celo updater, and the proxy admin can upgrade the verifier."
  claims: "787d47dc10e66e7719c5a2183acf7a3cccb951e8c8fa505138c8c5fccb3c1ecf"
related: []
---

## What happens

This proxy records Celo blocks and receipts roots when a Groth16 proof over BN254 verifies, which classical computing
forges once it breaks the setup, so an app that trusts checkBlock can accept a block that never happened. Its admin
can upgrade it, and the zkBridge registries read a newer updater.

## Evidence

- In the [verified source](https://etherscan.io/address/0xa6efd51af49ca49ae35dacae4ab9edaaf7297b5b#code), importBlock (open to anyone) requires verifyProof, ending in the BN254 pairing precompile 0x08, before it stores the block's receipts root.
- The [zkBridge endpoint](https://etherscan.io/address/0xa8a4547be2ece6dde2dd91b4a5adfe4a043b21c7#code) and its [oracle](https://etherscan.io/address/0x8ddf05f9a5c488b4973897e278b58895bf87cb24#code) read Celo from the newer updater, and the last transaction here was a transferOwnership in 2025.

## Reviewer notes

### Mechanism

importBlock and BatchImportBlock (CeloBlockUpdater.sol 892-940) and importNextValidatorSet decode a Groth16 proof with
eight public inputs, require the signing validator set's hash and enough confirmations, require verifyProof (a constant
verifying key compiled into the same file, ending in pairing precompile 0x08 at line 691), then store
blockInfos[blockHash][receiptHash]. checkBlock and checkBlockConfirmation (902, 907) serve those to readers. Anyone may
call the importers; the proxy's admin (ZkBridgeAdmin) can upgrade the implementation, so the verifier can be replaced.
This copy is the older of the two Celo updaters: both registries name 0xa55fe622 for Celo, and the last transaction to
this proxy was a transferOwnership in block 22,756,165 (2025-06-21) after its last import in February 2024. Rated MEDIUM:
one admin upgrade, no protocol change.

### Checks

- eth_getCode at block 26,588,000: 4,431 bytes
- EIP-1967 implementation slot 0xa6efd51a, admin slot 0xcb8c1588 (verified ZkBridgeAdmin) at block 26,588,000; beacon,
  EIP-1822 and both ZeppelinOS slots empty
- Sourcify/Blockscout for 0x7832f9b3: verified, name OptimizedTransparentUpgradeableProxy; for 0xa6efd51a: verified,
  name CeloBlockUpdater
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified implementation 0xa6efd51a, the endpoint's implementation
  0x6eab43ce (ZKBridge) and the oracle's 0xdff54e8d (ZkBridgeOracleV2); owner() at block 26,588,000
- Readers at block 26,588,000: blockUpdaters(18) on the zkBridge endpoint 0xa8a4547b and blockUpdaters(30125) on the
  oracle 0x8ddf05f9 both give the newer Celo updater 0xa55fe622. Sweeps of endpoint chain ids 1-80 and oracle EIDs
  30100-30200 found no entry pointing at this updater.
- Its last transactions: importNextValidatorSet through block 19,313,846 (2024-02-26), then transferOwnership in block
  22,756,165 (2025-06-21); 32 transactions in all, per Blockscout.
- The source names no team; the admin's verified name (ZkBridgeAdmin) points to Polyhedra's zkBridge, left unset.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: answered the open question for #918: the readers are the zkBridge endpoint and oracle, and both name the
  newer Celo updater 0xa55fe622, not this copy; rated MEDIUM (one admin upgrade) on the #870 and #887 precedents.
