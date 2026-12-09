---
id: fflonkverifier-12-9b9671db-fflonk-bn254-proof
format: 2
title: Forged proofs for three Agglayer chains could drain the shared bridge
status: confirmed
severity: MEDIUM
justification: A forged proof could release pooled bridge funds; the timelock can move the chains to a new verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b9671db83cfcb4508bf361942488c5ca2b1286d'
  name: FflonkVerifier_12
  project: polygon
  code: verified
  code_url: https://etherscan.io/address/0x9b9671db83cfcb4508bf361942488c5ca2b1286d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 22781686
  whose: users
  basis: escrow
activity: {}
impact: funds-loss
action: Deploy a hash-based verifier, add it as a rollup type and move rollups 8, 13 and 15 onto it through the
  timelock.
evidence_level: source
checks:
- id: pairing
  source: '0x9b9671db83cfcb4508bf361942488c5ca2b1286d'
  file: contracts/verifiers/FflonkVerifier_12.sol
  lines:
  - 2106
  - 2113
  has: let success := staticcall( sub(gas(), 2000), 8, mIn, 384, mIn, 0x20 )
  says: verifyProof's final check is one call to the BN254 pairing precompile 0x08
  for:
  - evidence-1
  - what
- id: curve
  source: '0x9b9671db83cfcb4508bf361942488c5ca2b1286d'
  file: contracts/verifiers/FflonkVerifier_12.sol
  lines:
  - 80
  - 82
  has: uint256 constant q = 21888242871839275222246405745257275088548364400416034343698204186575808495617;
  says: the proof system works over the BN254 scalar field
  for:
  - evidence-1
  - what
- id: vk
  source: '0x9b9671db83cfcb4508bf361942488c5ca2b1286d'
  file: contracts/verifiers/FflonkVerifier_12.sol
  lines:
  - 70
  - 72
  has: // Verifier preprocessed input x·[1]_2 uint256 constant X2x1 =
  says: the setup's public point x·[1]_2 is a constant in the code
  for:
  - evidence-1
- id: rollup-8
  call: '0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'
  fn: rollupIDToRollupDataV2Deserialized(uint32)(address,uint64,address,uint64,bytes32,uint64,uint64,uint64,uint64,uint8,bytes32,bytes32)
  args:
  - 8
  is:
  - '0x78253e2e6120164bd826668a4c96db20f78a94c9'
  - 31415
  - '0x9b9671db83cfcb4508bf361942488c5ca2b1286d'
  - 12
  - '0x800b74cc35bf4a144cf70bc391c77822458509cc0d40d15e8643fc03c513df97'
  - 48194
  - 46689
  - 30379
  - 7
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: rollup 8 (chain 31415) is a state-transition chain verified by this address, with batches sequenced but
    not yet verified
  for:
  - evidence-2
  - justification
  - what
- id: rollup-13
  call: '0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'
  fn: rollupIDToRollupDataV2Deserialized(uint32)(address,uint64,address,uint64,bytes32,uint64,uint64,uint64,uint64,uint8,bytes32,bytes32)
  args:
  - 13
  is:
  - '0x7ff0b5ff6eb8b789456639ac2a02487c338c1789'
  - 752025
  - '0x9b9671db83cfcb4508bf361942488c5ca2b1286d'
  - 12
  - '0x96afdf5da5a1c194a421fbef61c229c9f27dbdf1792c9dcad0578afa596f6101'
  - 32477
  - 32477
  - 0
  - 7
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: rollup 13 (chain 752025) is a state-transition chain verified by this address
  for:
  - evidence-2
  - justification
  - what
- id: rollup-15
  call: '0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'
  fn: rollupIDToRollupDataV2Deserialized(uint32)(address,uint64,address,uint64,bytes32,uint64,uint64,uint64,uint64,uint8,bytes32,bytes32)
  args:
  - 15
  is:
  - '0xb4ceb70e8778a9928fed6ecba1b03706a57b0ce8'
  - 623
  - '0x9b9671db83cfcb4508bf361942488c5ca2b1286d'
  - 12
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1
  - 0
  - 0
  - 7
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: rollup 15 (chain 623) is a state-transition chain verified by this address
  for:
  - evidence-2
  - justification
  - what
- id: manager-impl
  storage: '0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x15caf18ded768e3620e0f656221bf6b400ad2618'
  says: the rollup manager runs implementation 0x15ca…2618, whose source the other manager checks cite
  for:
  - notes
- id: aggregator-gate
  source: '0x15caf18ded768e3620e0f656221bf6b400ad2618'
  file: contracts/AgglayerManager.sol
  lines:
  - 1156
  - 1165
  has: ) external onlyRole(_TRUSTED_AGGREGATOR_ROLE) {
  says: verifyBatchesTrustedAggregator can only be called by the trusted aggregator role
  for:
  - what
- id: verify-call
  source: '0x15caf18ded768e3620e0f656221bf6b400ad2618'
  file: contracts/AgglayerManager.sol
  lines:
  - 1263
  - 1266
  has: '!IVerifierRollup(rollup.verifier).verifyProof(proof, [inputSnark])'
  says: the manager accepts a batch range when the rollup's verifier approves the proof
  for:
  - what
- id: exit-root
  source: '0x15caf18ded768e3620e0f656221bf6b400ad2618'
  file: contracts/AgglayerManager.sol
  lines:
  - 1191
  - 1194
  has: rollup.lastLocalExitRoot = newLocalExitRoot; // Interact with globalExitRootManager globalExitRootManager.updateExitRoot(getRollupExitRoot());
  says: after the proof passes, the submitted exit root is stored and pushed to the global exit root
  for:
  - what
- id: bridge-impl
  storage: '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x66e0120e3c965552a89acc37b03f762624bac5ad'
  says: the bridge runs implementation 0x66e0…c5ad
  for:
  - notes
- id: bridge-manager
  call: '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  fn: polygonRollupManager()(address)
  is: '0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'
  says: the bridge belongs to this rollup manager
  for:
  - evidence-3
  - what
- id: bridge-claim
  source: '0x66e0120e3c965552a89acc37b03f762624bac5ad'
  file: contracts/AgglayerBridge.sol
  lines:
  - 604
  - 616
  has: '(bool success, ) = destinationAddress.call{value: amount}('
  says: once the leaf is verified against an exit root, claimAsset pays the claimed amount to the destination from
    the bridge's own balance
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: bridge-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: 3473930876436718755772
  says: the bridge holds 3,473.9 ETH
  for:
  - evidence-3
- id: escrow-feed-1-pair
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: description()(string)
  is: ETH / USD
  says: Chainlink price pair for the ETH / USD conversion.
  for:
  - notes
- id: escrow-feed-1-decimals
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-1-round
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
- id: escrow-balance-bridge-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '3473930876436718755772'
  says: ETH held by the bridge, in wei.
  for:
  - notes
- id: escrow-symbol-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint8)
  is: 6
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-2-pair
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: description()(string)
  is: USDT / USD
  says: Chainlink price pair for the USDT / USD conversion.
  for:
  - notes
- id: escrow-feed-2-decimals
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-2-round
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
- id: escrow-balance-bridge-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '5754782998960'
  says: USDT held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: decimals()(uint8)
  is: 6
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-3-pair
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: description()(string)
  is: USDC / USD
  says: Chainlink price pair for the USDC / USD conversion.
  for:
  - notes
- id: escrow-feed-3-decimals
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-3-round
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
- id: escrow-balance-bridge-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '4001626129200'
  says: USDC held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-balance-bridge-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '183592895071834029'
  says: WETH held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: symbol()(string)
  is: wstETH
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-symbol-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: symbol()(string)
  is: stETH
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-4-pair
  call: '0xcfe54b5cd566ab89272946f602d76ea879cab4a8'
  fn: description()(string)
  is: STETH / USD
  says: Chainlink price pair for the STETH / USD conversion.
  for:
  - notes
- id: escrow-feed-4-decimals
  call: '0xcfe54b5cd566ab89272946f602d76ea879cab4a8'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-4-round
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
- id: escrow-rate-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: stEthPerToken()(uint256)
  is: '1249459537937607222'
  says: Conversion to stETH used by new_finding.Value.
  for:
  - notes
- id: escrow-balance-bridge-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '12356519575370353626'
  says: wstETH held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: symbol()(string)
  is: WBTC
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: decimals()(uint8)
  is: 8
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-5-pair
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: description()(string)
  is: WBTC / BTC
  says: Chainlink price pair for the WBTC / BTC conversion.
  for:
  - notes
- id: escrow-feed-5-decimals
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-5-round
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
- id: escrow-feed-6-pair
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: description()(string)
  is: BTC / USD
  says: Chainlink price pair for the BTC / USD conversion.
  for:
  - notes
- id: escrow-feed-6-decimals
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-6-round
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
- id: escrow-balance-bridge-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '4411572004'
  says: WBTC held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: symbol()(string)
  is: DAI
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-7-pair
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: description()(string)
  is: DAI / USD
  says: Chainlink price pair for the DAI / USD conversion.
  for:
  - notes
- id: escrow-feed-7-decimals
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-7-round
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
- id: escrow-balance-bridge-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '588785589453387831028188'
  says: DAI held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-usds
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: symbol()(string)
  is: USDS
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-usds
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-8-pair
  call: '0xff30586cd0f29ed462364c7e81375fc0c71219b1'
  fn: description()(string)
  is: USDS / USD
  says: Chainlink price pair for the USDS / USD conversion.
  for:
  - notes
- id: escrow-feed-8-decimals
  call: '0xff30586cd0f29ed462364c7e81375fc0c71219b1'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-8-round
  call: '0xff30586cd0f29ed462364c7e81375fc0c71219b1'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '18446744073709554278'
  - '99998291'
  - '1794959758'
  - '1794959783'
  - '18446744073709554278'
  says: Pinned USDS / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-usds
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '31000000000000000000'
  says: USDS held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: symbol()(string)
  is: weETH
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-9-pair
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: description()(string)
  is: weETH / ETH
  says: Chainlink price pair for the weETH / ETH conversion.
  for:
  - notes
- id: escrow-feed-9-decimals
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-9-round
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
- id: escrow-balance-bridge-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '1634915580840102366852'
  says: weETH held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-sdai
  call: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  fn: symbol()(string)
  is: sDAI
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-sdai
  call: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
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
- id: escrow-balance-bridge-sdai
  call: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '10766172530000000000'
  says: sDAI held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: symbol()(string)
  is: rETH
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-10-pair
  call: '0x536218f9e9eb48863970252233c8f271f554c2d0'
  fn: description()(string)
  is: RETH / ETH
  says: Chainlink price pair for the RETH / ETH conversion.
  for:
  - notes
- id: escrow-feed-10-decimals
  call: '0x536218f9e9eb48863970252233c8f271f554c2d0'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-10-round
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
- id: escrow-balance-bridge-reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '7471384263950033387'
  says: rETH held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-cbeth
  call: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  fn: symbol()(string)
  is: cbETH
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-cbeth
  call: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-11-pair
  call: '0xf017fcb346a1885194689ba23eff2fe6fa5c483b'
  fn: description()(string)
  is: CBETH / ETH
  says: Chainlink price pair for the CBETH / ETH conversion.
  for:
  - notes
- id: escrow-feed-11-decimals
  call: '0xf017fcb346a1885194689ba23eff2fe6fa5c483b'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-11-round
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
- id: escrow-balance-bridge-cbeth
  call: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '11163230000000000'
  says: cbETH held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: symbol()(string)
  is: LINK
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-12-pair
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: description()(string)
  is: LINK / USD
  says: Chainlink price pair for the LINK / USD conversion.
  for:
  - notes
- id: escrow-feed-12-decimals
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-12-round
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
- id: escrow-balance-bridge-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '1907523414790548845495'
  says: LINK held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-usdtb
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: symbol()(string)
  is: USDtb
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-usdtb
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-13-pair
  call: '0x66704dad467a7ca508b3be15865d9b9f3e186c90'
  fn: description()(string)
  is: USDtb / USD
  says: Chainlink price pair for the USDtb / USD conversion.
  for:
  - notes
- id: escrow-feed-13-decimals
  call: '0x66704dad467a7ca508b3be15865d9b9f3e186c90'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-13-round
  call: '0x66704dad467a7ca508b3be15865d9b9f3e186c90'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '18446744073709552247'
  - '99970274'
  - '1794947380'
  - '1794947399'
  - '18446744073709552247'
  says: Pinned USDtb / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-usdtb
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '100000000000000'
  says: USDtb held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-lbtc
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: symbol()(string)
  is: LBTC
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-lbtc
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: decimals()(uint8)
  is: 8
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-14-pair
  call: '0x5c29868c58b6e15e2b962943278969ab6a7d3212'
  fn: description()(string)
  is: LBTC / BTC
  says: Chainlink price pair for the LBTC / BTC conversion.
  for:
  - notes
- id: escrow-feed-14-decimals
  call: '0x5c29868c58b6e15e2b962943278969ab6a7d3212'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-14-round
  call: '0x5c29868c58b6e15e2b962943278969ab6a7d3212'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '18446744073709552497'
  - '100117781'
  - '1794891670'
  - '1794891683'
  - '18446744073709552497'
  says: Pinned LBTC / BTC round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-lbtc
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '1000'
  says: LBTC held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: symbol()(string)
  is: UNI
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-15-pair
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: description()(string)
  is: UNI / USD
  says: Chainlink price pair for the UNI / USD conversion.
  for:
  - notes
- id: escrow-feed-15-decimals
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-15-round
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
- id: escrow-balance-bridge-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '41453609789892904754'
  says: UNI held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: symbol()(string)
  is: AAVE
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-16-pair
  call: '0x547a514d5e3769680ce22b2361c10ea13619e8a9'
  fn: description()(string)
  is: AAVE / USD
  says: Chainlink price pair for the AAVE / USD conversion.
  for:
  - notes
- id: escrow-feed-16-decimals
  call: '0x547a514d5e3769680ce22b2361c10ea13619e8a9'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-16-round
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
- id: escrow-balance-bridge-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '28758260969740796683'
  says: AAVE held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-mkr
  call: '0x9f8f72aa9304c8b593d555f12ef6589cc3a579a2'
  data: '0x95d89b41'
  is: '0x4d4b520000000000000000000000000000000000000000000000000000000000'
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-mkr
  call: '0x9f8f72aa9304c8b593d555f12ef6589cc3a579a2'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-17-pair
  call: '0xec1d1b3b0443256cc3860e24a46f108e699484aa'
  fn: description()(string)
  is: MKR / USD
  says: Chainlink price pair for the MKR / USD conversion.
  for:
  - notes
- id: escrow-feed-17-decimals
  call: '0xec1d1b3b0443256cc3860e24a46f108e699484aa'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-17-round
  call: '0xec1d1b3b0443256cc3860e24a46f108e699484aa'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '55340232221128679095'
  - '120949307120'
  - '1794967340'
  - '1794967355'
  - '55340232221128679095'
  says: Pinned MKR / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-mkr
  call: '0x9f8f72aa9304c8b593d555f12ef6589cc3a579a2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '21827624859801666'
  says: MKR held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-sky
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: symbol()(string)
  is: SKY
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-sky
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-18-pair
  call: '0xee10fe5e7aa92dd7b136597449c3d5813cfc5f18'
  fn: description()(string)
  is: SKY / USD
  says: Chainlink price pair for the SKY / USD conversion.
  for:
  - notes
- id: escrow-feed-18-decimals
  call: '0xee10fe5e7aa92dd7b136597449c3d5813cfc5f18'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-18-round
  call: '0xee10fe5e7aa92dd7b136597449c3d5813cfc5f18'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '18446744073709554777'
  - '5312439'
  - '1794924159'
  - '1794924179'
  - '18446744073709554777'
  says: Pinned SKY / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-sky
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '68379085134296463057'
  says: SKY held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: symbol()(string)
  is: LDO
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-19-pair
  call: '0x4e844125952d32acdf339be976c98e22f6f318db'
  fn: description()(string)
  is: LDO / ETH
  says: Chainlink price pair for the LDO / ETH conversion.
  for:
  - notes
- id: escrow-feed-19-decimals
  call: '0x4e844125952d32acdf339be976c98e22f6f318db'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-19-round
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
- id: escrow-balance-bridge-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '196259378728796565838'
  says: LDO held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: symbol()(string)
  is: SHIB
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-20-pair
  call: '0x8dd1cd88f43af196ae478e91b9f5e4ac69a97c61'
  fn: description()(string)
  is: SHIB / ETH
  says: Chainlink price pair for the SHIB / ETH conversion.
  for:
  - notes
- id: escrow-feed-20-decimals
  call: '0x8dd1cd88f43af196ae478e91b9f5e4ac69a97c61'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-20-round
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
- id: escrow-balance-bridge-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '158000000000000000000000'
  says: SHIB held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: symbol()(string)
  is: CRV
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-21-pair
  call: '0xcd627aa160a6fa45eb793d19ef54f5062f20f33f'
  fn: description()(string)
  is: CRV / USD
  says: Chainlink price pair for the CRV / USD conversion.
  for:
  - notes
- id: escrow-feed-21-decimals
  call: '0xcd627aa160a6fa45eb793d19ef54f5062f20f33f'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-21-round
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
- id: escrow-balance-bridge-crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '4088392541076360238658'
  says: CRV held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: symbol()(string)
  is: crvUSD
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-22-pair
  call: '0xeef0c605546958c1f899b6fb336c20671f9cd49f'
  fn: description()(string)
  is: CRVUSD / USD
  says: Chainlink price pair for the CRVUSD / USD conversion.
  for:
  - notes
- id: escrow-feed-22-decimals
  call: '0xeef0c605546958c1f899b6fb336c20671f9cd49f'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-22-round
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
- id: escrow-balance-bridge-crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '38775541952498743111'
  says: crvUSD held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-frax
  call: '0x853d955acef822db058eb8505911ed77f175b99e'
  fn: symbol()(string)
  is: FRAX
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-frax
  call: '0x853d955acef822db058eb8505911ed77f175b99e'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-23-pair
  call: '0xb9e1e3a9feff48998e45fa90847ed4d467e8bcfd'
  fn: description()(string)
  is: FRAX / USD
  says: Chainlink price pair for the FRAX / USD conversion.
  for:
  - notes
- id: escrow-feed-23-decimals
  call: '0xb9e1e3a9feff48998e45fa90847ed4d467e8bcfd'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-23-round
  call: '0xb9e1e3a9feff48998e45fa90847ed4d467e8bcfd'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419124048'
  - '99064694'
  - '1794969312'
  - '1794969335'
  - '36893488147419124048'
  says: Pinned FRAX / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-frax
  call: '0x853d955acef822db058eb8505911ed77f175b99e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '17783661502741921505'
  says: FRAX held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-lusd
  call: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  fn: symbol()(string)
  is: LUSD
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-lusd
  call: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-24-pair
  call: '0x3d7ae7e594f2f2091ad8798313450130d0aba3a0'
  fn: description()(string)
  is: LUSD / USD
  says: Chainlink price pair for the LUSD / USD conversion.
  for:
  - notes
- id: escrow-feed-24-decimals
  call: '0x3d7ae7e594f2f2091ad8798313450130d0aba3a0'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-24-round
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
- id: escrow-balance-bridge-lusd
  call: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '35007500000000000000'
  says: LUSD held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-tusd
  call: '0x0000000000085d4780b73119b644ae5ecd22b376'
  fn: symbol()(string)
  is: TUSD
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-tusd
  call: '0x0000000000085d4780b73119b644ae5ecd22b376'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-25-pair
  call: '0xec746ecf986e2927abd291a2a1716c940100f8ba'
  fn: description()(string)
  is: TUSD / USD
  says: Chainlink price pair for the TUSD / USD conversion.
  for:
  - notes
- id: escrow-feed-25-decimals
  call: '0xec746ecf986e2927abd291a2a1716c940100f8ba'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-25-round
  call: '0xec746ecf986e2927abd291a2a1716c940100f8ba'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104189'
  - '99873901'
  - '1794906287'
  - '1794906311'
  - '36893488147419104189'
  says: Pinned TUSD / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-tusd
  call: '0x0000000000085d4780b73119b644ae5ecd22b376'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '955734344109000000000'
  says: TUSD held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-usdp
  call: '0x8e870d67f660d95d5be530380d0ec0bd388289e1'
  fn: symbol()(string)
  is: USDP
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-usdp
  call: '0x8e870d67f660d95d5be530380d0ec0bd388289e1'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-26-pair
  call: '0x09023c0da49aaf8fc3fa3adf34c6a7016d38d5e3'
  fn: description()(string)
  is: USDP / USD
  says: Chainlink price pair for the USDP / USD conversion.
  for:
  - notes
- id: escrow-feed-26-decimals
  call: '0x09023c0da49aaf8fc3fa3adf34c6a7016d38d5e3'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-26-round
  call: '0x09023c0da49aaf8fc3fa3adf34c6a7016d38d5e3'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419110690'
  - '99685132'
  - '1794896305'
  - '1794896327'
  - '36893488147419110690'
  says: Pinned USDP / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-usdp
  call: '0x8e870d67f660d95d5be530380d0ec0bd388289e1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '25000000000000000000'
  says: USDP held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-paxg
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: symbol()(string)
  is: PAXG
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-paxg
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-27-pair
  call: '0x9944d86ceb9160af5c5feb251fd671923323f8c3'
  fn: description()(string)
  is: PAXG / USD
  says: Chainlink price pair for the PAXG / USD conversion.
  for:
  - notes
- id: escrow-feed-27-decimals
  call: '0x9944d86ceb9160af5c5feb251fd671923323f8c3'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-27-round
  call: '0x9944d86ceb9160af5c5feb251fd671923323f8c3'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '18446744073709555294'
  - '379326621502'
  - '1794967287'
  - '1794967307'
  - '18446744073709555294'
  says: Pinned PAXG / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-paxg
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '759378350000000000'
  says: PAXG held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: symbol()(string)
  is: XAUt
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: decimals()(uint8)
  is: 6
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-28-pair
  call: '0x214ed9da11d2fbe465a6fc601a91e62ebec1a0d6'
  fn: description()(string)
  is: XAU / USD
  says: Chainlink price pair for the XAU / USD conversion.
  for:
  - notes
- id: escrow-feed-28-decimals
  call: '0x214ed9da11d2fbe465a6fc601a91e62ebec1a0d6'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-28-round
  call: '0x214ed9da11d2fbe465a6fc601a91e62ebec1a0d6'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '92233720368547768984'
  - '380631500000'
  - '1794969049'
  - '1794969071'
  - '92233720368547768984'
  says: Pinned XAU / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '110571'
  says: XAUt held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-comp
  call: '0xc00e94cb662c3520282e6f5717214004a7f26888'
  fn: symbol()(string)
  is: COMP
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-comp
  call: '0xc00e94cb662c3520282e6f5717214004a7f26888'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-29-pair
  call: '0xdbd020caef83efd542f4de03e3cf0c28a4428bd5'
  fn: description()(string)
  is: COMP / USD
  says: Chainlink price pair for the COMP / USD conversion.
  for:
  - notes
- id: escrow-feed-29-decimals
  call: '0xdbd020caef83efd542f4de03e3cf0c28a4428bd5'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-29-round
  call: '0xdbd020caef83efd542f4de03e3cf0c28a4428bd5'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '110680464442257335459'
  - '1810006800'
  - '1794967258'
  - '1794967271'
  - '110680464442257335459'
  says: Pinned COMP / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-comp
  call: '0xc00e94cb662c3520282e6f5717214004a7f26888'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '15425114302933425'
  says: COMP held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-snx
  call: '0xc011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f'
  fn: symbol()(string)
  is: SNX
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-snx
  call: '0xc011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-30-pair
  call: '0xdc3ea94cd0ac27d9a86c180091e7f78c683d3699'
  fn: description()(string)
  is: SNX / USD
  says: Chainlink price pair for the SNX / USD conversion.
  for:
  - notes
- id: escrow-feed-30-decimals
  call: '0xdc3ea94cd0ac27d9a86c180091e7f78c683d3699'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-30-round
  call: '0xdc3ea94cd0ac27d9a86c180091e7f78c683d3699'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '73786976294838226195'
  - '15330837'
  - '1794967643'
  - '1794967667'
  - '73786976294838226195'
  says: Pinned SNX / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-snx
  call: '0xc011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '7840164000000000000'
  says: SNX held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-1inch
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: symbol()(string)
  is: 1INCH
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-1inch
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-31-pair
  call: '0xc929ad75b72593967de83e7f7cda0493458261d9'
  fn: description()(string)
  is: 1INCH / USD
  says: Chainlink price pair for the 1INCH / USD conversion.
  for:
  - notes
- id: escrow-feed-31-decimals
  call: '0xc929ad75b72593967de83e7f7cda0493458261d9'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-31-round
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
- id: escrow-balance-bridge-1inch
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '739210882836171716354'
  says: 1INCH held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-grt
  call: '0xc944e90c64b2c07662a292be6244bdf05cda44a7'
  fn: symbol()(string)
  is: GRT
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-grt
  call: '0xc944e90c64b2c07662a292be6244bdf05cda44a7'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-32-pair
  call: '0x86cf33a451de9dc61a2862fd94ff4ad4bd65a5d2'
  fn: description()(string)
  is: GRT / USD
  says: Chainlink price pair for the GRT / USD conversion.
  for:
  - notes
- id: escrow-feed-32-decimals
  call: '0x86cf33a451de9dc61a2862fd94ff4ad4bd65a5d2'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-32-round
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
- id: escrow-balance-bridge-grt
  call: '0xc944e90c64b2c07662a292be6244bdf05cda44a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '6034698831706386926261'
  says: GRT held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: symbol()(string)
  is: APE
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-33-pair
  call: '0xd10abbc76679a20055e167bb80a24ac851b37056'
  fn: description()(string)
  is: APE / USD
  says: Chainlink price pair for the APE / USD conversion.
  for:
  - notes
- id: escrow-feed-33-decimals
  call: '0xd10abbc76679a20055e167bb80a24ac851b37056'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-33-round
  call: '0xd10abbc76679a20055e167bb80a24ac851b37056'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '55340232221128660633'
  - '8117000'
  - '1794954621'
  - '1794954635'
  - '55340232221128660633'
  says: Pinned APE / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-balance-bridge-ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '647716099974355256644'
  says: APE held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-arb
  call: '0xb50721bcf8d664c30412cfbc6cf7a15145234ad1'
  fn: symbol()(string)
  is: ARB
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-arb
  call: '0xb50721bcf8d664c30412cfbc6cf7a15145234ad1'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-34-pair
  call: '0x31697852a68433dbcc2ff612c516d69e3d9bd08f'
  fn: description()(string)
  is: ARB / USD
  says: Chainlink price pair for the ARB / USD conversion.
  for:
  - notes
- id: escrow-feed-34-decimals
  call: '0x31697852a68433dbcc2ff612c516d69e3d9bd08f'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-34-round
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
- id: escrow-balance-bridge-arb
  call: '0xb50721bcf8d664c30412cfbc6cf7a15145234ad1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '50053832480000000000'
  says: ARB held by the bridge, in raw token units.
  for:
  - notes
- id: escrow-symbol-bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: symbol()(string)
  is: BNB
  says: Token symbol checked by new_finding.Value.
  for:
  - notes
- id: escrow-decimals-bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: decimals()(uint8)
  is: 18
  says: Token decimals used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-35-pair
  call: '0x14e613ac84a31f709eadbdf89c6cc390fdc9540a'
  fn: description()(string)
  is: BNB / USD
  says: Chainlink price pair for the BNB / USD conversion.
  for:
  - notes
- id: escrow-feed-35-decimals
  call: '0x14e613ac84a31f709eadbdf89c6cc390fdc9540a'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-35-round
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
- id: escrow-balance-bridge-bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a3dd3eb832af982ec71669e178424b10dca2ede'
  is: '100000000000'
  says: BNB held by the bridge, in raw token units.
  for:
  - notes
- id: no-cap
  source: '0x66e0120e3c965552a89acc37b03f762624bac5ad'
  file: contracts/AgglayerBridge.sol
  line: 972
  has: _setAndCheckClaimed(leafIndex, sourceBridgeNetwork);
  says: claimAsset's only guard is a merkle proof and a one-time nullifier; no balance or allowance is keyed to
    the origin network.
  for:
  - notes
- id: add-src
  source: '0x15caf18ded768e3620e0f656221bf6b400ad2618'
  file: contracts/AgglayerManager.sol
  lines:
  - 515
  - 523
  has: ) external onlyRole(_ADD_ROLLUP_TYPE_ROLE) {
  says: addNewRollupType registers a rollup type with any verifier address, for ADD_ROLLUP_TYPE_ROLE
  for:
  - action
- id: update-src
  source: '0x15caf18ded768e3620e0f656221bf6b400ad2618'
  file: contracts/AgglayerManager.sol
  lines:
  - 948
  - 953
  has: rollup.verifier = newRollupType.verifier;
  says: updating a rollup to a new type replaces its verifier
  for:
  - action
  - justification
- id: add-role
  call: '0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xac75d24dbb35ea80e25fab167da4dea46c1915260426570db84f184891f5f590'
  - '0xef1462451c30ea7ad8555386226059fe837ca4ef'
  is: true
  says: the timelock holds ADD_ROLLUP_TYPE_ROLE
  for:
  - action
  - justification
- id: update-role
  call: '0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x66156603fe29d13f97c6f3e3dff4ef71919f9aa61c555be0182d954e94221aac'
  - '0xef1462451c30ea7ad8555386226059fe837ca4ef'
  is: true
  says: the timelock holds UPDATE_ROLLUP_ROLE (updateRollup, line 899)
  for:
  - action
  - justification
- id: min-delay
  call: '0xef1462451c30ea7ad8555386226059fe837ca4ef'
  fn: getMinDelay()(uint256)
  is: 259200
  says: the timelock acts after at least three days
  for:
  - action
- id: r-agg-role
  call: '0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x084e94f375e9d647f87f5b2ceffba1e062c70f6009fdbcf80291e803b5c9edd4'
  - '0x20a53dcb196cd2bcc14ece01f358f1c849aa51de'
  is: true
  says: 0x20a5…51de holds TRUSTED_AGGREGATOR_ROLE
  for:
  - what
- id: r-agg-eoa
  code: '0x20a53dcb196cd2bcc14ece01f358f1c849aa51de'
  is: empty
  says: the aggregator is a plain ECDSA account, so a CRQC can also recover its key
  for:
  - what
- id: r-agg-nonce
  nonce: '0x20a53dcb196cd2bcc14ece01f358f1c849aa51de'
  min: 104752
  says: the aggregator has sent transactions, so its public key is on chain
  for:
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review14 (AgglayerManager and AgglayerBridge source, rollup registry and bridge reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-9b9671db, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row (also its author)
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-7): FflonkVerifier_12 (BN254, fixed setup) gates new exit
    roots for three Agglayer rollups (8, 13, 15); with the setup trapdoor and the trusted aggregator''s key (one
    plain ECDSA account, 104,752 txs: Claude''s log read of the role) a false proof passes and the shared bridge
    (3,473.9 ETH and tokens) pays claims against the false root; the timelock (3 days, proposed by a 5-signature
    Safe) can move the rollups to a new verifier type. Claude added the aggregator fact and dropped the question
    after the first refuter; a fresh refuter agrees on the final card. Claude read the sheet.'
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rollups 8,13,15 (StateTransition) name it; claimAsset checks only merkle proof + nullifier (AgglayerBridge 930-972); valuer: bridge 3,473.93 ETH + tokens = 22,781,686 USD"
  claims: "fc654aa0e01e437e46a0999640a9ff74bd841b305cbe8b7c31485707c4d503b8"
related: []
---

## What happens

Polygon's rollup manager accepts new exit roots for three chains when this BN254 fflonk verifier approves the trusted aggregator's proof. With the setup trapdoor and the trusted aggregator's key (a plain ECDSA account) a false proof passes, and the shared bridge pays claims against the false root.

## Evidence

- [verifyProof](https://etherscan.io/address/0x9b9671db83cfcb4508bf361942488c5ca2b1286d#code) ends in one BN254 pairing check against setup keys fixed in the code.
- The [rollup manager](https://etherscan.io/address/0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2#readProxyContract) points chains 31415, 752025 and 623 at this verifier.
- The [bridge](https://etherscan.io/address/0x2a3dd3eb832af982ec71669e178424b10dca2ede) holds 3,473 ETH and pays claims proven against the exit roots the manager posts.

## Reviewer notes

### Mechanism

AgglayerManager (proxy 0x5132…7ab2, implementation 0x15ca…2618) verifyBatchesTrustedAggregator (onlyRole TRUSTED_AGGREGATOR_ROLE, line 1165) calls _verifyAndRewardBatches, which calls IVerifierRollup(rollup.verifier).verifyProof(proof, [inputSnark]) (line 1264); on success it stores newLocalExitRoot (line 1191) and pushes getRollupExitRoot() to the global exit root manager 0x580b…3CFb (line 1194). FflonkVerifier_12.verifyProof is a snarkjs fflonk verifier on BN254 (scalar field q, line 81) whose final step is one call to the pairing precompile 0x08 (lines 2106-2113) against the verification key constants (x·[1]_2, lines 70-78). Rollups 8 (chain 31415), 13 (752025) and 15 (623) use it (rollup types 6 and 7). AgglayerBridge (proxy 0x2a3d…2EDe, implementation 0x66e0…c5ad) claimAsset checks the leaf against a global exit root from that manager (_verifyLeafBridge, lines 580-593) and then pays from its own balance (lines 604-645). Fix path: addNewRollupType (ADD_ROLLUP_TYPE_ROLE, line 523) and updateRollup (UPDATE_ROLLUP_ROLE, line 899) rewrite rollup.verifier (line 952); timelock 0xef14…a4ef holds both roles, minimum delay 259,200 s. This needs a new verifier deployment plus a timelock action: MEDIUM under the quantum-exposure table.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an EIP-8151 effect: the verifier calls only precompiles 6, 7 and 8 (lines 1918-1970, 2106-2113); there is no signature recovery in it.
- Ruled out: an unused address: the manager's rollups 8, 13 and 15 name this address as their verifier at the block.
- Ruled out: a closed path: neither the manager nor the bridge is in emergency state, and rollup 8 has 1,505 batches sequenced but not verified (48,194 vs 46,689), so a proof can still be submitted for it.
- Ruled out: an upgradeable verifier: no EIP-1967 implementation and no upgradeTo in the code; only the manager can repoint chains.
- Escrow: the shared AgglayerBridge (0x2a3d…2EDe) pays every chain's claims from one pool; claimAsset's only
  guard is a merkle proof and a nullifier, no per-network balance (no-cap check), so a false exit root from any
  guarded chain can drain it. ETH and every tokens.json token held, priced via new_finding.Value: $22,781,686.
  Sibling verifier 0x0775…df81 guards the same bridge (same figure); retired 0x455a…35ab stays basis: held.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: re-read as escrow: the shared bridge has no per-chain cap, so a forged proof here could release
  $22,781,686 (ETH and priced tokens) rather than $0; basis changed from held to escrow.
