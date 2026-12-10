---
id: fluidvaultt1-b4f3bf2d-oracle-committee-price
format: 2
title: "Fluid's wstETH / USDT vault trusts reports a quantum computer could forge"
status: candidate
severity: MEDIUM
justification: "A forged stETH / ETH report sets the price, letting a borrower take USDT; a governance vote can switch the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  name: "FluidVaultT1"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb4f3bf2d96139563777c0231899ce06ee95cc946#code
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
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 422
  has: "temp_ = IFluidOracle(address(uint160(o_.vaultVariables2 >> 96))).getExchangeRateOperate();"
  says: "a borrow or withdrawal reads the price from the oracle stored in the vault"
  for: [what, evidence-1]
- id: vault-cf
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 455
  has: "revert FluidVaultError(ErrorTypes.VaultT1__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 558
  has: "LIQUIDITY.operate(BORROW_TOKEN, 0, newDebt_, address(0), to_, new bytes(0));"
  says: "the borrowed tokens are paid out of Fluid's Liquidity layer"
  for: [what, notes]
- id: project
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 18
  has: "Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-oracle
  call: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 25637721420809789227648694119616490559825923747286710626288113241446983673616
  says: "the vault's configuration word holds the oracle 0x38ae6fa3 above bit 96"
  for: [what, evidence-2, notes]
- id: vault-auth
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1280
  has: "if (!(VAULT_FACTORY.isGlobalAuth(msg.sender) || VAULT_FACTORY.isVaultAuth(address(this), msg.sender))) {"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: admin-fixed
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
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
- id: oracle-main
  call: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  fn: "FALLBACK_ORACLE2_MAIN_SOURCE()(uint8)"
  is: 1
  says: "the oracle's stETH / ETH source is Chainlink only"
  for: [what, evidence-2]
- id: oracle-path
  source: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  file: "contracts/oracle/implementations/fallbackOracleImpl2.sol"
  line: 56
  has: "exchangeRate_ = _getChainlinkExchangeRate2();"
  says: "with main source 1 the stETH / ETH rate is the Chainlink rate alone"
  for: [what, evidence-2]
- id: oracle-feeds
  call: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  fn: "chainlinkOracleData2()(uint256,address,bool,uint256,address,bool,uint256,address,bool,uint256)"
  is: [999100000000000200000000000, "0x86392dc19c0b719886221c78ab11eb8cf5c52812", false, 999100000000000200000000000, "0x0000000000000000000000000000000000000000", false, 0, "0x0000000000000000000000000000000000000000", false, 0]
  says: "the stETH / ETH side reads the Chainlink STETH / ETH proxy"
  for: [what, evidence-2, notes]
- id: oracle-feeds-uni
  call: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  fn: "chainlinkOracleData()(uint256,address,bool,uint256,address,bool,uint256,address,bool,uint256)"
  is: [1473188222823420378, "0xee9f2375b4bdf6387aa8265dd4fb8f16512a1d46", true, 1473188222823420378, "0x0000000000000000000000000000000000000000", false, 0, "0x0000000000000000000000000000000000000000", false, 0]
  says: "the ETH / USDT check reads the Chainlink USDT / ETH proxy"
  for: [what, evidence-2, notes]
- id: oracle-combine
  source: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  file: "contracts/oracle/oracles/wstETHCLRS2UniV3CheckCLRSOracle.sol"
  line: 59
  has: "(exchangeRate_, ) = _getRateWithFallback2();"
  says: "the oracle starts from the stETH / ETH rate"
  for: [what, notes]
- id: oracle-check
  source: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  file: "contracts/oracle/oracles/uniV3CheckCLRSOracle.sol"
  line: 186
  has: "if (OracleUtils.isRateOutsideDelta(exchangeRate_, checkRate_, _RATE_CHECK_MAX_DELTA_PERCENT)) {"
  says: "the oracle compares the Uniswap rate with the Chainlink rate"
  for: [what, notes]
- id: oracle-cl-wins
  source: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  file: "contracts/oracle/oracles/uniV3CheckCLRSOracle.sol"
  line: 205
  has: "return checkRate_;"
  says: "when they differ by more than the tolerance, the oracle returns the Chainlink rate"
  for: [what, evidence-2]
- id: feed-read2
  source: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  file: "contracts/oracle/implementations/chainlinkOracleImpl2.sol"
  line: 153
  has: "try feed_.latestRoundData() returns (uint80, int256 exchangeRate_, uint256, uint256, uint80) {"
  says: "the stETH / ETH answer is read with no bound or age check"
  for: [what, notes]
- id: feed-read
  source: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  file: "contracts/oracle/implementations/chainlinkOracleImpl.sol"
  line: 150
  has: "try feed_.latestRoundData() returns (uint80, int256 exchangeRate_, uint256, uint256, uint80) {"
  says: "the ETH / USDT answer is read with no bound or age check"
  for: [what, notes]
- id: feed1-desc
  call: "0x86392dc19c0b719886221c78ab11eb8cf5c52812"
  fn: "description()(string)"
  is: "STETH / ETH"
  says: "the proxy names itself STETH / ETH"
  for: [evidence-2, notes]
- id: feed1-agg
  call: "0x86392dc19c0b719886221c78ab11eb8cf5c52812"
  fn: "aggregator()(address)"
  is: "0xc9c8efa84eab332d1950e5ba0a913b090775825c"
  says: "the proxy reads the OCR aggregator 0xc9c8efa8"
  for: [evidence-2]
- id: agg1-sig
  source: "0xc9c8efa84eab332d1950e5ba0a913b090775825c"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2]
- id: feed2-desc
  call: "0xee9f2375b4bdf6387aa8265dd4fb8f16512a1d46"
  fn: "description()(string)"
  is: "USDT / ETH"
  says: "the proxy names itself USDT / ETH"
  for: [evidence-2, notes]
- id: feed2-agg
  call: "0xee9f2375b4bdf6387aa8265dd4fb8f16512a1d46"
  fn: "aggregator()(address)"
  is: "0x0b539d864c16398dcc7353521c62186380de6b56"
  says: "the proxy reads the OCR aggregator 0x0b539d86"
  for: [evidence-2]
- id: agg2-sig
  source: "0x0b539d864c16398dcc7353521c62186380de6b56"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a261a8-afe2-7050-b202-8f890a6550ef"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Fluid's wstETH / USDT vault lends USDT against wstETH at its oracle's price. The oracle multiplies the wstETH rate, a Chainlink stETH / ETH report and an ETH / USDT rate that Chainlink overrides when Uniswap differs by over 3%, all signed with ECDSA. A forged report lets a borrower take USDT.

## Evidence

- The [vault](https://etherscan.io/address/0xb4f3bf2d96139563777c0231899ce06ee95cc946#code) reads its oracle's rate on every borrow and refuses a position only above its collateral factor at that rate.
- The [oracle](https://etherscan.io/address/0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22#code) takes the stETH / ETH rate from the [STETH / ETH](https://etherscan.io/address/0x86392dc19c0b719886221c78ab11eb8cf5c52812#code) Chainlink proxy and the ETH / USDT rate from the [USDT / ETH](https://etherscan.io/address/0xee9f2375b4bdf6387aa8265dd4fb8f16512a1d46#code) proxy when Uniswap disagrees by over 3%.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0xc9c8efa84eab332d1950e5ba0a913b090775825c#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

operate (main.sol line 43) checks a position that borrows or withdraws against the rate from getExchangeRateOperate of the oracle stored in vaultVariables2 (line 422), refuses it above the collateral factor (line 455), and pays the borrow from the Liquidity layer (line 558). The WstETHCLRS2UniV3CheckCLRSOracle 0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22 takes the stETH / ETH rate from Chainlink only (fallbackOracleImpl2 line 56, main source 1), then multiplies it by the wstETH rate and by an ETH / USDT rate from a Uniswap average checked against Chainlink (uniV3CheckCLRSOracle lines 186, 205: Chainlink wins above a 3% gap). The answers are read with latestRoundData and no bound or age check (chainlinkOracleImpl2 line 153, chainlinkOracleImpl line 150). The feeds are the STETH / ETH proxy 0x86392dc19c0b719886221c78ab11eb8cf5c52812 (aggregator 0xc9c8efa84eab332d1950e5ba0a913b090775825c) and the USDT / ETH proxy 0xee9f2375b4bdf6387aa8265dd4fb8f16512a1d46 (aggregator 0x0b539d864c16398dcc7353521c62186380de6b56); each aggregator needs exactly f + 1 signatures (line 665), recovered with ecrecover (line 677). A forged low USDT / ETH answer raises ETH's price, so a small wstETH deposit borrows USDT; a forged high answer lets liquidations take healthy positions.

### Checks

- Value basis held: the vault holds no tokens itself; deposits and loans sit in the Liquidity layer 0x52aa8994. At block 26,600,000 the vault owed about 1.5 million USDT there against a borrow limit of about 9.1 million that expands with use (read from the Liquidity layer's user borrow slot, not a check). A forged price releases up to that limit.
- Who can fix it: an auth of the vault factory calls updateOracle through the vault (lines 1280, 237). Fluid's timelock 0x2386dc45, the Liquidity layer's admin, is a global auth. Rated MEDIUM as a governance vote; the fix needs an oracle no ECDSA-signed report can override.
- Vaults 21, 22, 29 and 30 use FallbackCLRSOracle with main source 1 (Chainlink only); vaults 14 and 15 use WstETHCLRS2UniV3CheckCLRSOracle with Chainlink as the main stETH / ETH source; vault 24 uses UniV3CheckCLRSOracle with Chainlink as the check source. Each is filed on its own.
- eth_getCode at block 26,600,000: 23,759 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0xb4f3bf2d96139563777c0231899ce06ee95cc946: verified, name FluidVaultT1
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Does a Fluid team multisig hold a global or vault auth on the factory? Only the timelock was read; a multisig auth would make the fix one known operator's setting (LOW).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
