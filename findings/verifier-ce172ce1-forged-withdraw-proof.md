---
id: verifier-ce172ce1-forged-withdraw-proof
format: 2
title: Quantum-forged proofs could empty Tornado Cash pools that use this verifier
status: confirmed
severity: CRITICAL
justification: A forged proof takes pooled user deposits, and no pool can replace this verifier or its key.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  name: Verifier
  project: tornado-cash
  code: verified
  code_url: https://etherscan.io/address/0xce172ce1f20ec0b3728c9965470eaf994a03557a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 566018643
  whose: users
  basis: escrow
activity: {}
impact: funds-loss
action: Warn depositors to withdraw their notes before a quantum computer exists; these pools cannot switch to a
  new verifier.
evidence_level: source
checks:
- id: escrow-asset-5
  call: '0xd4b88df4d29f5cedd6857912842cff3b20c8cfa3'
  fn: token()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-5
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd4b88df4d29f5cedd6857912842cff3b20c8cfa3'
  is: '8300007220066588158626'
  says: DAI held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-6
  call: '0xfd8610d20aa15b7b2e3be39b396a1bc3516c7144'
  fn: token()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-6
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfd8610d20aa15b7b2e3be39b396a1bc3516c7144'
  is: '127000001400000000000000'
  says: DAI held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-7
  call: '0x07687e702b410fa43f4cb4af7fa097918ffd2730'
  fn: token()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-7
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x07687e702b410fa43f4cb4af7fa097918ffd2730'
  is: '1060000011636945196677788'
  says: DAI held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-8
  call: '0x23773e65ed146a459791799d01336db287f25334'
  fn: token()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-8
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23773e65ed146a459791799d01336db287f25334'
  is: '6800000012349075985243513'
  says: DAI held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-9
  call: '0x22aaa7720ddd5388a3c0a3333430953c68f1849b'
  fn: token()(address)
  is: '0x5d3a536e4d6dbd6114cc1ead35777bab948e3643'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-9
  call: '0x5d3a536e4d6dbd6114cc1ead35777bab948e3643'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22aaa7720ddd5388a3c0a3333430953c68f1849b'
  is: '1000000000000'
  says: cDAI held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-10
  call: '0x03893a7c7463ae47d46bc7f091665f1893656003'
  fn: token()(address)
  is: '0x5d3a536e4d6dbd6114cc1ead35777bab948e3643'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-10
  call: '0x5d3a536e4d6dbd6114cc1ead35777bab948e3643'
  fn: balanceOf(address)(uint256)
  args:
  - '0x03893a7c7463ae47d46bc7f091665f1893656003'
  is: '0'
  says: cDAI held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-11
  call: '0x2717c5e28cf931547b621a5dddb772ab6a35b701'
  fn: token()(address)
  is: '0x5d3a536e4d6dbd6114cc1ead35777bab948e3643'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-11
  call: '0x5d3a536e4d6dbd6114cc1ead35777bab948e3643'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2717c5e28cf931547b621a5dddb772ab6a35b701'
  is: '100000000000000'
  says: cDAI held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-12
  call: '0xd21be7248e0197ee08e0c20d4a96debdac3d20af'
  fn: token()(address)
  is: '0x5d3a536e4d6dbd6114cc1ead35777bab948e3643'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-12
  call: '0x5d3a536e4d6dbd6114cc1ead35777bab948e3643'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd21be7248e0197ee08e0c20d4a96debdac3d20af'
  is: '0'
  says: cDAI held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-13
  call: '0xd96f2b1c14db8458374d9aca76e26c3d18364307'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-13
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd96f2b1c14db8458374d9aca76e26c3d18364307'
  is: '4600000100'
  says: USDC held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-14
  call: '0x4736dcf1b7a3d580672cce6e7c65cd5cc9cfba9d'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-14
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4736dcf1b7a3d580672cce6e7c65cd5cc9cfba9d'
  is: '26000000100'
  says: USDC held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-15
  call: '0x169ad27a470d064dede56a2d3ff727986b15d52b'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-15
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x169ad27a470d064dede56a2d3ff727986b15d52b'
  is: '10592524116'
  says: USDT held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-16
  call: '0x0836222f2b2b24a3f36f98668ed8f0b38d1a872f'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-16
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0836222f2b2b24a3f36f98668ed8f0b38d1a872f'
  is: '27010015526'
  says: USDT held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-17
  call: '0x178169b423a011fff22b9e3f3abea13414ddd0f1'
  fn: token()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-17
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x178169b423a011fff22b9e3f3abea13414ddd0f1'
  is: '30000000'
  says: WBTC held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-18
  call: '0x610b717796ad172b316836ac95a2ffad065ceab4'
  fn: token()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-18
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x610b717796ad172b316836ac95a2ffad065ceab4'
  is: '300000000'
  says: WBTC held by this pool, in raw token units.
  for:
  - notes
- id: escrow-asset-19
  call: '0xbb93e510bbcd0b7beb5a853875f9ec60275cf498'
  fn: token()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: The pool pays this ERC-20 token.
  for:
  - notes
- id: escrow-balance-19
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb93e510bbcd0b7beb5a853875f9ec60275cf498'
  is: '8000000000'
  says: WBTC held by this pool, in raw token units.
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
- id: escrow-feed-1-pair
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: description()(string)
  is: BTC / USD
  says: Chainlink price pair for the BTC / USD conversion.
  for:
  - notes
- id: escrow-feed-1-decimals
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-1-round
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
- id: escrow-feed-2-pair
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: description()(string)
  is: DAI / USD
  says: Chainlink price pair for the DAI / USD conversion.
  for:
  - notes
- id: escrow-feed-2-decimals
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-2-round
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
- id: escrow-feed-3-pair
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: description()(string)
  is: ETH / USD
  says: Chainlink price pair for the ETH / USD conversion.
  for:
  - notes
- id: escrow-feed-3-decimals
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-3-round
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
- id: escrow-feed-4-pair
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: description()(string)
  is: USDC / USD
  says: Chainlink price pair for the USDC / USD conversion.
  for:
  - notes
- id: escrow-feed-4-decimals
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-4-round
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
- id: escrow-feed-5-pair
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: description()(string)
  is: USDT / USD
  says: Chainlink price pair for the USDT / USD conversion.
  for:
  - notes
- id: escrow-feed-5-decimals
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-5-round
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
- id: escrow-feed-6-pair
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: description()(string)
  is: WBTC / BTC
  says: Chainlink price pair for the WBTC / BTC conversion.
  for:
  - notes
- id: escrow-feed-6-decimals
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-6-round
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
- id: brand
  source: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  file: Verifier.sol
  line: 1
  has: https://tornado.cash Verifier.sol generated by trusted setup ceremony
  says: the verified source names Tornado Cash and its trusted setup ceremony
  for:
  - notes
- id: vk
  source: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  file: Verifier.sol
  lines:
  - 168
  - 181
  has: function verifyingKey() internal pure returns (VerifyingKey memory vk) { vk.alfa1 = Pairing.G1Point(uint256(20692898189092739278193869274495556617788530808486270118371701516666252877969)
  says: 'the verifying key is constants in a pure function: nothing can change it'
  for:
  - evidence-1
  - justification
  - what
- id: pairing
  source: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  file: Verifier.sol
  line: 138
  has: success := staticcall(sub(gas(), 2000), 8,
  says: the proof is checked with the BN254 pairing precompile
  for:
  - evidence-1
  - what
- id: verdict
  source: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  file: Verifier.sol
  lines:
  - 203
  - 224
  has: VerifyingKey memory vk = verifyingKey();
  says: verifyProof checks the Groth16 pairing equation against that fixed key and returns the result
  for:
  - evidence-1
  - what
- id: registry
  call: '0xb20c66c4de72433f3ce747b58b86830c459ca911'
  fn: getAllInstanceAddresses()(address[])
  is:
  - '0x12D66f87A04A9E220743712cE6d9bB1B5616B8Fc'
  - '0x47CE0C6eD5B0Ce3d3A51fdb1C52DC66a7c3c2936'
  - '0x910Cbd523D972eb0a6f4cAe4618aD62622b39DbF'
  - '0xA160cdAB225685dA1d56aa342Ad8841c3b53f291'
  - '0xD4B88Df4D29F5CedD6857912842cff3b20C8Cfa3'
  - '0xFD8610d20aA15b7B2E3Be39B396a1bC3516c7144'
  - '0x07687e702b410Fa43f4cB4Af7FA097918ffD2730'
  - '0x23773E65ed146A459791799d01336DB287f25334'
  - '0x22aaA7720ddd5388A3c0A3333430953C68f1849b'
  - '0x03893a7c7463AE47D46bc7f091665f1893656003'
  - '0x2717c5e28cf931547B621a5dddb772Ab6A35B701'
  - '0xD21be7248e0197Ee08E0c20D4a96DEBdaC3D20Af'
  - '0xd96f2B1c14Db8458374d9Aca76E26c3D18364307'
  - '0x4736dCf1b7A3d580672CcE6E7c65cd5cc9cFBa9D'
  - '0x169AD27A470D064DEDE56a2D3ff727986b15D52B'
  - '0x0836222F2B2B24A3F36f98668Ed8F0B38D1a872f'
  - '0x178169B423a011fff22B9e3F3abeA13414dDD0F1'
  - '0x610B717796ad172B316836AC95a2ffad065CeaB4'
  - '0xbB93e510BbCD0B7beb5A853875f9eC60275CF498'
  says: Tornado's instance registry lists these 19 pools
  for:
  - what
- id: withdraw
  source: '0xa160cdab225685da1d56aa342ad8841c3b53f291'
  file: TornadoCash_eth.sol
  lines:
  - 248
  - 255
  has: require(verifier.verifyProof(_proof, [uint256(_root), uint256(_nullifierHash), uint256(_recipient), uint256(_relayer),
    _fee, _refund]), "Invalid withdraw proof"); nullifierHashes[_nullifierHash] = true; _processWithdraw(_recipient,
    _relayer, _fee, _refund);
  says: withdraw releases a deposit to the recipient the proof names once the verifier accepts it
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: pays
  source: '0xa160cdab225685da1d56aa342ad8841c3b53f291'
  file: TornadoCash_eth.sol
  line: 325
  has: (bool success, ) = _recipient.call.value(denomination - _fee)("");
  says: the ETH pool pays the denomination to the recipient
  for:
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0xa160cdab225685da1d56aa342ad8841c3b53f291'
  file: TornadoCash_eth.sol
  line: 317
  has: require(msg.value == denomination,
  says: the pool's ETH comes from deposits of the denomination
  for:
  - whose
- id: onlyop
  source: '0xa160cdab225685da1d56aa342ad8841c3b53f291'
  file: TornadoCash_eth.sol
  lines:
  - 281
  - 288
  has: function updateVerifier(address _newVerifier) external onlyOperator {
  says: the older pools can change verifier only through their operator
  for:
  - evidence-3
- id: opcheck
  source: '0xa160cdab225685da1d56aa342ad8841c3b53f291'
  file: TornadoCash_eth.sol
  line: 197
  has: require(msg.sender == operator,
  says: onlyOperator requires the caller to be the operator
  for:
  - action
  - evidence-3
  - justification
  - what
- id: den100
  call: '0xa160cdab225685da1d56aa342ad8841c3b53f291'
  fn: denomination()(uint256)
  is: '100000000000000000000'
  says: each deposit in the 100 ETH pool is 100 ETH
  for:
  - evidence-2
- id: v1
  call: '0x12d66f87a04a9e220743712ce6d9bb1b5616b8fc'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x12D66f87A04A9E220743712cE6d9bB1B5616B8Fc uses this verifier
  for:
  - what
- id: op1
  call: '0x12d66f87a04a9e220743712ce6d9bb1b5616b8fc'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: pool 0x12D66f87A04A9E220743712cE6d9bB1B5616B8Fc has the zero address as operator, so nobody can call updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px1
  storage: '0x12d66f87a04a9e220743712ce6d9bb1b5616b8fc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x12D66f87A04A9E220743712cE6d9bB1B5616B8Fc has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v2
  call: '0x47ce0c6ed5b0ce3d3a51fdb1c52dc66a7c3c2936'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x47CE0C6eD5B0Ce3d3A51fdb1C52DC66a7c3c2936 uses this verifier
  for:
  - what
- id: op2
  call: '0x47ce0c6ed5b0ce3d3a51fdb1c52dc66a7c3c2936'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: pool 0x47CE0C6eD5B0Ce3d3A51fdb1C52DC66a7c3c2936 has the zero address as operator, so nobody can call updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px2
  storage: '0x47ce0c6ed5b0ce3d3a51fdb1c52dc66a7c3c2936'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x47CE0C6eD5B0Ce3d3A51fdb1C52DC66a7c3c2936 has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v3
  call: '0x910cbd523d972eb0a6f4cae4618ad62622b39dbf'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x910Cbd523D972eb0a6f4cAe4618aD62622b39DbF uses this verifier
  for:
  - what
- id: op3
  call: '0x910cbd523d972eb0a6f4cae4618ad62622b39dbf'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: pool 0x910Cbd523D972eb0a6f4cAe4618aD62622b39DbF has the zero address as operator, so nobody can call updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px3
  storage: '0x910cbd523d972eb0a6f4cae4618ad62622b39dbf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x910Cbd523D972eb0a6f4cAe4618aD62622b39DbF has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v4
  call: '0xa160cdab225685da1d56aa342ad8841c3b53f291'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0xA160cdAB225685dA1d56aa342Ad8841c3b53f291 uses this verifier
  for:
  - evidence-2
  - what
- id: op4
  call: '0xa160cdab225685da1d56aa342ad8841c3b53f291'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: pool 0xA160cdAB225685dA1d56aa342Ad8841c3b53f291 has the zero address as operator, so nobody can call updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px4
  storage: '0xa160cdab225685da1d56aa342ad8841c3b53f291'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0xA160cdAB225685dA1d56aa342Ad8841c3b53f291 has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v5
  call: '0xd4b88df4d29f5cedd6857912842cff3b20c8cfa3'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0xD4B88Df4D29F5CedD6857912842cff3b20C8Cfa3 uses this verifier
  for:
  - what
- id: op5
  call: '0xd4b88df4d29f5cedd6857912842cff3b20c8cfa3'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: pool 0xD4B88Df4D29F5CedD6857912842cff3b20C8Cfa3 has the zero address as operator, so nobody can call updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px5
  storage: '0xd4b88df4d29f5cedd6857912842cff3b20c8cfa3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0xD4B88Df4D29F5CedD6857912842cff3b20C8Cfa3 has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v6
  call: '0xfd8610d20aa15b7b2e3be39b396a1bc3516c7144'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0xFD8610d20aA15b7B2E3Be39B396a1bC3516c7144 uses this verifier
  for:
  - what
- id: op6
  call: '0xfd8610d20aa15b7b2e3be39b396a1bc3516c7144'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: pool 0xFD8610d20aA15b7B2E3Be39B396a1bC3516c7144 has the zero address as operator, so nobody can call updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px6
  storage: '0xfd8610d20aa15b7b2e3be39b396a1bc3516c7144'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0xFD8610d20aA15b7B2E3Be39B396a1bC3516c7144 has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v7
  call: '0x07687e702b410fa43f4cb4af7fa097918ffd2730'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x07687e702b410Fa43f4cB4Af7FA097918ffD2730 uses this verifier
  for:
  - what
- id: im7
  source: '0x07687e702b410fa43f4cb4af7fa097918ffd2730'
  file: ERC20Tornado.sol
  line: 249
  has: IVerifier public immutable verifier;
  says: pool 0x07687e702b410Fa43f4cB4Af7FA097918ffD2730 fixes its verifier at deployment
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nu7
  selector: '0x07687e702b410fa43f4cb4af7fa097918ffd2730'
  fn: updateVerifier(address)
  absent: true
  says: pool 0x07687e702b410Fa43f4cB4Af7FA097918ffD2730 has no updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px7
  storage: '0x07687e702b410fa43f4cb4af7fa097918ffd2730'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x07687e702b410Fa43f4cB4Af7FA097918ffD2730 has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v8
  call: '0x23773e65ed146a459791799d01336db287f25334'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x23773E65ed146A459791799d01336DB287f25334 uses this verifier
  for:
  - what
- id: im8
  source: '0x23773e65ed146a459791799d01336db287f25334'
  file: ERC20Tornado.sol
  line: 249
  has: IVerifier public immutable verifier;
  says: pool 0x23773E65ed146A459791799d01336DB287f25334 fixes its verifier at deployment
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nu8
  selector: '0x23773e65ed146a459791799d01336db287f25334'
  fn: updateVerifier(address)
  absent: true
  says: pool 0x23773E65ed146A459791799d01336DB287f25334 has no updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px8
  storage: '0x23773e65ed146a459791799d01336db287f25334'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x23773E65ed146A459791799d01336DB287f25334 has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v9
  call: '0x22aaa7720ddd5388a3c0a3333430953c68f1849b'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x22aaA7720ddd5388A3c0A3333430953C68f1849b uses this verifier
  for:
  - what
- id: op9
  call: '0x22aaa7720ddd5388a3c0a3333430953c68f1849b'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: pool 0x22aaA7720ddd5388A3c0A3333430953C68f1849b has the zero address as operator, so nobody can call updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px9
  storage: '0x22aaa7720ddd5388a3c0a3333430953c68f1849b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x22aaA7720ddd5388A3c0A3333430953C68f1849b has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v10
  call: '0x03893a7c7463ae47d46bc7f091665f1893656003'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x03893a7c7463AE47D46bc7f091665f1893656003 uses this verifier
  for:
  - what
- id: im10
  source: '0x03893a7c7463ae47d46bc7f091665f1893656003'
  file: cTornado.sol
  line: 249
  has: IVerifier public immutable verifier;
  says: pool 0x03893a7c7463AE47D46bc7f091665f1893656003 fixes its verifier at deployment
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nu10
  selector: '0x03893a7c7463ae47d46bc7f091665f1893656003'
  fn: updateVerifier(address)
  absent: true
  says: pool 0x03893a7c7463AE47D46bc7f091665f1893656003 has no updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px10
  storage: '0x03893a7c7463ae47d46bc7f091665f1893656003'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x03893a7c7463AE47D46bc7f091665f1893656003 has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v11
  call: '0x2717c5e28cf931547b621a5dddb772ab6a35b701'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x2717c5e28cf931547B621a5dddb772Ab6A35B701 uses this verifier
  for:
  - what
- id: im11
  source: '0x2717c5e28cf931547b621a5dddb772ab6a35b701'
  file: cTornado.sol
  line: 249
  has: IVerifier public immutable verifier;
  says: pool 0x2717c5e28cf931547B621a5dddb772Ab6A35B701 fixes its verifier at deployment
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nu11
  selector: '0x2717c5e28cf931547b621a5dddb772ab6a35b701'
  fn: updateVerifier(address)
  absent: true
  says: pool 0x2717c5e28cf931547B621a5dddb772Ab6A35B701 has no updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px11
  storage: '0x2717c5e28cf931547b621a5dddb772ab6a35b701'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x2717c5e28cf931547B621a5dddb772Ab6A35B701 has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v12
  call: '0xd21be7248e0197ee08e0c20d4a96debdac3d20af'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0xD21be7248e0197Ee08E0c20D4a96DEBdaC3D20Af uses this verifier
  for:
  - what
- id: im12
  source: '0xd21be7248e0197ee08e0c20d4a96debdac3d20af'
  file: cTornado.sol
  line: 249
  has: IVerifier public immutable verifier;
  says: pool 0xD21be7248e0197Ee08E0c20D4a96DEBdaC3D20Af fixes its verifier at deployment
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nu12
  selector: '0xd21be7248e0197ee08e0c20d4a96debdac3d20af'
  fn: updateVerifier(address)
  absent: true
  says: pool 0xD21be7248e0197Ee08E0c20D4a96DEBdaC3D20Af has no updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px12
  storage: '0xd21be7248e0197ee08e0c20d4a96debdac3d20af'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0xD21be7248e0197Ee08E0c20D4a96DEBdaC3D20Af has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v13
  call: '0xd96f2b1c14db8458374d9aca76e26c3d18364307'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0xd96f2B1c14Db8458374d9Aca76E26c3D18364307 uses this verifier
  for:
  - what
- id: op13
  call: '0xd96f2b1c14db8458374d9aca76e26c3d18364307'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: pool 0xd96f2B1c14Db8458374d9Aca76E26c3D18364307 has the zero address as operator, so nobody can call updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px13
  storage: '0xd96f2b1c14db8458374d9aca76e26c3d18364307'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0xd96f2B1c14Db8458374d9Aca76E26c3D18364307 has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v14
  call: '0x4736dcf1b7a3d580672cce6e7c65cd5cc9cfba9d'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x4736dCf1b7A3d580672CcE6E7c65cd5cc9cFBa9D uses this verifier
  for:
  - what
- id: op14
  call: '0x4736dcf1b7a3d580672cce6e7c65cd5cc9cfba9d'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: pool 0x4736dCf1b7A3d580672CcE6E7c65cd5cc9cFBa9D has the zero address as operator, so nobody can call updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px14
  storage: '0x4736dcf1b7a3d580672cce6e7c65cd5cc9cfba9d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x4736dCf1b7A3d580672CcE6E7c65cd5cc9cFBa9D has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v15
  call: '0x169ad27a470d064dede56a2d3ff727986b15d52b'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x169AD27A470D064DEDE56a2D3ff727986b15D52B uses this verifier
  for:
  - what
- id: op15
  call: '0x169ad27a470d064dede56a2d3ff727986b15d52b'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: pool 0x169AD27A470D064DEDE56a2D3ff727986b15D52B has the zero address as operator, so nobody can call updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px15
  storage: '0x169ad27a470d064dede56a2d3ff727986b15d52b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x169AD27A470D064DEDE56a2D3ff727986b15D52B has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v16
  call: '0x0836222f2b2b24a3f36f98668ed8f0b38d1a872f'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x0836222F2B2B24A3F36f98668Ed8F0B38D1a872f uses this verifier
  for:
  - what
- id: op16
  call: '0x0836222f2b2b24a3f36f98668ed8f0b38d1a872f'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: pool 0x0836222F2B2B24A3F36f98668Ed8F0B38D1a872f has the zero address as operator, so nobody can call updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px16
  storage: '0x0836222f2b2b24a3f36f98668ed8f0b38d1a872f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x0836222F2B2B24A3F36f98668Ed8F0B38D1a872f has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v17
  call: '0x178169b423a011fff22b9e3f3abea13414ddd0f1'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x178169B423a011fff22B9e3F3abeA13414dDD0F1 uses this verifier
  for:
  - what
- id: im17
  source: '0x178169b423a011fff22b9e3f3abea13414ddd0f1'
  file: ERC20Tornado.sol
  line: 249
  has: IVerifier public immutable verifier;
  says: pool 0x178169B423a011fff22B9e3F3abeA13414dDD0F1 fixes its verifier at deployment
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nu17
  selector: '0x178169b423a011fff22b9e3f3abea13414ddd0f1'
  fn: updateVerifier(address)
  absent: true
  says: pool 0x178169B423a011fff22B9e3F3abeA13414dDD0F1 has no updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px17
  storage: '0x178169b423a011fff22b9e3f3abea13414ddd0f1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x178169B423a011fff22B9e3F3abeA13414dDD0F1 has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v18
  call: '0x610b717796ad172b316836ac95a2ffad065ceab4'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0x610B717796ad172B316836AC95a2ffad065CeaB4 uses this verifier
  for:
  - what
- id: im18
  source: '0x610b717796ad172b316836ac95a2ffad065ceab4'
  file: ERC20Tornado.sol
  line: 249
  has: IVerifier public immutable verifier;
  says: pool 0x610B717796ad172B316836AC95a2ffad065CeaB4 fixes its verifier at deployment
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nu18
  selector: '0x610b717796ad172b316836ac95a2ffad065ceab4'
  fn: updateVerifier(address)
  absent: true
  says: pool 0x610B717796ad172B316836AC95a2ffad065CeaB4 has no updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px18
  storage: '0x610b717796ad172b316836ac95a2ffad065ceab4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0x610B717796ad172B316836AC95a2ffad065CeaB4 has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v19
  call: '0xbb93e510bbcd0b7beb5a853875f9ec60275cf498'
  fn: verifier()(address)
  is: '0xce172ce1f20ec0b3728c9965470eaf994a03557a'
  says: pool 0xbB93e510BbCD0B7beb5A853875f9eC60275CF498 uses this verifier
  for:
  - what
- id: im19
  source: '0xbb93e510bbcd0b7beb5a853875f9ec60275cf498'
  file: ERC20Tornado.sol
  line: 249
  has: IVerifier public immutable verifier;
  says: pool 0xbB93e510BbCD0B7beb5A853875f9eC60275CF498 fixes its verifier at deployment
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nu19
  selector: '0xbb93e510bbcd0b7beb5a853875f9ec60275cf498'
  fn: updateVerifier(address)
  absent: true
  says: pool 0xbB93e510BbCD0B7beb5A853875f9eC60275CF498 has no updateVerifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: px19
  storage: '0xbb93e510bbcd0b7beb5a853875f9ec60275cf498'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: pool 0xbB93e510BbCD0B7beb5A853875f9eC60275CF498 has no EIP-1967 implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: b1
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x12d66f87a04a9e220743712ce6d9bb1b5616b8fc'
  is: '654200000000000000000'
  says: ETH held by pool 0x12D66f87A04A9E220743712cE6d9bB1B5616B8Fc
  for:
  - notes
  - what
- id: b2
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x47ce0c6ed5b0ce3d3a51fdb1c52dc66a7c3c2936'
  is: '4232000000000000000000'
  says: ETH held by pool 0x47CE0C6eD5B0Ce3d3A51fdb1C52DC66a7c3c2936
  for:
  - notes
  - what
- id: b3
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x910cbd523d972eb0a6f4cae4618ad62622b39dbf'
  is: '23340000000000000000000'
  says: ETH held by pool 0x910Cbd523D972eb0a6f4cAe4618aD62622b39DbF
  for:
  - notes
  - what
- id: b4
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa160cdab225685da1d56aa342ad8841c3b53f291'
  is: '278000000000000000000000'
  says: ETH held by pool 0xA160cdAB225685dA1d56aa342Ad8841c3b53f291
  for:
  - evidence-2
  - notes
  - what
- id: hasher-calls-1eth
  bytecode: '0x47ce0c6ed5b0ce3d3a51fdb1c52dc66a7c3c2936'
  has: '7383584f83f26af4edda9cbe8c730bc87c364b28fe9263f47d33b592604480840193829003018186803b158015610a8b57600080fd5b505af4158015610a9f573d6000803e3d6000fd5b505050506040513d6040811015610ab557600080fd5b508051602090910151909250905060008051602061133083398151915284830891507383584f83f26af4edda9cbe8c730bc87c364b28fe63f47d33b583836040518363ffffffff1660e01b81526004018083815260200182815260200192505050604080518083038186803b158015610b2d57600080fd5b505af4'
  says: Both DELEGATECALLs target the fixed Hasher library, at byte offsets 2702 and 2864.
  for:
  - notes
- id: hasher-calls-10eth
  bytecode: '0x910cbd523d972eb0a6f4cae4618ad62622b39dbf'
  has: '7383584f83f26af4edda9cbe8c730bc87c364b28fe9263f47d33b592604480840193829003018186803b158015610a8b57600080fd5b505af4158015610a9f573d6000803e3d6000fd5b505050506040513d6040811015610ab557600080fd5b508051602090910151909250905060008051602061133083398151915284830891507383584f83f26af4edda9cbe8c730bc87c364b28fe63f47d33b583836040518363ffffffff1660e01b81526004018083815260200182815260200192505050604080518083038186803b158015610b2d57600080fd5b505af4'
  says: Both DELEGATECALLs target the fixed Hasher library, at byte offsets 2702 and 2864.
  for:
  - notes
- id: hasher-calls-100eth
  bytecode: '0xa160cdab225685da1d56aa342ad8841c3b53f291'
  has: '7383584f83f26af4edda9cbe8c730bc87c364b28fe9263f47d33b592604480840193829003018186803b158015610a8b57600080fd5b505af4158015610a9f573d6000803e3d6000fd5b505050506040513d6040811015610ab557600080fd5b508051602090910151909250905060008051602061133083398151915284830891507383584f83f26af4edda9cbe8c730bc87c364b28fe63f47d33b583836040518363ffffffff1660e01b81526004018083815260200182815260200192505050604080518083038186803b158015610b2d57600080fd5b505af4'
  says: Both DELEGATECALLs target the fixed Hasher library, at byte offsets 2702 and 2864.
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
  who: Review03 (registry review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
reviews:
- who: r-ce172ce1, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Kev''s first-study finding, CRITICAL (PQ-7): Tornado Cash''s 19 classic pools pay out on proofs this
    Groth16 verifier accepts, its key fixed in code, and no pool can switch verifier (updateVerifier is operator-only,
    operator gone); a quantum computer that computes the discrete logs behind the verifying key can forge withdrawal
    proofs; the four ETH pools hold 306,226.2 ETH, owned by depositors who cannot all move (2,780 unspent 100 ETH
    notes). Two refuters agree; Claude read the sheet. Waits for the study lead''s sign-off.'
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Value-only review: 19 linked pools, pinned balances and Chainlink rounds establish $566,018,643 escrow; the legacy DELEGATECALL notes error is reported on #299 and awaits the lead."
  claims: "12982b890912ed1712840ac253b75c468a2ab0a3cffb8b715c9e579b5e16ab43"
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks establish $566,018,643 in 19 linked pools; three runtime spans show both fixed-Hasher DELEGATECALLs, preserving the no-upgrade and quantum-proof conclusions."
  claims: "fe53848a91216d60c0525643116755ee321ac9b02783a466d8d17a695c48052e"
related: []
---

## What happens

Tornado Cash's 19 classic pools pay whoever presents a proof this verifier accepts; the four ETH pools hold 306,226.2 ETH. Its key is fixed in the code, and no pool can switch verifier. A quantum computer could derive the setup secret from that key and forge proofs that empty the pools.

## Evidence

- [verifyProof](https://etherscan.io/address/0xce172ce1f20ec0b3728c9965470eaf994a03557a#code) checks a Groth16 proof with a BN254 pairing against a verifying key written into the code.
- In the 100 ETH pool, [withdraw](https://etherscan.io/address/0xa160cdab225685da1d56aa342ad8841c3b53f291#code) pays 100 ETH once this verifier accepts the proof; the pool holds 278,000 ETH.
- The older pools' [operator](https://etherscan.io/address/0xa160cdab225685da1d56aa342ad8841c3b53f291#readContract), who could change verifier, is the zero address; newer pools fix it at deployment.

## Reviewer notes

### Mechanism

Each pool's withdraw (TornadoCash_eth.sol 248-255 in the 100 ETH pool; ERC20Tornado.sol 302-323 in the token pools) checks that the fee is within the denomination, the nullifier hash is unspent and the root is a known recent one, then requires verifier.verifyProof(proof, [root, nullifierHash, recipient, relayer, fee, refund]), marks the nullifier spent and pays the denomination to the recipient. verifyProof (Verifier.sol 187-224) builds vk_x from the hard-coded IC points with precompiles 6 and 7 and runs the pairing check (precompile 8, line 138) against alfa1, beta2, gamma2, delta2, all constants of the pure function verifyingKey (168-181). With the setup trapdoor, which a quantum computer derives from these public points, a proof verifies for any public inputs, so a fresh nullifier hash and any recipient pass; repeated, this drains each pool. The 11 older pools could repoint verifier only via updateVerifier (onlyOperator), and their operator is the zero address; the 8 newer ERC20Tornado/cTornado pools store verifier as immutable and have no updateVerifier. No pool has an EIP-1967 implementation. The 100 ETH pool's 278,000 ETH equals 2,780 unspent 100 ETH deposits, each controlled by its own note holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: unused code: all 19 pools in Tornado's instance registry return this address from verifier() at the block.
- Ruled out: an admin path on the verifier: its only external function is verifyProof; the key is constants in a pure function, no owner, no proxy (tool facts).
- Ruled out: a pool that can repoint: 11 pools have operator() = 0x0 (onlyOperator guards updateVerifier, changeOperator and, in the 0.1 ETH pool, migrateState); 8 pools have an immutable verifier and no updateVerifier selector; EIP-1967 implementation slot empty on all 19.
- Ruled out: proxying in the pools: disassembly shows no DELEGATECALL in 0x23773e (100k DAI) and 0x03893a (cDAI). Each ETH pool has two DELEGATECALLs to the constant Hasher library 0x83584f83f26af4edda9cbe8c730bc87c364b28fe (MiMCSponge), not a replaceable implementation.
- Escrow: pools 12d66f87, 47ce0c6e, 910cbd52, a160cdab, d4b88df4, fd8610d2, 07687e70, 23773e65, 22aaa772, 03893a7c, 2717c5e2, d21be724, d96f2b1c, 4736dcf1, 169ad27a, 0836222f, 178169b4, 610b7177 and bb93e510 return this verifier in v1-v19. Sum their ETH and priced token() balances using new_finding.Value's pinned Chainlink prices; exclude cDAI, absent from tokens.json. The verifier holds none of this value.
- Ruled out: EIP-8151: the verifier makes no ecrecover call; nothing here depends on it.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: corrected the 1/10/100 ETH pools' DELEGATECALL description; the calls use the fixed Hasher library, so the no-upgrade conclusion stands.
