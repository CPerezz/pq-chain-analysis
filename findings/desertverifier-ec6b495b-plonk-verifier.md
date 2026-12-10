---
id: desertverifier-ec6b495b-plonk-verifier
format: 2
title: ZkLighter's exit-hatch verifier accepts forged quantum-made proofs
status: confirmed
severity: MEDIUM
justification: ZkLighter now names this verifier its desert (exit-hatch) check; same exposure and fix as the
  prior address.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xec6b495b02f506fd3027e9235465f3d163c06fdc"
  name: "DesertVerifier"
  project: lighter
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec6b495b02f506fd3027e9235465f3d163c06fdc#code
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
- id: slot5-before
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 5
  at: 26438999
  is: '0x000000000000000000000000975210588389526a3a1def1628e7a4d7abdfd121'
  says: at the study's block slot 5 still named 0x97521058, so ZkLighter's governance has since repointed its desert verifier.
  for:
  - justification
  - action
- id: c1
  source: '0xec6b495b02f506fd3027e9235465f3d163c06fdc'
  file: contracts/DesertVerifier.sol
  line: 904
  has: let l_success := staticcall(gas(), 8, mPtr, 0x180, 0x00, 0x20)
  says: check_pairing_kzg calls the BN254 pairing precompile 0x08 to decide the proof.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xec6b495b02f506fd3027e9235465f3d163c06fdc'
  file: contracts/DesertVerifier.sol
  line: 860
  has: let check_staticcall := staticcall(gas(), 7, folded_evals_commit, 0x60, folded_evals_commit, 0x40)
  says: KZG folding uses the BN254 scalar-multiplication precompile 0x07.
  for:
  - evidence-2
  - what
- id: desert-slot
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 5
  is: '0xec6b495b02f506fd3027e9235465f3d163c06fdc'
  says: ZkLighter now stores this address, not 0x97521058, as its desert (exit-hatch) verifier, in slot 5.
  for:
  - evidence-2
  - notes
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
  source: "0xec6b495b02f506fd3027e9235465f3d163c06fdc"
  file: "contracts/DesertVerifier.sol"
  line: 24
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node: the gnark PLONK check ends in the BN254 pairing (line 904), ZkLighter's slot 5 names this verifier now and named 0x97521058 at the study's block, so governance repoints it. PQ-7 is classical-exposure; MEDIUM fits, as a ZkLighter upgrade replaces the verifier. whose is users (rollup deposits); the open question bears on no claim."
  claims: "5272dfd1e415ce4cf96d264ede7eacd56d7998464476e1d4d9f2fdc585fedff9"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team."
  claims: "dd934b5387294d5cac1445a70ea1c6d4da75037431580428a087e2cb10246035"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: lighter` is now backed by the existing `team` source check (line 24: \"@author zkLighter Team\"), which re-runs ok at the block."
  claims: "2d3041d9e8a9dcd2b3fdd642339c84ce7b835ebcbd72959578b624908deeb418"
related: []
---

## What happens

ZkLighter switched its desert (exit-hatch) verifier slot to this gnark PLONK BN254 verifier. With the setup trapdoor, a quantum attacker forges a proof this check accepts for a false exit.

## Evidence

- [check_pairing_kzg](https://etherscan.io/address/0xec6b495b02f506fd3027e9235465f3d163c06fdc#code) accepts a proof on the result of a BN254 pairing staticcall to precompile 8.
- [ZkLighter's storage](https://etherscan.io/address/0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7#readProxyContract) slot 5 names this address, not the previously carded 0x975210588389526a3a1def1628e7a4d7abdfd121.

## Reviewer notes

### Mechanism

Same gnark PLONK verifier shape as the already-carded desertverifier-97521058: check_pairing_kzg (line 904) runs `staticcall(gas(), 8, mPtr, 0x180, 0x00, 0x20)`; KZG folding (line 860) uses the BN254 scalar-multiplication precompile 0x07. ZkLighter (proxy 0x3b4d794a) at block 26,438,999's snapshot named 0x97521058 in storage slot 5; by this card's block the slot holds this address instead (created at block 26,471,608, inside the task's post-snapshot window), so the earlier card is pinned before the switch. Soundness rests on the BN254 SRS trapdoor staying unknown; a quantum attacker who computes it can forge openings that pass, letting a forged desert-mode exit claim more than a user's balance from what ZkLighter holds.

### Checks

- Team: line 24 of contracts/DesertVerifier.sol in the verified source reads "@author zkLighter Team".
- eth_getCode at block 26,590,000: 7,263 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xec6b495b02f506fd3027e9235465f3d163c06fdc: verified, name DesertVerifier
- Escrow: ZkLighter's holdings at block 26,590,000 (ETH plus every priced token with a positive balance): $485,401,908, the same basis the sibling card (desertverifier-97521058, now superseded for this slot) used.
- Ruled out: this verifier itself holds no funds and has never been called directly.
- Not established: whether the earlier desert verifier 0x97521058 is still reachable by another path; this card covers the address slot 5 names now, and it does not change the rating.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: created at block 26,471,608 (task #465: deployed after the study's snapshot). ZkLighter's desert verifier slot (5) now names this address instead of the previously carded 0x97521058; same escrow basis.
- 2026-12-09: checked by parithosh:01a257b2-5531 (task #670): MEDIUM kept at step 3 (slot 5 was repointed after the study's block, so a ZkLighter upgrade can replace this verifier too); value.whose set to users (rollup deposits); the open question moved to Checks, as it does not bear on the rating.
- 2026-12-09: team lighter confirmed from the verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
