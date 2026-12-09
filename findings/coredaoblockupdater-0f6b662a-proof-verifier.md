---
id: coredaoblockupdater-0f6b662a-proof-verifier
format: 2
title: zkBridge Core DAO updater takes BN254 proofs classical computing forges
status: confirmed
severity: MEDIUM
justification: "A forged proof imports a false Core DAO block that the zkBridge reads; the proxy admin can upgrade the verifier."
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
impact: funds-loss
action: "Upgrade this updater to a post-quantum verifier before the zkBridge reads a Core DAO block through it."
evidence_level: source
checks:
- id: impl
  storage: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000aa1b88034c2f5c695a9537009156efdf8275bf50"
  says: the proxy runs the verified implementation above
  for: [proxy_of, notes]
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
- id: verify
  source: "0xaa1b88034c2f5c695a9537009156efdf8275bf50"
  file: contracts/block/coredao/CoredaoBlockUpdater.sol
  line: 178
  has: "require(verifyProof(proofData.a, proofData.b, proofData.c, compressInput), \"invalid proof\");"
  says: the import needs a Groth16 proof to verify
  for: [what, evidence-1]
- id: store
  source: "0xaa1b88034c2f5c695a9537009156efdf8275bf50"
  file: contracts/block/coredao/CoredaoBlockUpdater.sol
  line: 179
  has: "blockInfos[parsedInput.blockHash][parsedInput.receiptHash] = parsedInput.blockConfirmation;"
  says: a verified import records the block hash and receipts root checkBlock answers from
  for: [what, evidence-1]
- id: pairing
  source: "0xaa1b88034c2f5c695a9537009156efdf8275bf50"
  file: contracts/block/coredao/CoredaoVerifier.sol
  line: 135
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what, evidence-1]
- id: no-valset-check
  source: "0xaa1b88034c2f5c695a9537009156efdf8275bf50"
  file: contracts/block/coredao/CoredaoBlockUpdater.sol
  lines: [168, 173]
  has: "// require(parsedInput.signingValidatorSetHash == validatorHashes[epoch], \"invalid epochValidatorSetHash\");"
  says: the validator-set hash checks are commented out, so the proof is the only gate
  for: [justification, notes]
- id: admin
  storage: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0xe16d201ca134345601631d327a971a3741646b0d"
  says: the proxy admin, verified as ZkBridgeAdmin, can upgrade the implementation
  for: [justification, action, notes]
- id: no-beacon
  storage: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: no-eip1822
  storage: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes]
- id: no-zos-impl
  storage: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: no-zos-admin
  storage: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes]
- id: registry-v1
  call: "0xa8a4547be2ece6dde2dd91b4a5adfe4a043b21c7"
  fn: "blockUpdaters(uint16)(address)"
  args: [17]
  is: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  says: the zkBridge endpoint reads Core DAO (chain id 17) from this updater
  for: [what, evidence-2, justification, notes]
- id: registry-v2
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  fn: "blockUpdaters(uint32)(address)"
  args: [30153]
  is: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  says: the zkBridge oracle reads Core DAO (EID 30153) from it too
  for: [what, evidence-2, justification, notes]
- id: owner
  call: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  fn: "owner()(address)"
  is: "0xa926f089e07a9fd7a1a9438b1bb801963807a6d7"
  says: the owner, which can set only the minimum confirmation count
  for: [notes]
- id: min-confirmations
  call: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  fn: "minBlockConfirmation()(uint256)"
  is: 1
  says: one block confirmation is enough
  for: [notes]
- id: last-tx
  tx: "0x3d58e545f3ff06f3dfd032b23d8b1a6eafce08f2299b466403128d670cab8847"
  to: "0x0f6b662ad69800a70aad9093dd990bb525f03525"
  ok: true
  says: the last transaction to this updater was a transferOwnership in block 19,422,672 (2024-03-13)
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: importBlock stores a Core DAO block's receipts root only after a Groth16 check over BN254 (pairing 0x08), the validator-set checks are commented out, and both zkBridge registries name this proxy."
  claims: "230b6a9ff720ab759ae3d1b5dc9237f037f9bfe8197b640abe4f7f79a819aace"
related: []
---

## What happens

This proxy records Core DAO blocks and receipts roots when a Groth16 proof over BN254 verifies, which classical
computing forges once it breaks that setup. The zkBridge reads Core DAO from it, and its validator-set checks are
commented out, so the proof alone gates it. Its admin can upgrade it.

## Evidence

- In the [verified implementation](https://etherscan.io/address/0xaa1b88034c2f5c695a9537009156efdf8275bf50#code), importBlock requires verifyProof (pairing precompile 0x08) before storing the receipts root; the validator-set checks are commented out.
- The [zkBridge endpoint](https://etherscan.io/address/0xa8a4547be2ece6dde2dd91b4a5adfe4a043b21c7#code) reads Core DAO (chain id 17) from this updater and its [oracle](https://etherscan.io/address/0x8ddf05f9a5c488b4973897e278b58895bf87cb24#code) reads Core DAO (EID 30153) from it too.

## Reviewer notes

### Mechanism

importBlock and BatchImportBlock (CoredaoBlockUpdater.sol 79-90) and importNextValidatorSet decode a Groth16 proof with
eleven public inputs, require the confirmation count (minBlockConfirmation is 1), require verifyProof on a hash of the
inputs (a constant verifying key compiled into the same source tree, ending in pairing precompile 0x08 at
CoredaoVerifier.sol 135), then store blockInfos[blockHash][receiptHash]. checkBlock and checkBlockConfirmation serve
those to the zkBridge, which names this updater for Core DAO in both of its registries. The signing-validator-set
checks that would tie the imported block to the chain's own validator set are commented out (source lines 168-173), so
the BN254 proof is the only thing between an import and a stored block. Anyone may call the importers; the proxy's
admin (ZkBridgeAdmin) can upgrade the implementation, so the verifier can be replaced. Rated MEDIUM: one admin upgrade,
no protocol change. The implementation was first verified as 0x32e20a65 in 2024 and is now 0xaa1b8803, also verified.

### Checks

- eth_getCode at block 26,588,000: 4,431 bytes (proxy)
- EIP-1967 implementation slot 0xaa1b8803, admin slot 0xe16d201c (verified ZkBridgeAdmin) at block 26,588,000; beacon,
  EIP-1822 and both ZeppelinOS slots empty
- Sourcify/Blockscout for 0x0f6b662a: verified, name OptimizedTransparentUpgradeableProxy; for 0xaa1b8803: verified,
  name CoredaoBlockUpdater (7 source files, CoredaoVerifier.sol included), so the earlier reading of it as unverified is
  corrected here
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified implementation 0xaa1b8803, the endpoint's implementation 0x6eab43ce (ZKBridge)
  and the oracle's 0xdff54e8d (ZkBridgeOracleV2); owner(), minBlockConfirmation() and the importBlock/checkBlock
  selectors at block 26,588,000
- Readers at block 26,588,000: blockUpdaters(17) on the zkBridge endpoint 0xa8a4547b and blockUpdaters(30153) on the
  oracle 0x8ddf05f9 both give this proxy. Sweeps of endpoint chain ids 1-80 and oracle EIDs 30100-30200 name no other
  Core DAO updater.
- Two transactions ever touched this proxy: its creation in block 19,293,624 (2024-02-23) and a transferOwnership in
  block 19,422,672 (2024-03-13), per Blockscout: no block has been imported yet.
- The source names no team; the admin's verified name (ZkBridgeAdmin) points to Polyhedra's zkBridge, left unset.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: answered the open questions for #918: the current implementation 0xaa1b8803 is verified and still requires
  a Groth16 proof over BN254 (pairing 0x08), with the validator-set checks commented out; the readers are the zkBridge
  endpoint (chain id 17) and oracle (EID 30153); no block was ever imported. evidence_level moved from bytecode to
  source; rated MEDIUM (one admin upgrade) on the #870 and #887 precedents.
