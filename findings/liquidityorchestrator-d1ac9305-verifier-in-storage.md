---
id: liquidityorchestrator-d1ac9305-verifier-in-storage
format: 2
title: Orion's orchestrator trades vault funds on quantum-forgeable proofs
status: confirmed
severity: LOW
justification: Forged proofs can alter authorized trades; the config owner's multisig can replace the verifier.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd1ac9305b3128635d766b68fea8f21f7de33e5bf"
  name: "LiquidityOrchestrator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd1ac9305b3128635d766b68fea8f21f7de33e5bf#code
  proxy_of: "0xd214cd160ecc2e8200d96f3d8ba8defc5a707267"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2053
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the orchestrator's proof verification with a compatible post-quantum scheme.
evidence_level: source
checks:
- id: config
  call: '0xd1ac9305b3128635d766b68fea8f21f7de33e5bf'
  fn: 'config()(address)'
  is: '0xaba49f4eb48659fcb1f891b55d7a7b835c05af5e'
  says: The config contract supplies the verifier-setting authority.
  for: [notes, justification]
- id: config-owner
  call: '0xaba49f4eb48659fcb1f891b55d7a7b835c05af5e'
  fn: 'owner()(address)'
  is: '0x227c0703952b559404fdbeec32bbd8c8224187ed'
  says: The config owner's address.
  for: [notes, justification]
- id: admin-threshold
  call: '0x227c0703952b559404fdbeec32bbd8c8224187ed'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: The admin multisig threshold is two.
  for: [notes, justification]
- id: 'getter'
  call: '0xd1ac9305b3128635d766b68fea8f21f7de33e5bf'
  fn: 'verifier()(address)'
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: 'the orchestrator keeps the SP1 gateway''s address in storage'
  for:
  - what
  - evidence-1
- id: 'verify-call'
  source: '0xd214cd160ecc2e8200d96f3d8ba8defc5a707267'
  file: 'npm/@orion-finance/protocol@2.7.10/contracts/LiquidityOrchestrator.sol'
  line: 738
  has: 'verifier.verifyProof(vKey, _publicValues, proofBytes);'
  says: 'the sell and buy legs run only on states the stored verifier accepts'
  for:
  - what
  - evidence-1
  - justification
- id: 'setter'
  source: '0xd214cd160ecc2e8200d96f3d8ba8defc5a707267'
  file: 'npm/@orion-finance/protocol@2.7.10/contracts/LiquidityOrchestrator.sol'
  line: 298
  has: 'function updateVerifier(address newVerifier) external onlyAdmin {'
  says: 'the admin can replace the verifier'
  for:
  - justification
  - action
- id: 'gateway-route'
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: 'routes(bytes4)(address,bool)'
  args:
  - '0x4388a21c'
  is:
  - '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  - False
  says: 'the SP1 gateway routes v6.1.0 proofs to the SP1 Groth16 verifier, not frozen'
  for:
  - what
  - evidence-2
- id: 'bn254-sp1'
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: 'the sp1 verifier''s code embeds BN254''s base field modulus'
  for:
  - what
  - evidence-2
- id: trigger
  source: '0xd214cd160ecc2e8200d96f3d8ba8defc5a707267'
  file: 'npm/@orion-finance/protocol@2.7.10/contracts/LiquidityOrchestrator.sol'
  lines: [184, 186]
  has: 'msg.sender != Ownable(address(config)).owner() && msg.sender != automationRegistry'
  says: the upkeep may be called only by the config owner or by the automation registry
  for: [what, notes]
- id: keeper
  call: '0xd1ac9305b3128635d766b68fea8f21f7de33e5bf'
  fn: 'automationRegistry()(address)'
  is: '0xae4e66e5b0f4ee567ad2a80e6581999f0041a80c'
  says: the automation registry the upkeep trusts is 0xAE4E66E5
  for: [what, notes]
- id: keeper-code
  code: '0xae4e66e5b0f4ee567ad2a80e6581999f0041a80c'
  is: empty
  says: that registry is a plain account, not a contract, so a keeper key alone triggers the upkeep
  for: [what, notes]
- id: keeper-nonce
  nonce: '0xae4e66e5b0f4ee567ad2a80e6581999f0041a80c'
  is: 1440
  says: the keeper has sent transactions, so its public key is on chain
  for: [notes]
- id: slippage
  call: '0xd1ac9305b3128635d766b68fea8f21f7de33e5bf'
  fn: 'slippageTolerance()(uint256)'
  is: 100
  says: a leg's trade must return within one percent of the estimate the state carries
  for: [what, notes]
- id: sell-route
  source: '0xd214cd160ecc2e8200d96f3d8ba8defc5a707267'
  file: 'npm/@orion-finance/protocol@2.7.10/contracts/LiquidityOrchestrator.sol'
  lines: [899, 913]
  has: 'adapter.sell(asset, sharesAmount);'
  says: a leg sells through the asset's registered adapter and reverts outside the slippage band; it names no recipient
  for: [what, notes]
- id: vaults-epoch
  source: '0xd214cd160ecc2e8200d96f3d8ba8defc5a707267'
  file: 'npm/@orion-finance/protocol@2.7.10/contracts/LiquidityOrchestrator.sol'
  lines: [978, 980]
  has: '_processSingleVaultOperations(vaultsEpoch[i], vaultStates[i]);'
  says: the vault phase acts only on the vaults of the current epoch, with amounts the state carries
  for: [what, notes]
- id: slot-1967-impl
  storage: '0xd1ac9305b3128635d766b68fea8f21f7de33e5bf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d214cd160ecc2e8200d96f3d8ba8defc5a707267'
  says: the EIP-1967 implementation slot names the orchestrator code
  for: [notes]
- id: slot-1967-admin
  storage: '0xd1ac9305b3128635d766b68fea8f21f7de33e5bf'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty; the upgrade is authorized in code by the config owner
  for: [notes]
- id: slot-beacon
  storage: '0xd1ac9305b3128635d766b68fea8f21f7de33e5bf'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the beacon slot is empty
  for: [notes]
- id: slot-1822
  storage: '0xd1ac9305b3128635d766b68fea8f21f7de33e5bf'
  slot: '0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1822 slot is empty
  for: [notes]
- id: slot-zos-impl
  storage: '0xd1ac9305b3128635d766b68fea8f21f7de33e5bf'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: slot-zos-admin
  storage: '0xd1ac9305b3128635d766b68fea8f21f7de33e5bf'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the ZeppelinOS admin slot is empty
  for: [notes]
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b01a-70da-93c6-bf0cbb4c2557, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LiquidityOrchestrator.sol:476-493,719-738 gates authorized trades on proofs; pinned gateway/BN254 checks establish exposure, and lines 178-180,298-301 let the config owner replace verification."
  claims: "7713d4c809100f450983da63d4aa4962ca11c5e40799c9414f320b33fd9d84ab"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifier.verifyProof gates the legs on a BN254 Groth16 proof and updateVerifier lets the config owner's 2-of-2 Safe replace it with one setting."
  claims: "1334ef1ed32fc0a9f416ecb7c12f495e9d3d7fb8d44d68b4395e7a17e89dc5c3"
related: []
---

## What happens

This orchestrator trades vault USDC on SP1-proven states submitted by an authorized trigger. Its verifier uses BN254 Groth16. A quantum attacker can forge those proofs, but executing the resulting trades also needs the trigger's authority: the config owner, or a keeper account that holds no code.

## Evidence

- [performUpkeep](https://etherscan.io/address/0xd214cd160ecc2e8200d96f3d8ba8defc5a707267#code) runs the sell and buy legs only after the stored verifier accepts their states.
- The stored verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose live route is the BN254 Groth16 verifier v6.1.0.

## Reviewer notes

### Mechanism

performUpkeep (line 476, authorized trigger only) decodes the states of the selling and buying legs through _verifyPerformData, which checks the commitments and then verifier.verifyProof (line 738); the legs then trade with the vaults' underlying asset. verifier is storage, replaced by updateVerifier (line 298, the config owner). It points at the SP1 gateway, whose v6.1.0 route is the SP1 Groth16 verifier. Answers to the open questions: the upkeep caller is the config owner (2-of-2 Safe 0x227c0703) or automationRegistry, which is the plain account 0xAE4E66E5 with nonce 1440 and no code, so a quantum attacker also needs that key; and no forged state can name a recipient: the legs swap through the asset's adapter inside a 1 percent band (slippageTolerance 100, line 892), and the vault phase calls only the epoch's own vaults (lines 978-1015), so it can trade at bounded bad prices, mis-state portfolios and inflate the fees a vault accrues, and it pays out only through those vaults' own redeem and deposit functions.

### Checks

- eth_getCode at block 26,588,000: 170 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xd214cd160ecc2e8200d96f3d8ba8defc5a707267
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xd1ac9305b3128635d766b68fea8f21f7de33e5bf: verified, name ERC1155CollectionProxy
- Sourcify/Blockscout for 0xd214cd160ecc2e8200d96f3d8ba8defc5a707267: verified, name LiquidityOrchestrator
- value at block 26,588,000: 0.00 ETH + 4 priced tokens = $2,053
- Found from XATU traces: the proxy's implementation calls the SP1 gateway in 1,100 transactions from block 25,890,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #309.
- 2026-12-10: answered the open questions for #918: the upkeep needs the config owner or the keeper account 0xAE4E66E5, and a forged state cannot send funds to an arbitrary address, only trade within the slippage band and drive the epoch's vaults. LOW kept: one known operator, the 2-of-2 config owner, replaces the verifier with a setting.
