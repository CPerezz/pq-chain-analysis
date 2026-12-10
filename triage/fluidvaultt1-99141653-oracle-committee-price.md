---
id: fluidvaultt1-99141653-oracle-committee-price
format: 2
title: "Fluid's ETH / WBTC vault lends on reports a quantum computer could forge"
status: candidate
severity: MEDIUM
justification: "A forged BTC / ETH report sets the price, letting a borrower take WBTC; a governance vote can switch the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x991416539e9da46db233bccbaea38c4f852776d4"
  name: "FluidVaultT1"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0x991416539e9da46db233bccbaea38c4f852776d4#code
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
  source: "0x991416539e9da46db233bccbaea38c4f852776d4"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 422
  has: "temp_ = IFluidOracle(address(uint160(o_.vaultVariables2 >> 96))).getExchangeRateOperate();"
  says: "a borrow or withdrawal reads the price from the oracle stored in the vault"
  for: [what, evidence-1]
- id: vault-cf
  source: "0x991416539e9da46db233bccbaea38c4f852776d4"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 455
  has: "revert FluidVaultError(ErrorTypes.VaultT1__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0x991416539e9da46db233bccbaea38c4f852776d4"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 558
  has: "LIQUIDITY.operate(BORROW_TOKEN, 0, newDebt_, address(0), to_, new bytes(0));"
  says: "the borrowed tokens are paid out of Fluid's Liquidity layer"
  for: [what, notes]
- id: project
  source: "0x991416539e9da46db233bccbaea38c4f852776d4"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 18
  has: "Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-oracle
  call: "0x991416539e9da46db233bccbaea38c4f852776d4"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 45087414062505351329725304506794402274677059307924140966328420525116081841936
  says: "the vault's configuration word holds the oracle 0x63ae926f above bit 96"
  for: [what, evidence-2, notes]
- id: vault-auth
  source: "0x991416539e9da46db233bccbaea38c4f852776d4"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1280
  has: "if (!(VAULT_FACTORY.isGlobalAuth(msg.sender) || VAULT_FACTORY.isVaultAuth(address(this), msg.sender))) {"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: admin-fixed
  source: "0x991416539e9da46db233bccbaea38c4f852776d4"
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
- id: oracle-config
  call: "0x63ae926f97a480b18d58370268672766643f577f"
  fn: "uniV3CheckOracleData()(uint256,uint256,uint256)"
  is: [300, 2, 1]
  says: "the oracle's main source is Uniswap, checked against Chainlink only, with a 3% tolerance"
  for: [what, evidence-2, notes]
- id: oracle-check
  source: "0x63ae926f97a480b18d58370268672766643f577f"
  file: "contracts/oracle/oracles/uniV3CheckCLRSOracle.sol"
  line: 186
  has: "if (OracleUtils.isRateOutsideDelta(exchangeRate_, checkRate_, _RATE_CHECK_MAX_DELTA_PERCENT)) {"
  says: "the oracle compares the Uniswap rate with the Chainlink rate"
  for: [what, notes]
- id: oracle-cl-wins
  source: "0x63ae926f97a480b18d58370268672766643f577f"
  file: "contracts/oracle/oracles/uniV3CheckCLRSOracle.sol"
  line: 205
  has: "return checkRate_;"
  says: "when they differ by more than the tolerance, the oracle returns the Chainlink rate"
  for: [what, evidence-2]
- id: oracle-feeds
  call: "0x63ae926f97a480b18d58370268672766643f577f"
  fn: "chainlinkOracleData()(uint256,address,bool,uint256,address,bool,uint256,address,bool,uint256)"
  is: [3036567692088076, "0xdeb288f737066589598e9214e782fa5a8ed689e8", true, 3037053542918811, "0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23", true, 999840025595904655255159174, "0x0000000000000000000000000000000000000000", false, 0]
  says: "the oracle reads Chainlink's BTC / ETH and WBTC / BTC proxies"
  for: [what, evidence-2, notes]
- id: feed-read
  source: "0x63ae926f97a480b18d58370268672766643f577f"
  file: "contracts/oracle/implementations/chainlinkOracleImpl.sol"
  line: 150
  has: "try feed_.latestRoundData() returns (uint80, int256 exchangeRate_, uint256, uint256, uint80) {"
  says: "the oracle takes the feed's latest answer with no bound or age check"
  for: [what, notes]
- id: feed1-desc
  call: "0xdeb288f737066589598e9214e782fa5a8ed689e8"
  fn: "description()(string)"
  is: "BTC / ETH"
  says: "the proxy names itself BTC / ETH"
  for: [evidence-2, notes]
- id: feed1-agg
  call: "0xdeb288f737066589598e9214e782fa5a8ed689e8"
  fn: "aggregator()(address)"
  is: "0xb0fd105dad6b9b07f36d5f8496712a36114279ad"
  says: "the proxy reads the OCR aggregator 0xb0fd105d"
  for: [evidence-2]
- id: agg1-sig
  source: "0xb0fd105dad6b9b07f36d5f8496712a36114279ad"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2]
- id: feed2-desc
  call: "0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23"
  fn: "description()(string)"
  is: "WBTC / BTC"
  says: "the proxy names itself WBTC / BTC"
  for: [evidence-2, notes]
- id: feed2-agg
  call: "0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23"
  fn: "aggregator()(address)"
  is: "0xa5e3a55cea42b86560a5215094981c300899199d"
  says: "the proxy reads the OCR aggregator 0xa5e3a55c"
  for: [evidence-2]
- id: agg2-sig
  source: "0xa5e3a55cea42b86560a5215094981c300899199d"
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

Fluid's ETH / WBTC vault lends WBTC against ETH at its oracle's price. The oracle checks a Uniswap average against Chainlink's BTC / ETH and WBTC / BTC reports, signed by node keys with ECDSA, and returns Chainlink's price when they differ by over 3%. A forged report lets a borrower take WBTC.

## Evidence

- The [vault](https://etherscan.io/address/0x991416539e9da46db233bccbaea38c4f852776d4#code) reads its oracle's rate on every borrow and refuses a position only above its collateral factor at that rate.
- The [oracle](https://etherscan.io/address/0x63ae926f97a480b18d58370268672766643f577f#code) returns the [BTC / ETH](https://etherscan.io/address/0xdeb288f737066589598e9214e782fa5a8ed689e8#code) and [WBTC / BTC](https://etherscan.io/address/0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23#code) Chainlink rates when Uniswap disagrees by over 3%.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0xb0fd105dad6b9b07f36d5f8496712a36114279ad#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

operate (main.sol line 43) checks a position that borrows or withdraws against the rate from getExchangeRateOperate of the oracle stored in vaultVariables2 (line 422), refuses it above the collateral factor (line 455), and pays the borrow from the Liquidity layer (line 558). The UniV3CheckCLRSOracle 0x63ae926f97a480b18d58370268672766643f577f has rate source 2 (Uniswap TWAP main, Chainlink check) and no fallback source; when the two differ by more than 3% (uniV3CheckCLRSOracle line 186) it returns the Chainlink rate (line 205). The rate is the product of two inverted Chainlink answers (chainlinkOracleImpl lines 150, 153), read with no bound or age check. The feeds are the BTC / ETH proxy 0xdeb288f737066589598e9214e782fa5a8ed689e8 (aggregator 0xb0fd105dad6b9b07f36d5f8496712a36114279ad) and the WBTC / BTC proxy 0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23 (aggregator 0xa5e3a55cea42b86560a5215094981c300899199d); each aggregator needs exactly f + 1 signatures (line 665), recovered with ecrecover (line 677). A forged low BTC / ETH answer raises ETH's price in WBTC, so a small ETH deposit borrows WBTC; a forged high answer lets liquidations take healthy positions.

### Checks

- Value basis held: the vault holds no tokens itself; deposits and loans sit in the Liquidity layer 0x52aa8994. At block 26,600,000 the vault owed about 9 WBTC WBTC there against a borrow limit of about 136 WBTC that expands with use (read from the Liquidity layer's user borrow slot, not a check). A forged price releases up to that limit.
- Who can fix it: an auth of the vault factory calls updateOracle through the vault (lines 1280, 237). Fluid's timelock 0x2386dc45, the Liquidity layer's admin, is a global auth. Rated MEDIUM as a governance vote; the fix needs an oracle no ECDSA-signed report can override.
- Vaults 21, 22, 29 and 30 use FallbackCLRSOracle with main source 1 (Chainlink only); vaults 14 and 15 use WstETHCLRS2UniV3CheckCLRSOracle with Chainlink as the main stETH / ETH source; vault 24 uses UniV3CheckCLRSOracle with Chainlink as the check source. Each is filed on its own.
- eth_getCode at block 26,600,000: 23,759 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x991416539e9da46db233bccbaea38c4f852776d4: verified, name FluidVaultT1
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Does a Fluid team multisig hold a global or vault auth on the factory? Only the timelock was read; a multisig auth would make the fix one known operator's setting (LOW).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
