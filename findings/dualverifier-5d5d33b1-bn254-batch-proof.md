---
id: dualverifier-5d5d33b1-bn254-batch-proof
format: 2
title: Quantum computer could forge the batch proofs this ZKsync verifier accepts
status: confirmed
severity: MEDIUM
justification: A forged proof could release a chain's bridged funds; a governance protocol upgrade can swap the
  verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  name: DualVerifier
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 96733130
  whose: users
  basis: escrow
activity: {}
impact: funds-loss
action: Point every chain that uses this verifier at a hash-based proof verifier through a protocol upgrade of the
  chain type manager.
evidence_level: source
checks:
- id: route
  source: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  lines:
  - 51
  - 55
  has: uint256 verifierType = _proof[0]; if (verifierType == FFLONK_VERIFICATION_TYPE) { return FFLONK_VERIFIER.verify(_publicInputs,
    _extractProof(_proof)); } else if (verifierType == PLONK_VERIFICATION_TYPE) { return PLONK_VERIFIER.verify(_publicInputs,
    _extractProof(_proof));
  says: verify forwards the proof to the fflonk or the PLONK verifier by its first element
  for:
  - evidence-1
  - what
- id: ffimm
  call: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  fn: FFLONK_VERIFIER()(address)
  is: '0x870c0a2bd4f253dd867b2239a0d8d86f87d64128'
  says: the fflonk verifier, an immutable
  for:
  - evidence-1
- id: plimm
  call: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  fn: PLONK_VERIFIER()(address)
  is: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  says: the PLONK verifier, an immutable
  for:
  - evidence-1
- id: ffpair
  source: '0x870c0a2bd4f253dd867b2239a0d8d86f87d64128'
  file: contracts/state-transition/verifiers/EraVerifierFflonk.sol
  line: 1576
  has: let success := staticcall(gas(), 8, 0x80, mul(12, 0x20), 0x80, 0x20)
  says: the fflonk verifier ends in a call to the BN254 pairing precompile
  for:
  - evidence-1
  - what
- id: plpair
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  line: 1673
  has: let success := staticcall(gas(), 8, 0, 0x180, 0x00, 0x20)
  says: the PLONK verifier ends in a call to the BN254 pairing precompile
  for:
  - evidence-1
  - what
- id: plsetup
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  lines:
  - 249
  - 250
  has: // trusted setup g2 elements
  says: the pairing uses G2 points of a trusted setup
  for:
  - what
- id: verifier324
  call: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  fn: getVerifier()(address)
  is: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  says: chain 324's diamond uses this verifier
  for:
  - action
  - evidence-2
  - what
- id: chain324
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 324
  is: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  says: the Bridgehub lists this diamond as chain 324
  for:
  - notes
- id: v50104
  call: '0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3'
  fn: getVerifier()(address)
  is: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  says: chain 50104's diamond uses this verifier
  for:
  - what
- id: v2741
  call: '0x2edc71e9991a962c7fe172212d1aa9e50480fbb9'
  fn: getVerifier()(address)
  is: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  says: chain 2741's diamond uses this verifier
  for:
  - what
- id: v232
  call: '0xc29d04a93f893700015138e3e334eb828dac3cef'
  fn: getVerifier()(address)
  is: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  says: chain 232's diamond uses this verifier
  for:
  - what
- id: b50104
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 50104
  is: '0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3'
  says: the Bridgehub lists chain 50104's diamond
  for:
  - notes
- id: b2741
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 2741
  is: '0x2edc71e9991a962c7fe172212d1aa9e50480fbb9'
  says: the Bridgehub lists chain 2741's diamond
  for:
  - notes
- id: b232
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 232
  is: '0xc29d04a93f893700015138e3e334eb828dac3cef'
  says: the Bridgehub lists chain 232's diamond
  for:
  - notes
- id: verifycall
  source: '0x826729003e0b35c5343eb5bd19277b86ba2e7710'
  file: contracts/state-transition/chain-deps/facets/Executor.sol
  line: 296
  has: bool successVerifyProof = s.verifier.verify(proofPublicInput, _proof);
  says: the diamond's executor asks the chain's verifier to check each batch proof
  for:
  - evidence-2
  - justification
  - what
- id: execneedsproof
  source: '0x826729003e0b35c5343eb5bd19277b86ba2e7710'
  file: contracts/state-transition/chain-deps/facets/Executor.sol
  line: 224
  has: if (newTotalBatchesExecuted > s.totalBatchesVerified) {
  says: a batch is executed only after its proof was verified
  for:
  - what
- id: onlyvalidator
  source: '0x826729003e0b35c5343eb5bd19277b86ba2e7710'
  file: contracts/state-transition/chain-deps/facets/Executor.sol
  line: 241
  has: external nonReentrant onlyValidatorOrPriorityMode onlySettlementLayer
  says: proofs are submitted by a validator, or in priority mode by its permissionless validator
  for:
  - what
- id: logsroot
  source: '0x826729003e0b35c5343eb5bd19277b86ba2e7710'
  file: contracts/state-transition/chain-deps/facets/Executor.sol
  line: 108
  has: s.l2LogsRootHashes[currentBatchNumber] = _storedBatch.l2LogsTreeRoot;
  says: an executed batch stores the root of its L2-to-L1 logs, which withdrawals are proven against
  for:
  - what
- id: facetexec
  call: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x9271e450'
  is: '0x826729003e0b35c5343eb5bd19277b86ba2e7710'
  says: proveBatchesSharedBridge runs in this executor facet
  for:
  - notes
- id: batchesnow
  call: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  fn: getTotalBatchesExecuted()(uint256)
  is: 520280
  says: chain 324 had executed 520,280 batches at the block
  for:
  - evidence-2
- id: batchesbefore
  call: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  fn: getTotalBatchesExecuted()(uint256)
  at: 26400000
  is: 520021
  says: and 520,021 at block 26,400,000
  for:
  - evidence-2
- id: ntvwithdraw
  source: '0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  file: contracts/bridge/ntv/L1NativeTokenVault.sol
  lines:
  - 328
  - 329
  has: 'function _handleBridgeFromChain(uint256 _chainId, bytes32 _assetId, uint256 _amount) internal override {
    l1AssetTracker.handleChainBalanceDecreaseOnL1({_chainId: _chainId, _assetId: _assetId, _amount: _amount});'
  says: a withdrawal from a chain is charged to that chain's balance in the vault
  for:
  - whose
- id: trackerdec
  source: '0x27f48ae3cc302b32d174d6e444bd7016da2e2a2f'
  file: contracts/bridge/asset-tracker/L1AssetTracker.sol
  line: 285
  has: _decreaseChainBalance(chainToUpdate, _assetId, _amount);
  says: the tracker lowers the chain's balance on a withdrawal
  for:
  - what
- id: decrease
  source: '0x27f48ae3cc302b32d174d6e444bd7016da2e2a2f'
  file: contracts/bridge/asset-tracker/AssetTrackerBase.sol
  lines:
  - 123
  - 124
  has: if (chainBalance[_chainId][_assetId] < _amount) { revert InsufficientChainBalance(_chainId, _assetId, _amount);
  says: withdrawals from a chain stop at that chain's recorded balance
  for:
  - justification
  - what
  - whose
- id: ntvimpl
  storage: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  says: the shared vault runs this implementation
  for:
  - notes
- id: atimpl
  storage: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000027f48ae3cc302b32d174d6e444bd7016da2e2a2f'
  says: the asset tracker runs this implementation
  for:
  - notes
- id: vault
  call: '0x8829ad80e425c646dab305381ff105169feece56'
  fn: nativeTokenVault()(address)
  is: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  says: the shared bridge's vault
  for:
  - notes
- id: tracker
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: l1AssetTracker()(address)
  is: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  says: the vault's asset tracker
  for:
  - notes
- id: ethid
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  says: the asset id of ETH
  for:
  - notes
- id: ethbal
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: 35429353981944143599584
  says: chain 324's ETH balance in the vault is 35,429.35 ETH
  for:
  - justification
  - what
- id: vaulteth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: 43203900084978521228369
  says: the vault holds 43,203.9 ETH for all chains
  for:
  - notes
- id: ctm
  call: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  fn: getChainTypeManager()(address)
  is: '0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c'
  says: chain 324's chain type manager
  for:
  - action
  - evidence-3
- id: ctmowner
  call: '0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c'
  fn: owner()(address)
  is: '0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3'
  says: the chain type manager's owner
  for:
  - action
  - evidence-3
  - justification
- id: council
  call: '0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3'
  fn: securityCouncil()(address)
  is: '0x29d2e773a31c07d375c50f0110422832bd044d08'
  says: the owner names a security council
  for:
  - notes
- id: ctmimpl
  storage: '0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001bd52fdbcd714ffc48c7ce9e8437572102174734'
  says: the chain type manager runs this implementation
  for:
  - evidence-3
- id: ctmexec
  source: '0x1bd52fdbcd714ffc48c7ce9e8437572102174734'
  file: contracts/state-transition/ChainTypeManagerBase.sol
  lines:
  - 527
  - 528
  has: function executeUpgrade(uint256 _chainId, Diamond.DiamondCutData calldata _diamondCut) external onlyOwner
    { IZKChain(getZKChain(_chainId)).executeUpgrade(_diamondCut);
  says: the owner can execute a diamond upgrade on a chain
  for:
  - action
  - evidence-3
  - justification
- id: adminexec
  source: '0x9cfa4daedbf2cdabdbff3776ddd741e48380e6f2'
  file: contracts/state-transition/chain-deps/facets/Admin.sol
  lines:
  - 517
  - 518
  has: function executeUpgrade(Diamond.DiamondCutData calldata _diamondCut) external onlyChainTypeManager { _executeDiamondCut(_diamondCut);
  says: the chain applies a diamond cut sent by its chain type manager
  for:
  - action
  - evidence-3
  - justification
- id: facetadmin
  call: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x4dd18bf5'
  is: '0x9cfa4daedbf2cdabdbff3776ddd741e48380e6f2'
  says: the admin functions run in this facet
  for:
  - notes
- id: oldver
  call: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  fn: getVerifier()(address)
  at: 25000000
  is: '0xcd279bd537c8e1a1acc46ac2205bebd8902f7a45'
  says: at block 25,000,000 the chain used another verifier
  for:
  - evidence-3
  - justification
- id: oldpv
  call: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  fn: getProtocolVersion()(uint256)
  at: 25000000
  is: 124554051588
  says: protocol version then
  for:
  - evidence-3
- id: newpv
  call: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  fn: getProtocolVersion()(uint256)
  is: 141733920768
  says: a higher protocol version at the block
  for:
  - evidence-3
- id: author
  source: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  line: 10
  has: '@author Matter Labs'
  says: the verified source names Matter Labs, the ZKsync team
  for:
  - notes
- id: escrow-router
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: assetRouter()(address)
  is: '0x8829ad80e425c646dab305381ff105169feece56'
  says: The Bridgehub's asset router, which pays out withdrawals from its chains.
  for:
  - notes
- id: escrow-settles-324
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 324
  is: '1'
  says: Chain 324 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-settles-50104
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 50104
  is: '1'
  says: Chain 50104 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-settles-2741
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 2741
  is: '1'
  says: Chain 2741 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-settles-232
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 232
  is: '1'
  says: Chain 232 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-id-1inch
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x111111111117dc0aa78b770fa6a738034120c302'
  is: '0xf15a45b7fa0532768a43b8ab85406dd8622d362df66bddd8437343884a65f0e6'
  says: The asset id of 1INCH.
  for:
  - notes
- id: escrow-id-aave
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  is: '0xbcb84c2ecd828786f4c886d20557d65775c6f44e594b66268d91e6a843fbd8de'
  says: The asset id of AAVE.
  for:
  - notes
- id: escrow-id-arb
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xb50721bcf8d664c30412cfbc6cf7a15145234ad1'
  is: '0xf9b7f4bbba3d527b00a77af55e97e94aa11a994cac5bf66786377d0989648586'
  says: The asset id of ARB.
  for:
  - notes
- id: escrow-id-bnb
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  is: '0x3fd2a7149dec29534721cecc89e01613067db45093ac3a9e2b27e54c0d10c4d9'
  says: The asset id of BNB.
  for:
  - notes
- id: escrow-id-crv
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xd533a949740bb3306d119cc777fa900ba034cd52'
  is: '0x8b12d4fa4f7b8f43be1a87671f949d88074aaee99a75edc99b0e785315db9d8e'
  says: The asset id of CRV.
  for:
  - notes
- id: escrow-id-dai
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '0x28d79ad6f1eceadaec9fa58f9ab505ada95eecf66d29bc404034e9646efd3a84'
  says: The asset id of DAI.
  for:
  - notes
- id: escrow-id-grt
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xc944e90c64b2c07662a292be6244bdf05cda44a7'
  is: '0x8fa8c3dcaae0848e32fe9518881c7884533793aebff2d06bdb263e1447d1b905'
  says: The asset id of GRT.
  for:
  - notes
- id: escrow-id-ldo
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  is: '0xe9bca956ad4df9b2f70fc91af2abb86ccea808ad67019da7c40e6b44cad3f7c1'
  says: The asset id of LDO.
  for:
  - notes
- id: escrow-id-link
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x514910771af9ca656af840dff83e8264ecf986ca'
  is: '0xc7357b06641cc5c362187d288e23e0338fa823487366bba5d50a8905b192841a'
  says: The asset id of LINK.
  for:
  - notes
- id: escrow-id-lusd
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  is: '0xca4d2589700d528ad7316c573629d41a667c4f852d661d39abf18f8e15b6e0a2'
  says: The asset id of LUSD.
  for:
  - notes
- id: escrow-id-shib
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  is: '0x89a9e2aa8e84159232f9c9d5cf45b151450d6a40b2a0e91fa5416ca8acc01efb'
  says: The asset id of SHIB.
  for:
  - notes
- id: escrow-id-uni
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  is: '0x722544b6bfa1099fcfc55b6c44d01ad4e6960376fd5d37e44145bdaba6a3ccb7'
  says: The asset id of UNI.
  for:
  - notes
- id: escrow-id-usd0
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5'
  is: '0xcd20a46f7f936068fb4e138369b139bf0536af3c880e01315b5a130850fa4772'
  says: The asset id of USD0.
  for:
  - notes
- id: escrow-id-usdc
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  says: The asset id of USDC.
  for:
  - notes
- id: escrow-id-usdt
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  says: The asset id of USDT.
  for:
  - notes
- id: escrow-id-wbtc
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is: '0x42da3783e03694dbfb1491ffc872529ecc3964e8231f87e0a04be359d1451e60'
  says: The asset id of WBTC.
  for:
  - notes
- id: escrow-id-weth
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x80e5f7ee801b3f4eee9850a57443d1fbaeec0ddd2d4777dd1aa1c1f44766afbd'
  says: The asset id of WETH.
  for:
  - notes
- id: escrow-id-cbeth
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  is: '0xed60ca3692166cef7126eb3ea525e2024b79be272853e8c6901b29f4c3b4125d'
  says: The asset id of cbETH.
  for:
  - notes
- id: escrow-id-crvusd
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  is: '0x8b326eb0bc1dd070460818d94e2022b579ba869e9751b321f8e46cff289ab62d'
  says: The asset id of crvUSD.
  for:
  - notes
- id: escrow-id-ezeth
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  is: '0xfff2685ad2a16b3d1a9100db97701dd8c6cb9ba9a2900f3b29262476c5834724'
  says: The asset id of ezETH.
  for:
  - notes
- id: escrow-id-meth
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa'
  is: '0x1ab95074ee94b3816bfd529b272f96631ff2f0677bde7eeea82703cde3e9aef5'
  says: The asset id of mETH.
  for:
  - notes
- id: escrow-id-reth
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xae78736cd615f374d3085123a210448e74fc6393'
  is: '0xbd15221d36dfce929a8f6f8e74436f270b5a1fd59d08e824b26d106fd684bff7'
  says: The asset id of rETH.
  for:
  - notes
- id: escrow-id-sdai
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x83f20f44975d03b1b09e64809b757c47f942beea'
  is: '0x6b344c03672e75e286cfb9226de3595f63f9dee9dd28a225c8bacbf68e1f8119'
  says: The asset id of sDAI.
  for:
  - notes
- id: escrow-id-tbtc
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  is: '0x7558fede484440ed55d6a2c447b6f3ee4b675cb4605052bd0f609fc8fac13e0d'
  says: The asset id of tBTC.
  for:
  - notes
- id: escrow-id-weeth
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  is: '0x874632adc85dc424f6fd356eab194f1fe1f447bdbbf0414b75534257e0b2c775'
  says: The asset id of weETH.
  for:
  - notes
- id: escrow-id-wsteth
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  is: '0x02d11e71607cfc979e8008cd84f86d1fd9065f8b24dd5e18216eca6e3a4f679b'
  says: The asset id of wstETH.
  for:
  - notes
- id: escrow-1inch-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0xf15a45b7fa0532768a43b8ab85406dd8622d362df66bddd8437343884a65f0e6'
  is: '32635386262621384911578'
  says: Chain 324's 1INCH balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-aave-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0xbcb84c2ecd828786f4c886d20557d65775c6f44e594b66268d91e6a843fbd8de'
  is: '32167061181353626164'
  says: Chain 324's AAVE balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-arb-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0xf9b7f4bbba3d527b00a77af55e97e94aa11a994cac5bf66786377d0989648586'
  is: '519176074453641016440'
  says: Chain 324's ARB balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-bnb-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x3fd2a7149dec29534721cecc89e01613067db45093ac3a9e2b27e54c0d10c4d9'
  is: '46828021171649085'
  says: Chain 324's BNB balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-crv-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x8b12d4fa4f7b8f43be1a87671f949d88074aaee99a75edc99b0e785315db9d8e'
  is: '5100000000000000000'
  says: Chain 324's CRV balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-dai-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x28d79ad6f1eceadaec9fa58f9ab505ada95eecf66d29bc404034e9646efd3a84'
  is: '95886137148077103903576'
  says: Chain 324's DAI balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-grt-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x8fa8c3dcaae0848e32fe9518881c7884533793aebff2d06bdb263e1447d1b905'
  is: '131000000000000000000'
  says: Chain 324's GRT balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-ldo-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0xe9bca956ad4df9b2f70fc91af2abb86ccea808ad67019da7c40e6b44cad3f7c1'
  is: '105772140581154888054'
  says: Chain 324's LDO balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-link-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0xc7357b06641cc5c362187d288e23e0338fa823487366bba5d50a8905b192841a'
  is: '142665582070002117307'
  says: Chain 324's LINK balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-lusd-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0xca4d2589700d528ad7316c573629d41a667c4f852d661d39abf18f8e15b6e0a2'
  is: '42278099621753880720540'
  says: Chain 324's LUSD balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-shib-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x89a9e2aa8e84159232f9c9d5cf45b151450d6a40b2a0e91fa5416ca8acc01efb'
  is: '352172966182916464550697092'
  says: Chain 324's SHIB balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-uni-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x722544b6bfa1099fcfc55b6c44d01ad4e6960376fd5d37e44145bdaba6a3ccb7'
  is: '70241223213072466497'
  says: Chain 324's UNI balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdc-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '20378927983849'
  says: Chain 324's USDC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdt-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '2255708207111'
  says: Chain 324's USDT balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-wbtc-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x42da3783e03694dbfb1491ffc872529ecc3964e8231f87e0a04be359d1451e60'
  is: '1681348077'
  says: Chain 324's WBTC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-weth-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x80e5f7ee801b3f4eee9850a57443d1fbaeec0ddd2d4777dd1aa1c1f44766afbd'
  is: '6613529448782439567'
  says: Chain 324's WETH balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-cbeth-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0xed60ca3692166cef7126eb3ea525e2024b79be272853e8c6901b29f4c3b4125d'
  is: '10244891512936283994'
  says: Chain 324's cbETH balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-crvusd-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x8b326eb0bc1dd070460818d94e2022b579ba869e9751b321f8e46cff289ab62d'
  is: '3323285238690118983656'
  says: Chain 324's crvUSD balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-ezeth-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0xfff2685ad2a16b3d1a9100db97701dd8c6cb9ba9a2900f3b29262476c5834724'
  is: '639944048220845643'
  says: Chain 324's ezETH balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-meth-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x1ab95074ee94b3816bfd529b272f96631ff2f0677bde7eeea82703cde3e9aef5'
  is: '201000000000000000'
  says: Chain 324's mETH balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-reth-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0xbd15221d36dfce929a8f6f8e74436f270b5a1fd59d08e824b26d106fd684bff7'
  is: '61280878982588617316'
  says: Chain 324's rETH balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-tbtc-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x7558fede484440ed55d6a2c447b6f3ee4b675cb4605052bd0f609fc8fac13e0d'
  is: '100000000000000000'
  says: Chain 324's tBTC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-weeth-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x874632adc85dc424f6fd356eab194f1fe1f447bdbbf0414b75534257e0b2c775'
  is: '138538629053577905'
  says: Chain 324's weETH balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-wsteth-324
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 324
  - '0x02d11e71607cfc979e8008cd84f86d1fd9065f8b24dd5e18216eca6e3a4f679b'
  is: '91654119892869461'
  says: Chain 324's wstETH balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-eth-50104
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 50104
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '56473849121726525838'
  says: Chain 50104's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-arb-50104
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 50104
  - '0xf9b7f4bbba3d527b00a77af55e97e94aa11a994cac5bf66786377d0989648586'
  is: '71428989907437956522'
  says: Chain 50104's ARB balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-dai-50104
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 50104
  - '0x28d79ad6f1eceadaec9fa58f9ab505ada95eecf66d29bc404034e9646efd3a84'
  is: '6654284771867925218'
  says: Chain 50104's DAI balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-uni-50104
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 50104
  - '0x722544b6bfa1099fcfc55b6c44d01ad4e6960376fd5d37e44145bdaba6a3ccb7'
  is: '168000000000000063'
  says: Chain 50104's UNI balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usd0-50104
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 50104
  - '0xcd20a46f7f936068fb4e138369b139bf0536af3c880e01315b5a130850fa4772'
  is: '100000000000000000'
  says: Chain 50104's USD0 balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdt-50104
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 50104
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '69376816648'
  says: Chain 50104's USDT balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-wbtc-50104
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 50104
  - '0x42da3783e03694dbfb1491ffc872529ecc3964e8231f87e0a04be359d1451e60'
  is: '8387705'
  says: Chain 50104's WBTC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-sdai-50104
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 50104
  - '0x6b344c03672e75e286cfb9226de3595f63f9dee9dd28a225c8bacbf68e1f8119'
  is: '551975925058049853924'
  says: Chain 50104's sDAI balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-weeth-50104
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 50104
  - '0x874632adc85dc424f6fd356eab194f1fe1f447bdbbf0414b75534257e0b2c775'
  is: '6335917895358918229'
  says: Chain 50104's weETH balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-wsteth-50104
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 50104
  - '0x02d11e71607cfc979e8008cd84f86d1fd9065f8b24dd5e18216eca6e3a4f679b'
  is: '11127538251156619645'
  says: Chain 50104's wstETH balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-eth-2741
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2741
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '4722070836699137205530'
  says: Chain 2741's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-usdc-2741
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2741
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '2248000000'
  says: Chain 2741's USDC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdt-2741
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2741
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '40833477'
  says: Chain 2741's USDT balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-wsteth-2741
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2741
  - '0x02d11e71607cfc979e8008cd84f86d1fd9065f8b24dd5e18216eca6e3a4f679b'
  is: '10952911999676887'
  says: Chain 2741's wstETH balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-eth-232
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 232
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '16588870730302565936'
  says: Chain 232's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-usdc-232
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 232
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '44330'
  says: Chain 232's USDC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-vault-1inch
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '32635386262621384911578'
  says: 1INCH the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '32167061181353626164'
  says: AAVE the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-arb
  call: '0xb50721bcf8d664c30412cfbc6cf7a15145234ad1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '590605064361078972962'
  says: ARB the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '46828021171649085'
  says: BNB the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '5100000000000000000'
  says: CRV the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '95895441933693315178794'
  says: DAI the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-grt
  call: '0xc944e90c64b2c07662a292be6244bdf05cda44a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '131000000000000000000'
  says: GRT the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '105772140581154888054'
  says: LDO the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '143666992070002117307'
  says: LINK the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-lusd
  call: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '42278099621753880720540'
  says: LUSD the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '352173069422916464550697092'
  says: SHIB the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '71409323213072466560'
  says: UNI the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-usd0
  call: '0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '100000000000000000'
  says: USD0 the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '22974035074072'
  says: USDC the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '5195322678772'
  says: USDT the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '2117215514'
  says: WBTC the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '6613529548782439567'
  says: WETH the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-cbeth
  call: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '10244891512936283994'
  says: cbETH the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '3323285238690118983656'
  says: crvUSD the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-ezeth
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '639944048220845643'
  says: ezETH the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-meth
  call: '0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '201000000000000000'
  says: mETH the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '61280878982588617316'
  says: rETH the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-sdai
  call: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '551975925058049853924'
  says: sDAI the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-tbtc
  call: '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '100000000000000000'
  says: tBTC the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '6474456524412496134'
  says: weETH the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '11230245283049165993'
  says: wstETH the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-symbol-1inch
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: symbol()(string)
  is: 1INCH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-1inch
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: symbol()(string)
  is: AAVE
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-arb
  call: '0xb50721bcf8d664c30412cfbc6cf7a15145234ad1'
  fn: symbol()(string)
  is: ARB
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-arb
  call: '0xb50721bcf8d664c30412cfbc6cf7a15145234ad1'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: symbol()(string)
  is: BNB
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: symbol()(string)
  is: CRV
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: symbol()(string)
  is: DAI
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-grt
  call: '0xc944e90c64b2c07662a292be6244bdf05cda44a7'
  fn: symbol()(string)
  is: GRT
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-grt
  call: '0xc944e90c64b2c07662a292be6244bdf05cda44a7'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: symbol()(string)
  is: LDO
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: symbol()(string)
  is: LINK
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-lusd
  call: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  fn: symbol()(string)
  is: LUSD
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-lusd
  call: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: symbol()(string)
  is: SHIB
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: symbol()(string)
  is: UNI
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-usd0
  call: '0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5'
  fn: symbol()(string)
  is: USD0
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-usd0
  call: '0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: decimals()(uint8)
  is: 6
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint8)
  is: 6
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: symbol()(string)
  is: WBTC
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-cbeth
  call: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  fn: symbol()(string)
  is: cbETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-cbeth
  call: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: symbol()(string)
  is: crvUSD
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-ezeth
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: symbol()(string)
  is: ezETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-ezeth
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-meth
  call: '0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa'
  fn: symbol()(string)
  is: mETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-meth
  call: '0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: symbol()(string)
  is: rETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-sdai
  call: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  fn: symbol()(string)
  is: sDAI
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-sdai
  call: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-rate-sdai
  call: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  fn: convertToAssets(uint256)(uint256)
  args:
  - 1000000000000000000
  is: '1183115671020992328'
  says: Conversion to DAI used by new_finding.Value.
  for:
  - notes
- id: escrow-symbol-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: symbol()(string)
  is: stETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-tbtc
  call: '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  fn: symbol()(string)
  is: tBTC
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-tbtc
  call: '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: symbol()(string)
  is: weETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: symbol()(string)
  is: wstETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-rate-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: stEthPerToken()(uint256)
  is: '1249459537937607222'
  says: Conversion to stETH used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-1inch-usd-pair
  call: '0xc929ad75b72593967de83e7f7cda0493458261d9'
  fn: description()(string)
  is: 1INCH / USD
  says: Chainlink price pair for the 1INCH / USD conversion.
  for:
  - notes
- id: escrow-feed-1inch-usd-decimals
  call: '0xc929ad75b72593967de83e7f7cda0493458261d9'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-1inch-usd-round
  call: '0xc929ad75b72593967de83e7f7cda0493458261d9'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419116571'
  - '6844000'
  - '1794956789'
  - '1794956807'
  - '36893488147419116571'
  says: Pinned 1INCH / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-aave-usd-pair
  call: '0x547a514d5e3769680ce22b2361c10ea13619e8a9'
  fn: description()(string)
  is: AAVE / USD
  says: Chainlink price pair for the AAVE / USD conversion.
  for:
  - notes
- id: escrow-feed-aave-usd-decimals
  call: '0x547a514d5e3769680ce22b2361c10ea13619e8a9'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-aave-usd-round
  call: '0x547a514d5e3769680ce22b2361c10ea13619e8a9'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '92233720368547785032'
  - '11110476349'
  - '1794966282'
  - '1794966299'
  - '92233720368547785032'
  says: Pinned AAVE / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-arb-usd-pair
  call: '0x31697852a68433dbcc2ff612c516d69e3d9bd08f'
  fn: description()(string)
  is: ARB / USD
  says: Chainlink price pair for the ARB / USD conversion.
  for:
  - notes
- id: escrow-feed-arb-usd-decimals
  call: '0x31697852a68433dbcc2ff612c516d69e3d9bd08f'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-arb-usd-round
  call: '0x31697852a68433dbcc2ff612c516d69e3d9bd08f'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419108403'
  - '13312745'
  - '1794951023'
  - '1794951047'
  - '36893488147419108403'
  says: Pinned ARB / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-bnb-usd-pair
  call: '0x14e613ac84a31f709eadbdf89c6cc390fdc9540a'
  fn: description()(string)
  is: BNB / USD
  says: Chainlink price pair for the BNB / USD conversion.
  for:
  - notes
- id: escrow-feed-bnb-usd-decimals
  call: '0x14e613ac84a31f709eadbdf89c6cc390fdc9540a'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-bnb-usd-round
  call: '0x14e613ac84a31f709eadbdf89c6cc390fdc9540a'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '73786976294838211985'
  - '59173366403'
  - '1794966841'
  - '1794966863'
  - '73786976294838211985'
  says: Pinned BNB / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-btc-usd-pair
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: description()(string)
  is: BTC / USD
  says: Chainlink price pair for the BTC / USD conversion.
  for:
  - notes
- id: escrow-feed-btc-usd-decimals
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-btc-usd-round
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966887512'
  - '6427317869057'
  - '1794967105'
  - '1794967127'
  - '129127208515966887512'
  says: Pinned BTC / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-cbeth-eth-pair
  call: '0xf017fcb346a1885194689ba23eff2fe6fa5c483b'
  fn: description()(string)
  is: CBETH / ETH
  says: Chainlink price pair for the CBETH / ETH conversion.
  for:
  - notes
- id: escrow-feed-cbeth-eth-decimals
  call: '0xf017fcb346a1885194689ba23eff2fe6fa5c483b'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-cbeth-eth-round
  call: '0xf017fcb346a1885194689ba23eff2fe6fa5c483b'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104097'
  - '1144057858517397300'
  - '1794946286'
  - '1794946307'
  - '36893488147419104097'
  says: Pinned CBETH / ETH round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-crv-usd-pair
  call: '0xcd627aa160a6fa45eb793d19ef54f5062f20f33f'
  fn: description()(string)
  is: CRV / USD
  says: Chainlink price pair for the CRV / USD conversion.
  for:
  - notes
- id: escrow-feed-crv-usd-decimals
  call: '0xcd627aa160a6fa45eb793d19ef54f5062f20f33f'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-crv-usd-round
  call: '0xcd627aa160a6fa45eb793d19ef54f5062f20f33f'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419125697'
  - '20583000'
  - '1794967386'
  - '1794967403'
  - '36893488147419125697'
  says: Pinned CRV / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-crvusd-usd-pair
  call: '0xeef0c605546958c1f899b6fb336c20671f9cd49f'
  fn: description()(string)
  is: CRVUSD / USD
  says: Chainlink price pair for the CRVUSD / USD conversion.
  for:
  - notes
- id: escrow-feed-crvusd-usd-decimals
  call: '0xeef0c605546958c1f899b6fb336c20671f9cd49f'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-crvusd-usd-round
  call: '0xeef0c605546958c1f899b6fb336c20671f9cd49f'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104152'
  - '99711000'
  - '1794966107'
  - '1794966119'
  - '36893488147419104152'
  says: Pinned CRVUSD / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-dai-usd-pair
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: description()(string)
  is: DAI / USD
  says: Chainlink price pair for the DAI / USD conversion.
  for:
  - notes
- id: escrow-feed-dai-usd-decimals
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-dai-usd-round
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966880172'
  - '99951300'
  - '1794968604'
  - '1794968627'
  - '129127208515966880172'
  says: Pinned DAI / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-eth-usd-pair
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: description()(string)
  is: ETH / USD
  says: Chainlink price pair for the ETH / USD conversion.
  for:
  - notes
- id: escrow-feed-eth-usd-decimals
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-eth-usd-round
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966897254'
  - '180456000258'
  - '1794966675'
  - '1794966695'
  - '129127208515966897254'
  says: Pinned ETH / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-grt-usd-pair
  call: '0x86cf33a451de9dc61a2862fd94ff4ad4bd65a5d2'
  fn: description()(string)
  is: GRT / USD
  says: Chainlink price pair for the GRT / USD conversion.
  for:
  - notes
- id: escrow-feed-grt-usd-decimals
  call: '0x86cf33a451de9dc61a2862fd94ff4ad4bd65a5d2'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-grt-usd-round
  call: '0x86cf33a451de9dc61a2862fd94ff4ad4bd65a5d2'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419107631'
  - '1739501'
  - '1794964265'
  - '1794964283'
  - '36893488147419107631'
  says: Pinned GRT / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-ldo-eth-pair
  call: '0x4e844125952d32acdf339be976c98e22f6f318db'
  fn: description()(string)
  is: LDO / ETH
  says: Chainlink price pair for the LDO / ETH conversion.
  for:
  - notes
- id: escrow-feed-ldo-eth-decimals
  call: '0x4e844125952d32acdf339be976c98e22f6f318db'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-ldo-eth-round
  call: '0x4e844125952d32acdf339be976c98e22f6f318db'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419106186'
  - '153088236831253'
  - '1794958880'
  - '1794958895'
  - '36893488147419106186'
  says: Pinned LDO / ETH round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-link-usd-pair
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: description()(string)
  is: LINK / USD
  says: Chainlink price pair for the LINK / USD conversion.
  for:
  - notes
- id: escrow-feed-link-usd-decimals
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-link-usd-round
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966897076'
  - '917130000'
  - '1794966495'
  - '1794966515'
  - '129127208515966897076'
  says: Pinned LINK / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-lusd-usd-pair
  call: '0x3d7ae7e594f2f2091ad8798313450130d0aba3a0'
  fn: description()(string)
  is: LUSD / USD
  says: Chainlink price pair for the LUSD / USD conversion.
  for:
  - notes
- id: escrow-feed-lusd-usd-decimals
  call: '0x3d7ae7e594f2f2091ad8798313450130d0aba3a0'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-lusd-usd-round
  call: '0x3d7ae7e594f2f2091ad8798313450130d0aba3a0'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419111037'
  - '100202742'
  - '1794946071'
  - '1794946091'
  - '36893488147419111037'
  says: Pinned LUSD / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-reth-eth-pair
  call: '0x536218f9e9eb48863970252233c8f271f554c2d0'
  fn: description()(string)
  is: RETH / ETH
  says: Chainlink price pair for the RETH / ETH conversion.
  for:
  - notes
- id: escrow-feed-reth-eth-decimals
  call: '0x536218f9e9eb48863970252233c8f271f554c2d0'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-reth-eth-round
  call: '0x536218f9e9eb48863970252233c8f271f554c2d0'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104100'
  - '1175601266904104800'
  - '1794945698'
  - '1794945719'
  - '36893488147419104100'
  says: Pinned RETH / ETH round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-shib-eth-pair
  call: '0x8dd1cd88f43af196ae478e91b9f5e4ac69a97c61'
  fn: description()(string)
  is: SHIB / ETH
  says: Chainlink price pair for the SHIB / ETH conversion.
  for:
  - notes
- id: escrow-feed-shib-eth-decimals
  call: '0x8dd1cd88f43af196ae478e91b9f5e4ac69a97c61'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-shib-eth-round
  call: '0x8dd1cd88f43af196ae478e91b9f5e4ac69a97c61'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419105131'
  - '2110474404'
  - '1794926177'
  - '1794926207'
  - '36893488147419105131'
  says: Pinned SHIB / ETH round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-steth-usd-pair
  call: '0xcfe54b5cd566ab89272946f602d76ea879cab4a8'
  fn: description()(string)
  is: STETH / USD
  says: Chainlink price pair for the STETH / USD conversion.
  for:
  - notes
- id: escrow-feed-steth-usd-decimals
  call: '0xcfe54b5cd566ab89272946f602d76ea879cab4a8'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-steth-usd-round
  call: '0xcfe54b5cd566ab89272946f602d76ea879cab4a8'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419126931'
  - '179587546639'
  - '1794967372'
  - '1794967391'
  - '36893488147419126931'
  says: Pinned STETH / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-tbtc-usd-pair
  call: '0x8350b7de6a6a2c1368e7d4bd968190e13e354297'
  fn: description()(string)
  is: TBTC / USD
  says: Chainlink price pair for the TBTC / USD conversion.
  for:
  - notes
- id: escrow-feed-tbtc-usd-decimals
  call: '0x8350b7de6a6a2c1368e7d4bd968190e13e354297'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-tbtc-usd-round
  call: '0x8350b7de6a6a2c1368e7d4bd968190e13e354297'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104693'
  - '6406042918226'
  - '1794906104'
  - '1794906119'
  - '36893488147419104693'
  says: Pinned TBTC / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-uni-usd-pair
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: description()(string)
  is: UNI / USD
  says: Chainlink price pair for the UNI / USD conversion.
  for:
  - notes
- id: escrow-feed-uni-usd-decimals
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-uni-usd-round
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966889170'
  - '520570000'
  - '1794967223'
  - '1794967235'
  - '129127208515966889170'
  says: Pinned UNI / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-usd0-usd-pair
  call: '0x7e891debd8fa0a4cf6be58ddff5a8ca174febdcb'
  fn: description()(string)
  is: USD0 / USD
  says: Chainlink price pair for the USD0 / USD conversion.
  for:
  - notes
- id: escrow-feed-usd0-usd-decimals
  call: '0x7e891debd8fa0a4cf6be58ddff5a8ca174febdcb'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-usd0-usd-round
  call: '0x7e891debd8fa0a4cf6be58ddff5a8ca174febdcb'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '18446744073709552429'
  - '99914711'
  - '1794946765'
  - '1794946787'
  - '18446744073709552429'
  says: Pinned USD0 / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-usdc-usd-pair
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: description()(string)
  is: USDC / USD
  says: Chainlink price pair for the USDC / USD conversion.
  for:
  - notes
- id: escrow-feed-usdc-usd-decimals
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-usdc-usd-round
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '73786976294838206532'
  - '99974673'
  - '1794952559'
  - '1794952571'
  - '73786976294838206532'
  says: Pinned USDC / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-usdt-usd-pair
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: description()(string)
  is: USDT / USD
  says: Chainlink price pair for the USDT / USD conversion.
  for:
  - notes
- id: escrow-feed-usdt-usd-decimals
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-usdt-usd-round
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '73786976294838206529'
  - '99900870'
  - '1794927229'
  - '1794927251'
  - '73786976294838206529'
  says: Pinned USDT / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-wbtc-btc-pair
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: description()(string)
  is: WBTC / BTC
  says: Chainlink price pair for the WBTC / BTC conversion.
  for:
  - notes
- id: escrow-feed-wbtc-btc-decimals
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-wbtc-btc-round
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104096'
  - '100029337'
  - '1794951442'
  - '1794951467'
  - '36893488147419104096'
  says: Pinned WBTC / BTC round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-ezeth-eth-pair
  call: '0x636a000262f6aa9e1f094abf0ad8f645c44f641c'
  fn: description()(string)
  is: ezETH / ETH
  says: Chainlink price pair for the ezETH / ETH conversion.
  for:
  - notes
- id: escrow-feed-ezeth-eth-decimals
  call: '0x636a000262f6aa9e1f094abf0ad8f645c44f641c'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-ezeth-eth-round
  call: '0x636a000262f6aa9e1f094abf0ad8f645c44f641c'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104127'
  - '1085796760103971000'
  - '1794890860'
  - '1794890879'
  - '36893488147419104127'
  says: Pinned ezETH / ETH round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-meth-eth-pair
  call: '0x5b563107c8666d2142c216114228443b94152362'
  fn: description()(string)
  is: mETH / ETH
  says: Chainlink price pair for the mETH / ETH conversion.
  for:
  - notes
- id: escrow-feed-meth-eth-decimals
  call: '0x5b563107c8666d2142c216114228443b94152362'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-meth-eth-round
  call: '0x5b563107c8666d2142c216114228443b94152362'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104276'
  - '1102387070950420400'
  - '1794960052'
  - '1794960071'
  - '36893488147419104276'
  says: Pinned mETH / ETH round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-weeth-eth-pair
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: description()(string)
  is: weETH / ETH
  says: Chainlink price pair for the weETH / ETH conversion.
  for:
  - notes
- id: escrow-feed-weeth-eth-decimals
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-weeth-eth-round
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104128'
  - '1107647129184816600'
  - '1794890769'
  - '1794890783'
  - '36893488147419104128'
  says: Pinned weETH / ETH round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-nullifier
  call: '0x8829ad80e425c646dab305381ff105169feece56'
  fn: L1_NULLIFIER()(address)
  is: '0xd7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb'
  says: The router's L1Nullifier, the old shared bridge's address.
  for:
  - notes
- id: escrow-era-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x32400084c286cf3e17e7b677ea9583e60a000324'
  is: '0'
  says: Era's diamond holds no ETH.
  for:
  - notes
- id: escrow-router-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8829ad80e425c646dab305381ff105169feece56'
  is: '0'
  says: The asset router holds no ETH.
  for:
  - notes
- id: escrow-nullifier-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb'
  is: '0'
  says: The old shared bridge holds no ETH.
  for:
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review06 (Claude), 2026-11-17 review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-5d5d33b1, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-7): the DualVerifier of four ZK chains (324, 50104, 2741,
    232) ends in a BN254 pairing on a fixed setup; a forged proof from a validator executes a batch whose logs root
    finalizes withdrawals, capped at chain 324''s own 35,429 ETH in the shared vault; the fix is a governance upgrade
    through the chain type manager. Two refuters agree; Claude read the sheet.'
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridgehub enumeration: only chains 324, 50104, 2741, 232 name it via getVerifier, all settle on L1; their tracker chainBalances at repo prices sum to 96,733,130 USD, equal to value.usd"
  claims: "3dee7964ebf3e2367f1bfcd5476585dc09d9e5ef348db2c8f4479cd9905f1d7a"
related: []
---

## What happens

ZKsync chain 324 and three others execute a batch only with a proof this contract approves, checked with BN254 pairings from a trusted setup. A quantum computer could recover the setup's secret, so a false batch from a validator would pass and release chain 324's 35,429 ETH in the shared vault.

## Evidence

- [verify](https://etherscan.io/address/0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711#code) routes each proof to an fflonk or PLONK verifier fixed at deployment; both end in a BN254 pairing check.
- Chain 324's [diamond](https://etherscan.io/address/0x32400084c286cf3e17e7b677ea9583e60a000324) calls this verifier for every batch proof and executed 259 batches in the last 38,999 blocks.
- The chain's verifier was swapped in a protocol upgrade after block 25,000,000; the chain type manager's [owner](https://etherscan.io/address/0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3) can push such upgrades.

## Reviewer notes

### Mechanism

DualVerifier.verify reads _proof[0] and forwards the rest to the immutable FFLONK_VERIFIER 0x870c0a2b (type 0) or PLONK_VERIFIER 0x71ef07eb (type 1). Both end in a staticcall to the BN254 pairing precompile 0x08 against hard-coded G2 setup points. The Era diamond 0x32400084 (chain 324, from Bridgehub 0x303a465b) calls s.verifier.verify in Executor._verifyProof from proveBatchesSharedBridge (onlyValidatorOrPriorityMode); executeBatches needs the batch verified and stores its L2 logs root, against which withdrawals are proven. Withdrawals from the chain go through L1NativeTokenVault._handleBridgeFromChain into L1AssetTracker.handleChainBalanceDecreaseOnL1, which reverts above the chain's recorded balance (35,429.35 ETH for chain 324 at the block; tokens not read). The chain type manager 0xc2ee6b6a (implementation 0x1bd52fdb) is owned by 0xe30dca30; its executeUpgrade (onlyOwner) calls the diamond's Admin.executeUpgrade (onlyChainTypeManager), a diamond cut that can set a new verifier. Between block 25,000,000 and 26,438,999 the chain's verifier changed from 0xcd279bd5 to this address while its protocol version rose.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: unused code: chain 324's diamond and chains 50104, 2741 and 232 return this address from getVerifier at the block, and chain 324 executed 259 batches between blocks 26,400,000 and 26,438,999.
- Ruled out: a proof bypass: proveBatchesSharedBridge always calls _verifyProof, and execution requires the batch to be verified (Executor lines 224 and 283).
- Ruled out: a guess about who can replace the verifier: the chain type manager's owner can execute a diamond cut on the chain, and the verifier was in fact replaced after block 25,000,000; the owner 0xe30dca30 reports security council 0x29d2e773, but its upgrade rules were not read, so the card says only that the owner can push upgrades.
- Ruled out: an attacker without a validator role: batches are proved only by validators (or the permissionless validator in priority mode); a forger also needs that role, which this card does not claim to break.
- Escrow: chains 324, 50104, 2741 and 232 return this address from getVerifier() and settle on Ethereum; vault 0xbed1eb54 charges each withdrawal to its chain's balance in tracker 0x7fd8b995 and reverts above it. Each chain counts at its own chainBalance: 40,224.49 ETH and 26 priced tokens, $96,733,130 at pinned Chainlink prices, all held by the vault. Base tokens and unpriced tokens are left out. Era's ETH is all in the vault; its diamond, router and old shared bridge hold none.
- Ruled out: the old card's 22-chain and USD 127M figures cover other verifiers and the whole vault, and are not repeated here.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued by escrow: its chains' balances in the shared vault, $96,733,130.
