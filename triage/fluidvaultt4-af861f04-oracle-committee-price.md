---
id: fluidvaultt4-af861f04-oracle-committee-price
format: 2
title: "Fluid's USDC / ETH vault lends on reports a quantum computer could forge"
status: candidate
severity: MEDIUM
justification: "A forged USDC / ETH report moves the price (down 91%, up 5% in a stubbed run); a governance vote can switch the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xaf861f04304216a0ceea709d87556c826109e7f3"
  name: "FluidVaultT4"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaf861f04304216a0ceea709d87556c826109e7f3#code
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
- id: vault-oracle-derive
  source: "0x43a55004029f83f46a2850965502519b2c948c81"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  line: 400
  has: "AddressCalcs.addressCalc(DEPLOYER_CONTRACT, ((o_.vaultVariables2 >> 92) & X30))"
  says: "a borrow reads the price from the oracle derived from the deployer and the vault's 30-bit nonce"
  for: [what, evidence-1, notes]
- id: vault-cf
  source: "0x43a55004029f83f46a2850965502519b2c948c81"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  line: 434
  has: "revert FluidVaultError(ErrorTypes.Vault__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0x43a55004029f83f46a2850965502519b2c948c81"
  file: "contracts/protocols/vault/vaultT4/coreModule/mainOperate.sol"
  line: 59
  has: "BORROW.borrow(uint(newDebtToken0_)"
  says: "the borrowed tokens are paid out of the debt pool"
  for: [what, notes]
- id: project
  source: "0xaf861f04304216a0ceea709d87556c826109e7f3"
  file: "contracts/protocols/vault/vaultT4/coreModule/main.sol"
  line: 7
  has: "Fluid \"VaultT4\" (Vault Type 4). Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-config
  call: "0xaf861f04304216a0ceea709d87556c826109e7f3"
  fn: "constantsView()(address,address,address,address,address,address,address,address,address,address,address,address,uint256,uint256,bytes32,bytes32,bytes32,bytes32)"
  is: ["0x52aa899454998be5b000ad077a46bbe360f4e497", "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d", "0x43a55004029f83f46a2850965502519b2c948c81", "0x644e0b92ef00847184acb0679d2f116d1fa66659", "0xf38478d055020bbc173734dc62d88b749eb99b59", "0x4ec7b668baf70d4a4b0fc7941a7708a07b6d45be", "0x2886a01a0645390872a9eb99dae1283664b0c524", "0x2886a01a0645390872a9eb99dae1283664b0c524", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee", 62, 40000, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x4c1773669a805d69f15e8f0158ecf3c5a60f0b6c7d3f9a70f0394513020b8ee2", "0x6008dfbf76381f956d4d997b8697dac2d89733adff4319f3a2a71a163404ac63"]
  says: "the vault's deployer is FluidContractFactory 0x4ec7b668 and its operate implementation is 0x43a55004"
  for: [what, evidence-1, notes]
- id: vault-slot1
  call: "0xaf861f04304216a0ceea709d87556c826109e7f3"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 9218264754883710326772488410876029022127587329
  says: "the configuration word holds oracle nonce 60 in bits 92-121"
  for: [what, evidence-1, notes]
- id: oracle-name
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "infoName()(string)"
  is: "USDC/ETH dbtSh. per 1 colSh."
  says: "the derived oracle names this vault's pair"
  for: [what, evidence-1, notes]
- id: oracle-cl
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "chainlinkOracleData()(uint256,address,bool,uint256,address,bool,uint256,address,bool,uint256)"
  is: [677328446135702000000000000000000000, "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4", false, 677328446135702000000000000000000000, "0x0000000000000000000000000000000000000000", false, 0, "0x0000000000000000000000000000000000000000", false, 0]
  says: "the oracle's conversion price comes from these Chainlink proxies"
  for: [what, evidence-2, notes]
- id: feed1-desc
  call: "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4"
  fn: "description()(string)"
  is: "USDC / ETH"
  says: "the proxy names itself USDC / ETH"
  for: [evidence-2, notes]
- id: feed1-agg
  call: "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4"
  fn: "aggregator()(address)"
  is: "0x26ae9b951f84e6c28f58a92133c30e312d42e0fe"
  says: "the proxy reads the OCR aggregator 0x26ae9b95"
  for: [evidence-2]
- id: agg1-sig
  source: "0x26ae9b951f84e6c28f58a92133c30e312d42e0fe"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2]
- id: agg1-count
  source: "0x26ae9b951f84e6c28f58a92133c30e312d42e0fe"
  file: "src/OCR2Aggregator.sol"
  line: 665
  has: "require(rs.length == hotVars.f + 1, \"wrong number of signatures\");"
  says: "a report needs f + 1 signatures"
  for: [notes]
- id: oracle-read
  source: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  file: "contracts/oracle/implementations/chainlinkOracleImpl.sol"
  line: 150
  has: "try feed_.latestRoundData()"
  says: "the oracle reads each feed with latestRoundData and no bound of its own"
  for: [what, notes]
- id: vault-auth
  source: "0xaf861f04304216a0ceea709d87556c826109e7f3"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/main.sol"
  line: 805
  has: "isVaultAuth(address(this), msg.sender)"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: update-oracle
  source: "0x644e0b92ef00847184acb0679d2f116d1fa66659"
  file: "contracts/protocols/vault/vaultTypesCommon/adminModule/main.sol"
  line: 162
  has: "function updateOracle(uint newOracleNonce_)"
  says: "the admin module replaces the vault's oracle with another derived one"
  for: [justification, action, notes, upgradeable]
- id: factory-auth
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isGlobalAuth(address)(bool)"
  args: ["0x2386dc45added673317ef068992f19421b481f4c"]
  is: true
  says: "Fluid's governance timelock is a global auth of the vault factory"
  for: [justification, action, notes, admin]
- id: tl-gov
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000002386dc45added673317ef068992f19421b481f4c"
  says: "the Liquidity proxy's admin is that timelock"
  for: [notes]

- id: feed1-round
  call: "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4"
  fn: "latestRoundData()(uint80,int256,uint256,uint256,uint80)"
  is: [92233720368547766109, 677328446135702, 1796906500, 1796906531, 92233720368547766109]
  says: "the USDC / ETH proxy's latest answer is 677,328,446,135,702 at the block"
  for: [notes]
- id: rate-real
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "getExchangeRateOperate()(uint256)"
  is: 288375625196267683603084914
  says: "the oracle's operate rate is 0.2884 at the block (1e27 scale)"
  for: [what, notes]
- id: rate-tenth
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d00000000000000000000000000000000000000000000000000003d9a48248fc2000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 25608283229098660727991142
  says: "with the USDC / ETH proxy stubbed to answer a tenth of the real answer, the operate rate is 0.0256"
  for: [what, justification, notes]
- id: rate-half
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d0000000000000000000000000000000000000000000000000001340368b6cecb000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 128041416145495329782017153
  says: "with the USDC / ETH proxy stubbed to answer half the real answer, the operate rate is 0.1280"
  for: [what, justification, notes]
- id: rate-double
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d0000000000000000000000000000000000000000000000000004d00da2db3b2c000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 132413334037411317714361937
  says: "with the USDC / ETH proxy stubbed to answer twice the real answer, the operate rate is 0.1324"
  for: [what, justification, notes]
- id: rate-ten
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d000000000000000000000000000000000000000000000000001810442e4827dc000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 26482666807482219939782796
  says: "with the USDC / ETH proxy stubbed to answer ten times the real answer, the operate rate is 0.0265"
  for: [what, justification, notes]
- id: rate-up
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d00000000000000000000000000000000000000000000000000022a6c89490dd3000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 302297252987828905185512172
  says: "with the USDC / ETH proxy stubbed to answer 90% of the real answer, the operate rate is 0.3023"
  for: [what, justification, notes]
- id: fx-team-global
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isGlobalAuth(address)(bool)"
  args: ["0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "Fluid's team multisig 0x4f6f977a holds no global auth"
  for: [notes]
- id: fx-team-vault
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isVaultAuth(address,address)(bool)"
  args: ["0xaf861f04304216a0ceea709d87556c826109e7f3", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "nor an auth on this vault"
  for: [notes]
sources:
- who: "skylenet:T-01a26241-0c96-7246-b52e-e3d612eddbb8"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Fluid's USDC / ETH vault lends a debt position against a USDC / ETH collateral position at its oracle's price. The oracle converts the pool's reserves with Chainlink's USDC / ETH report, signed by node keys with ECDSA. Stubbed, its rate fell up to 91% and rose up to 5%.

## Evidence

- The [vault](https://etherscan.io/address/0xaf861f04304216a0ceea709d87556c826109e7f3#code) derives its oracle from the factory and a nonce, and refuses a position above its collateral factor.
- The [oracle](https://etherscan.io/address/0x9c9cad6dd23fbdcda3348726c306baf20c428c4c#code) converts the pool's reserves with Chainlink's USDC / ETH report.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0x26ae9b951f84e6c28f58a92133c30e312d42e0fe#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

The vault is a FluidVaultT4: its collateral and debt are both positions in the USDC / ETH DEX pool (0x2886a01a0645390872a9eb99dae1283664b0c524). The oracle is not stored: vaultVariables2 bits 92-121 hold a 30-bit nonce (readFromStorage(1)), and the operate implementation 0x43a55004029f83f46a2850965502519b2c948c81 computes the oracle with AddressCalcs.addressCalc(DEPLOYER_CONTRACT, nonce) at mainOperate.sol line 400. The deployer is FluidContractFactory 0x4ec7b668baf70d4a4b0fc7941a7708a07b6d45be; nonce 60 gives 0x9c9cad6dd23fbdcda3348726c306baf20c428c4c, whose infoName is USDC/ETH dbtSh. per 1 colSh. The collateral-factor check is line 434; the borrow is paid out of the debt pool at vaultT4/mainOperate.sol line 59. The oracle is DexSmartT4CLOracle: its conversion price is _getChainlinkExchangeRate() (conversionPriceCL.sol line 33) over USDC / ETH 0x986b5e1e1755e3c2440e960477f25201b0a8bbd4 (aggregator 0x26ae9b951f84e6c28f58a92133c30e312d42e0fe), each read with latestRoundData and no bound of its own (chainlinkOracleImpl.sol line 150). Each aggregator needs f + 1 signatures (OCR2Aggregator.sol line 665), recovered with ecrecover (line 677). The admin module 0x644e0b92ef00847184acb0679d2f116d1fa66659 can set another nonce through updateOracle (adminModule line 162), reached only through the factory's global auth, the InstaTimelock 0x2386dc45added673317ef068992f19421b481f4c (isGlobalAuth true).

Stubbed run: each stubbed rate check calls getExchangeRateOperate at the block with the USDC / ETH proxy's code replaced (state override) by a stub returning the real round with the answer times a factor (0x60a0600c60003960a06000f3, then five words). The rate does not cancel and is not monotone: up to +5%, down to -91%.

### Checks

- The oracle address is derived from the deployer and the nonce; its infoName names this vault's pair. No check binds the vault to it directly.
- The vault holds $0 at block 26,600,000; deposits sit in the DEX and the Liquidity layer, so the exposure is what it has lent out.
- Rated MEDIUM: the fix is a governance vote (updateOracle, factory global auth). The team multisig 0x4f6f977a holds no global auth and no auth on this vault.
- Not a proxy: fixed operate and admin implementations; config-only rests on the updateOracle and factory-auth checks.

### Questions

- Is the vault's path live? Its positions and limits at the DEX and the Liquidity layer were not read.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM (a governance timelock changes the oracle).
- 2026-12-11: checked by casparschwa (Claude): kept a candidate; whether a forged price moves the rate is narrowed to a question.
- 2026-12-11: #1669: forged-price rates read (casparschwa, Claude).
- 2026-12-11: #1730: stubbed rates re-run with `override`; team auth read (CPerezz, Claude).
