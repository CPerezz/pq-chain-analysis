---
id: fluidvaultt1-d312bf76-oracle-committee-price
format: 2
title: "Fluid's tBTC / USDC vault lends on reports a quantum computer could forge"
status: candidate
severity: MEDIUM
justification: "Forged Chainlink reports set the price, letting a borrower take USDC; a governance vote can switch the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xd312bf768de0c9e3709ff707ab4847b197a49160"
  name: "FluidVaultT1"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd312bf768de0c9e3709ff707ab4847b197a49160#code
  proxy_of:
  copies: 1
  family:
  upgradeable: config-only
  admin: "0x2386dc45added673317ef068992f19421b481f4c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Switch the vault's oracle to one that no ECDSA-signed report can override, through a governance vote."
evidence_level: source
checks:
- id: vault-oracle-read
  source: "0xd312bf768de0c9e3709ff707ab4847b197a49160"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 422
  has: "temp_ = IFluidOracle(address(uint160(o_.vaultVariables2 >> 96))).getExchangeRateOperate();"
  says: "a borrow or withdrawal reads the price from the oracle stored in the vault"
  for: [what, evidence-1]
- id: vault-cf
  source: "0xd312bf768de0c9e3709ff707ab4847b197a49160"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 455
  has: "revert FluidVaultError(ErrorTypes.VaultT1__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0xd312bf768de0c9e3709ff707ab4847b197a49160"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 558
  has: "LIQUIDITY.operate(BORROW_TOKEN, 0, newDebt_, address(0), to_, new bytes(0));"
  says: "the borrowed tokens are paid out of Fluid's Liquidity layer"
  for: [what, notes]
- id: project
  source: "0xd312bf768de0c9e3709ff707ab4847b197a49160"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 18
  has: "/// @notice Fluid \"VaultT1\" (Vault Type 1). Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-oracle
  call: "0xd312bf768de0c9e3709ff707ab4847b197a49160"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 61852951223907982801827726269119468060560922843049407251253992836796299355920
  says: "the vault's configuration word holds the oracle 0x88bf879f above bit 96"
  for: [what, evidence-2, notes]
- id: vault-auth
  source: "0xd312bf768de0c9e3709ff707ab4847b197a49160"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1280
  has: "if (!(VAULT_FACTORY.isGlobalAuth(msg.sender) || VAULT_FACTORY.isVaultAuth(address(this), msg.sender))) {"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: admin-fixed
  source: "0xd312bf768de0c9e3709ff707ab4847b197a49160"
  file: "contracts/protocols/vault/vaultT1/coreModule/constantVariables.sol"
  line: 31
  has: "address internal immutable ADMIN_IMPLEMENTATION;"
  says: "the admin module the vault delegates to is fixed in its code; only its settings change"
  for: [upgradeable]
- id: update-oracle
  source: "0x5ddf07980add152d518ae463269e1a97e93ee1a9"
  file: "contracts/protocols/vault/vaultT1/adminModule/main.sol"
  line: 237
  has: "function updateOracle(address newOracle_) public _updateExchangePrice _verifyCaller {"
  says: "the admin module replaces the vault's oracle"
  for: [justification, action, notes, upgradeable]
- id: tl-auth
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isGlobalAuth(address)(bool)"
  args: ["0x2386dc45added673317ef068992f19421b481f4c"]
  is: true
  says: "Fluid's governance timelock 0x2386dc45 is a global auth of the vault factory"
  for: [justification, action, notes, admin]
- id: tl-gov
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000002386dc45added673317ef068992f19421b481f4c"
  says: "the Liquidity proxy's admin is that timelock"
  for: [notes]
- id: oracle-hops
  call: "0x88bf879f2dcb72100c5538a375b535e39eab0864"
  fn: "getOracleHopSources()((address,bool,uint256,uint256,uint8)[])"
  is: 
  - ["0xf4030086522a5beea4988f8ca5b36dbc97bee88c", false, 1000000000, 100, 2]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  says: "the oracle's configured hops, in the order it multiplies them"
  for: [what, evidence-2, notes]
- id: oracle-read-cl
  source: "0x88bf879f2dcb72100c5538a375b535e39eab0864"
  file: "contracts/oracle/oracles/genericOracleBase.sol"
  line: 138
  has: "rate_ = _readChainlinkSource(source_);"
  says: "a Chainlink hop is read through the Chainlink source reader"
  for: [what, evidence-2]
- id: oracle-combine
  source: "0x88bf879f2dcb72100c5538a375b535e39eab0864"
  file: "contracts/oracle/oracles/genericOracleBase.sol"
  line: 162
  has: "rate_ = (curHopsRate_ * rate_) / (10 ** OracleUtils.RATE_OUTPUT_DECIMALS); // combine with current hops rate"
  says: "the hop's answer is multiplied into the rate"
  for: [what, notes]
- id: oracle-operate
  source: "0x88bf879f2dcb72100c5538a375b535e39eab0864"
  file: "contracts/oracle/oracles/genericOracle.sol"
  line: 20
  has: "exchangeRate_ = _getHopsExchangeRate(true);"
  says: "the operate rate is the combined hops"
  for: [what]
- id: feed-read
  source: "0x88bf879f2dcb72100c5538a375b535e39eab0864"
  file: "contracts/oracle/sourceReaders/chainlinkSourceReader.sol"
  line: 8
  has: "try IChainlinkAggregatorV3(feed_).latestRoundData() returns ("
  says: "the Chainlink answer is read with no bound or age check"
  for: [what, notes]
- id: feed1-desc
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "description()(string)"
  is: "BTC / USD"
  says: "the proxy names itself BTC / USD"
  for: [evidence-2, notes]
- id: feed1-agg
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "aggregator()(address)"
  is: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  says: "the proxy reads the OCR aggregator 0x4a3411ac"
  for: [evidence-2]
- id: agg1-sig
  source: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: fx-owner
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "owner()(address)"
  is: "0xb031913cb7ad81b8a4ba412b471c2da69bea410b"
  says: "the vault factory's owner is the VaultFactoryOwner wrapper 0xb031913c"
  for: [notes]
- id: fx-gov-auth
  source: "0xb031913cb7ad81b8a4ba412b471c2da69bea410b"
  file: "ownerWrapper.sol"
  line: 137
  has: "function setGlobalAuth(address globalAuth_, bool allowed_) external onlyGovernance {"
  says: "the wrapper grants factory auths only for governance"
  for: [notes, justification]
- id: fx-gov-spell
  source: "0xb031913cb7ad81b8a4ba412b471c2da69bea410b"
  file: "ownerWrapper.sol"
  line: 152
  has: "function spell(address target_, bytes memory data_) external onlyGovernance returns (bytes memory) {"
  says: "and runs arbitrary calls only for governance"
  for: [notes]
- id: fx-team-global
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isGlobalAuth(address)(bool)"
  args: ["0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "Fluid's team multisig 0x4f6f977a holds no global auth"
  for: [notes, justification]
- id: fx-team-vault
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isVaultAuth(address,address)(bool)"
  args: ["0xd312bf768de0c9e3709ff707ab4847b197a49160", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "nor an auth on this vault"
  for: [notes, justification]
- id: fx-fee-auth
  selector: "0xef363ba369bd2140c5371c973da9542c08ba9f9f"
  fn: "updateOracle(address)"
  absent: true
  says: "the other global auth, FluidVaultFeeRewardsAuth 0xef363ba3, has no oracle switch"
  for: [notes]
- id: ub-slot
  call: "0xd312bf768de0c9e3709ff707ab4847b197a49160"
  data: "0xb7791bf2"
  is: "0x00000000000000000000000052aa899454998be5b000ad077a46bbe360f4e497000000000000000000000000324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d0000000000000000000000005ddf07980add152d518ae463269e1a97e93ee1a9000000000000000000000000bd6c8ee7cb9a13333e043c4d5fcf3ac125f7f89000000000000000000000000018084fba666a33d37592fa2633fd49a74dd93a88000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000582924ca9009d581f85adfa002f9921e51994dd9812d92d5c150a4d4770d546904a8e1248eddf82e10c0adc6c737b6d8da17674abf51801ea5a4549f41c2dfdf210484b522c52c7525eba431fd9d38533fc80ddd9b5ba555ba9f4d439e8f7656de61456ff9b1af6304426f607acc18b8ec6f2fa24704edd847324dd00ece7d6d54"
  says: "the vault's constants name its user borrow slot at the Liquidity layer, 0x61456ff9…"
  for: [notes]
- id: ub-paused-bit
  source: "0xd312bf768de0c9e3709ff707ab4847b197a49160"
  file: "contracts/libraries/liquiditySlotsLink.sol"
  line: 86
  has: "uint256 internal constant BITS_USER_BORROW_IS_PAUSED = 255;"
  says: "bit 255 of a user borrow word is the Liquidity layer's pause flag"
  for: [notes]
- id: ub-word
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0x61456ff9b1af6304426f607acc18b8ec6f2fa24704edd847324dd00ece7d6d54"
  is: "0x00000050000a00ffffff0004d618e29e00000000000028000000000112391001"
  says: "this vault's user borrow word has bit 255 clear and its base and max borrow limit fields encode zero"
  for: [notes]
sources:
- who: "skylenet:T-01a261e4-32ee-770d-bba4-cdab327ffd7d"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Fluid's tBTC / USDC vault lends USDC against tBTC at its oracle's price. The oracle takes the Chainlink BTC / USD report, signed by node keys with ECDSA and read with no bound. A forged report lets a borrower take USDC.

## Evidence

- The [vault](https://etherscan.io/address/0xd312bf768de0c9e3709ff707ab4847b197a49160#code) reads its oracle's rate on every borrow and refuses a position only above its collateral factor at that rate.
- The [oracle](https://etherscan.io/address/0x88bf879f2dcb72100c5538a375b535e39eab0864#code) reads the [BTC / USD](https://etherscan.io/address/0xf4030086522a5beea4988f8ca5b36dbc97bee88c#code) report.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0x4a3411ac2948b33c69666b35cc6d055b27ea84f1#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

The vault's operate path reads the oracle stored in vaultVariables2 (main.sol line 422), refuses a position above the collateral factor at that rate (line 455) and pays the borrow from the Liquidity layer (line 558). The FluidGenericOracle 0x88bf879f2dcb72100c5538a375b535e39eab0864 combines a Chainlink hop on BTC / USD (genericOracleBase line 162); each Chainlink answer is read with latestRoundData and no bound or age check (chainlinkSourceReader line 8). The feeds are BTC / USD 0xf4030086522a5beea4988f8ca5b36dbc97bee88c (aggregator 0x4a3411ac2948b33c69666b35cc6d055b27ea84f1); each aggregator needs exactly f + 1 signatures (line 665), recovered with ecrecover (line 677). A forged report sets that rate: a borrower can take more USDC than the collateral is worth, and an answer the other way lets liquidations take healthy positions.

### Checks

- Value basis held: the vault holds no tokens itself; deposits and loans sit in the Liquidity layer 0x52aa8994. At block 26,600,000 the vault owed about 11 USDC there against a borrow limit of about 0 that expands with use (read from the Liquidity layer's user borrow slot, not a check). A forged price releases up to that limit.
- Who can fix it: an auth of the vault factory calls updateOracle through the vault (lines 1280, 237). Fluid's timelock 0x2386dc45, the Liquidity layer's admin, is a global auth. Rated MEDIUM as a governance vote; the fix needs an oracle no ECDSA-signed report can override.
- No team key can switch the oracle: Fluid's team multisig 0x4f6f977a holds no global auth and no auth on this vault; the other global auth, FluidVaultFeeRewardsAuth 0xef363ba3, has no oracle switch; the factory owner, VaultFactoryOwner 0xb031913c, grants auths and runs spells only for governance.
- Path state: the vault's base and max borrow limit fields at the Liquidity layer encode zero (check ub-word); the state of the oracle-read paths is open (Questions).
- Bounded: nothing else checks the price; the vault's collateral factor is applied to the forged rate itself.
- eth_getCode at block 26,600,000: 23,761 bytes
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0


### Questions

- This vault's borrow limits at the Liquidity layer encode zero. Does the Liquidity layer then refuse every new borrow, which paths that read the oracle still move value for existing debt (a collateral withdrawal, a liquidation), and which function and role can raise the limits? Read the Liquidity layer's limit source before stating live, dormant or closed.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-11: checked by casparschwa (Claude): the open question answered as in #1458 (no team multisig holds an auth that can switch the oracle), MEDIUM kept; the path's state is narrowed to a question.
