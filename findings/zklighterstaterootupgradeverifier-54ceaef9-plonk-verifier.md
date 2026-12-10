---
id: zklighterstaterootupgradeverifier-54ceaef9-plonk-verifier
format: 2
title: A second ZkLighter state-root verifier accepts forged quantum-made proofs
status: confirmed
severity: MEDIUM
justification: A forged state root would pass this pairing check; the fix needs the same ZkLighter upgrade as
  its other verifiers.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3"
  name: "ZkLighterStateRootUpgradeVerifier"
  project: lighter
  label:
  code: verified
  code_url: https://etherscan.io/address/0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 485401908
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace this pairing-based verifier with a hash-based (STARK/FRI) verifier through a ZkLighter upgrade.
evidence_level: source
checks:
- id: validator-only
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  data: '0x7271277e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000dead1'
  reverts_with: '0xe4e4145d'
  says: only a validator may submit a root; a stranger's call reverts with ZkLighter_Governance_InvalidValidator().
  for:
  - notes
- id: c1
  source: '0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3'
  file: contracts/ZkLighterStateRootUpgradeVerifier.sol
  line: 891
  has: let l_success := staticcall(gas(), 8, mPtr, 0x180, 0x00, 0x20)
  says: the proof check ends in a BN254 pairing staticcall to precompile 0x08.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: live-tx
  tx: '0x32e27cb6fc11031270f7c41cc679f02e5fb48182d67a8508d5a283a1fd9e1375'
  to: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  ok: true
  says: an updateStateRoot call through ZkLighter reached this verifier and succeeded, at block 26,471,953.
  for:
  - evidence-2
  - what
- id: escrow-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '14971449148070000000000'
  says: ETH held by ZkLighter, in wei, at this card's block.
  for: [notes]
- id: escrow-balance-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '59000'
  says: USDT held by ZkLighter, in raw token units.
  for: [notes]
- id: escrow-symbol-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: 'USDT'
  says: The priced token has the symbol required by tools/tokens.json.
  for: [notes]
- id: escrow-decimals-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint8)
  is: '6'
  says: Decimal scale used to value the token balance.
  for: [notes]
- id: escrow-balance-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '456552020956344'
  says: USDC held by ZkLighter, in raw token units.
  for: [notes]
- id: escrow-symbol-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: 'USDC'
  says: The priced token has the symbol required by tools/tokens.json.
  for: [notes]
- id: escrow-decimals-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: decimals()(uint8)
  is: '6'
  says: Decimal scale used to value the token balance.
  for: [notes]
- id: escrow-balance-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '517441074680000000000'
  says: weETH held by ZkLighter, in raw token units.
  for: [notes]
- id: escrow-symbol-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: symbol()(string)
  is: 'weETH'
  says: The priced token has the symbol required by tools/tokens.json.
  for: [notes]
- id: escrow-decimals-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: decimals()(uint8)
  is: '18'
  says: Decimal scale used to value the token balance.
  for: [notes]
- id: escrow-balance-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '11630452632910000000000'
  says: LINK held by ZkLighter, in raw token units.
  for: [notes]
- id: escrow-symbol-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: symbol()(string)
  is: 'LINK'
  says: The priced token has the symbol required by tools/tokens.json.
  for: [notes]
- id: escrow-decimals-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: decimals()(uint8)
  is: '18'
  says: Decimal scale used to value the token balance.
  for: [notes]
- id: escrow-balance-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '31821539480950000000000'
  says: UNI held by ZkLighter, in raw token units.
  for: [notes]
- id: escrow-symbol-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: symbol()(string)
  is: 'UNI'
  says: The priced token has the symbol required by tools/tokens.json.
  for: [notes]
- id: escrow-decimals-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: decimals()(uint8)
  is: '18'
  says: Decimal scale used to value the token balance.
  for: [notes]
- id: escrow-balance-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '717039097510000000000'
  says: AAVE held by ZkLighter, in raw token units.
  for: [notes]
- id: escrow-symbol-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: symbol()(string)
  is: 'AAVE'
  says: The priced token has the symbol required by tools/tokens.json.
  for: [notes]
- id: escrow-decimals-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: decimals()(uint8)
  is: '18'
  says: Decimal scale used to value the token balance.
  for: [notes]
- id: escrow-balance-sky
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '780974932377770000000000'
  says: SKY held by ZkLighter, in raw token units.
  for: [notes]
- id: escrow-symbol-sky
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: symbol()(string)
  is: 'SKY'
  says: The priced token has the symbol required by tools/tokens.json.
  for: [notes]
- id: escrow-decimals-sky
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: decimals()(uint8)
  is: '18'
  says: Decimal scale used to value the token balance.
  for: [notes]
- id: escrow-balance-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '176718937914500000000000'
  says: LDO held by ZkLighter, in raw token units.
  for: [notes]
- id: escrow-symbol-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: symbol()(string)
  is: 'LDO'
  says: The priced token has the symbol required by tools/tokens.json.
  for: [notes]
- id: escrow-decimals-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: decimals()(uint8)
  is: '18'
  says: Decimal scale used to value the token balance.
  for: [notes]
- id: escrow-balance-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '1755899451'
  says: XAUt held by ZkLighter, in raw token units.
  for: [notes]
- id: escrow-symbol-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: symbol()(string)
  is: 'XAUt'
  says: The priced token has the symbol required by tools/tokens.json.
  for: [notes]
- id: escrow-decimals-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: decimals()(uint8)
  is: '6'
  says: Decimal scale used to value the token balance.
  for: [notes]
- id: escrow-feed-1-pair
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: description()(string)
  is: 'ETH / USD'
  says: Chainlink price pair for the ETH / USD conversion.
  for: [notes]
- id: escrow-feed-1-decimals
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: decimals()(uint8)
  is: '8'
  says: Decimal scale of the Chainlink price.
  for: [notes]
- id: escrow-feed-1-round
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966898632'
  - '141218688326'
  - '1796787517'
  - '1796787539'
  - '129127208515966898632'
  says: Chainlink round used by new_finding.Value.
  for: [notes]
- id: escrow-feed-2-pair
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: description()(string)
  is: 'USDT / USD'
  says: Chainlink price pair for the USDT / USD conversion.
  for: [notes]
- id: escrow-feed-2-decimals
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: decimals()(uint8)
  is: '8'
  says: Decimal scale of the Chainlink price.
  for: [notes]
- id: escrow-feed-2-round
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '73786976294838206550'
  - '99939403'
  - '1796742176'
  - '1796742191'
  - '73786976294838206550'
  says: Chainlink round used by new_finding.Value.
  for: [notes]
- id: escrow-feed-3-pair
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: description()(string)
  is: 'USDC / USD'
  says: Chainlink price pair for the USDC / USD conversion.
  for: [notes]
- id: escrow-feed-3-decimals
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: decimals()(uint8)
  is: '8'
  says: Decimal scale of the Chainlink price.
  for: [notes]
- id: escrow-feed-3-round
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '73786976294838206554'
  - '99989000'
  - '1796774703'
  - '1796774723'
  - '73786976294838206554'
  says: Chainlink round used by new_finding.Value.
  for: [notes]
- id: escrow-feed-4-pair
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: description()(string)
  is: 'weETH / ETH'
  says: Chainlink price pair for the weETH / ETH conversion.
  for: [notes]
- id: escrow-feed-4-decimals
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: decimals()(uint8)
  is: '18'
  says: Decimal scale of the Chainlink price.
  for: [notes]
- id: escrow-feed-4-round
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104153'
  - '1108076920204002200'
  - '1796783930'
  - '1796783951'
  - '36893488147419104153'
  says: Chainlink round used by new_finding.Value.
  for: [notes]
- id: escrow-feed-5-pair
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: description()(string)
  is: 'LINK / USD'
  says: Chainlink price pair for the LINK / USD conversion.
  for: [notes]
- id: escrow-feed-5-decimals
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: decimals()(uint8)
  is: '8'
  says: Decimal scale of the Chainlink price.
  for: [notes]
- id: escrow-feed-5-round
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966898454'
  - '713064520'
  - '1796786784'
  - '1796786843'
  - '129127208515966898454'
  says: Chainlink round used by new_finding.Value.
  for: [notes]
- id: escrow-feed-6-pair
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: description()(string)
  is: 'UNI / USD'
  says: Chainlink price pair for the UNI / USD conversion.
  for: [notes]
- id: escrow-feed-6-decimals
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: decimals()(uint8)
  is: '8'
  says: Decimal scale of the Chainlink price.
  for: [notes]
- id: escrow-feed-6-round
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966889976'
  - '379922060'
  - '1796787496'
  - '1796787515'
  - '129127208515966889976'
  says: Chainlink round used by new_finding.Value.
  for: [notes]
- id: escrow-feed-7-pair
  call: '0x547a514d5e3769680ce22b2361c10ea13619e8a9'
  fn: description()(string)
  is: 'AAVE / USD'
  says: Chainlink price pair for the AAVE / USD conversion.
  for: [notes]
- id: escrow-feed-7-decimals
  call: '0x547a514d5e3769680ce22b2361c10ea13619e8a9'
  fn: decimals()(uint8)
  is: '8'
  says: Decimal scale of the Chainlink price.
  for: [notes]
- id: escrow-feed-7-round
  call: '0x547a514d5e3769680ce22b2361c10ea13619e8a9'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '92233720368547785765'
  - '8771694900'
  - '1796784277'
  - '1796784299'
  - '92233720368547785765'
  says: Chainlink round used by new_finding.Value.
  for: [notes]
- id: escrow-feed-8-pair
  call: '0xee10fe5e7aa92dd7b136597449c3d5813cfc5f18'
  fn: description()(string)
  is: 'SKY / USD'
  says: Chainlink price pair for the SKY / USD conversion.
  for: [notes]
- id: escrow-feed-8-decimals
  call: '0xee10fe5e7aa92dd7b136597449c3d5813cfc5f18'
  fn: decimals()(uint8)
  is: '8'
  says: Decimal scale of the Chainlink price.
  for: [notes]
- id: escrow-feed-8-round
  call: '0xee10fe5e7aa92dd7b136597449c3d5813cfc5f18'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '18446744073709555027'
  - '4410284'
  - '1796740832'
  - '1796740847'
  - '18446744073709555027'
  says: Chainlink round used by new_finding.Value.
  for: [notes]
- id: escrow-feed-9-pair
  call: '0x4e844125952d32acdf339be976c98e22f6f318db'
  fn: description()(string)
  is: 'LDO / ETH'
  says: Chainlink price pair for the LDO / ETH conversion.
  for: [notes]
- id: escrow-feed-9-decimals
  call: '0x4e844125952d32acdf339be976c98e22f6f318db'
  fn: decimals()(uint8)
  is: '18'
  says: Decimal scale of the Chainlink price.
  for: [notes]
- id: escrow-feed-9-round
  call: '0x4e844125952d32acdf339be976c98e22f6f318db'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419106230'
  - '135374520000000'
  - '1796713401'
  - '1796713415'
  - '36893488147419106230'
  says: Chainlink round used by new_finding.Value.
  for: [notes]
- id: escrow-feed-10-pair
  call: '0x214ed9da11d2fbe465a6fc601a91e62ebec1a0d6'
  fn: description()(string)
  is: 'XAU / USD'
  says: Chainlink price pair for the XAU / USD conversion.
  for: [notes]
- id: escrow-feed-10-decimals
  call: '0x214ed9da11d2fbe465a6fc601a91e62ebec1a0d6'
  fn: decimals()(uint8)
  is: '8'
  says: Decimal scale of the Chainlink price.
  for: [notes]
- id: escrow-feed-10-round
  call: '0x214ed9da11d2fbe465a6fc601a91e62ebec1a0d6'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '92233720368547769502'
  - '376614500000'
  - '1796785694'
  - '1796785715'
  - '92233720368547769502'
  says: Chainlink round used by new_finding.Value.
  for: [notes]
- id: team
  source: "0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3"
  file: "contracts/interfaces/IZkLighterStateRootUpgradeVerifier.sol"
  line: 6
  has: '@author zkLighter Team'
  says: 'the verified source names the zkLighter team as author'
  for: [notes, project]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node: the pairing check (line 891), the live updateStateRoot call that reached it, and a stranger's call refused with ZkLighter_Governance_InvalidValidator(). PQ-7 is classical-exposure; MEDIUM fits, as a ZkLighter upgrade replaces the verifier; the validator gate is a key a CRQC recovers too, so it does not lower the rating. The open question bears on no claim."
  claims: "bb23795eb575208fff97e8b35bb3f30a4fd9294ef261a8b1b639dd2bcd4164ed"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node: the pairing check (line 891), the live updateStateRoot call that reached it, and a stranger's call refused with ZkLighter_Governance_InvalidValidator(). PQ-7 is classical-exposure; MEDIUM fits, as a ZkLighter upgrade replaces the verifier; the validator gate is a key a CRQC recovers too, so it does not lower the rating. The open question bears on no claim."
  claims: "52adcebe0ce567963f872c95f23938246b4c43c9f3fa64625d3074f443d2e376"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team."
  claims: "56e36047abb8d21cbb8c49f51a84c035e7221de5c5c0ba9c13ceb269184af649"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: lighter` is now backed by the existing `team` source check (line 6: \"@author zkLighter Team\"), which re-runs ok at the block."
  claims: "629e1f96f9da34f9e56b0e117963fe7295e7e3f28b7b6f46cac36e9f194e9091"
related: []
---

## What happens

ZkLighter reaches this second gnark PLONK verifier through a helper wired in its storage to update its state root. A quantum attacker who holds the BN254 setup trapdoor could forge a root this check accepts.

## Evidence

- [Verify](https://etherscan.io/address/0x54ceaef9cd1e5c87827165d39c77e62bbfcca1c3#code) ends in a BN254 pairing staticcall to precompile 8, the same gnark PLONK shape as ZkLighter's other verifiers.
- [A real updateStateRoot call](https://etherscan.io/tx/0x32e27cb6fc11031270f7c41cc679f02e5fb48182d67a8508d5a283a1fd9e1375) through ZkLighter reached this verifier and succeeded.

## Reviewer notes

### Mechanism

A trace of ZkLighter's updateStateRoot call (the referenced tx) shows the proxy reaching this verifier through an internal helper before the call succeeds, at block 26,471,953. The check itself (line 891) is the same gnark PLONK pairing pattern as DesertVerifier and ZkLighterVerifier: a BN254 pairing precompile call decides the proof. Soundness rests on the shared BN254 SRS trapdoor; forging it lets an attacker post a false state root that the rollup then treats as valid, exposing ZkLighter's holdings to whatever that root can release downstream.

### Checks

- Team: line 6 of contracts/interfaces/IZkLighterStateRootUpgradeVerifier.sol in the verified source reads "@author zkLighter Team".
- eth_getCode at block 26,590,000: a verified PLONK verifier (gnark-generated), same shape as the sibling ZkLighter verifiers.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; no DELEGATECALL opcode and no upgrade selector in its own code.
- Escrow: ZkLighter's holdings at block 26,590,000 (ETH plus every priced token with a positive balance): $485,401,908, the same basis the carded DesertVerifier and ZkLighterVerifier cards for this proxy use (not additive across the three).
- Ruled out: this verifier itself holds no funds.
- Only a registered validator may call updateStateRoot (the live call came from the key 0x191ff0ec; a stranger's call reverts InvalidValidator). A validator is a key a quantum computer recovers once it has signed, so the proof check is what stands between a forged root and the rollup.
- Not established: whether this verifier is the rollup's primary state-root check or a migration path beside ZkLighterVerifier (0x701bd48e); both are reachable from ZkLighter's storage, and it does not change the rating.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: created at block 26,471,525 (task #465: deployed after the study's snapshot). Judgment written: wired into ZkLighter's live storage (slot 7, via a helper), a real updateStateRoot call reached it and succeeded; escrow basis matches the proxy's other PQ-7 cards.
- 2026-12-09: checked by parithosh:01a257b2-5531 (task #670): MEDIUM kept at step 3 (a ZkLighter upgrade replaces the verifier); value.whose set to users (rollup deposits); found updateStateRoot to be validator-only and recorded it; the open question moved to Checks, as it does not bear on the rating.
- 2026-12-09: team lighter confirmed from the verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
