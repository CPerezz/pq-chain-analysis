---
id: liquidityorchestrator-d1ac9305-verifier-in-storage
format: 2
title: Orion's orchestrator trades vault funds on quantum-forgeable proofs
status: candidate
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
related: []
---

## What happens

This orchestrator trades vault USDC on SP1-proven states submitted by an authorized trigger. Its verifier uses BN254 Groth16. A quantum attacker can forge those proofs, but executing the resulting trades also requires trigger authorization.

## Evidence

- [performUpkeep](https://etherscan.io/address/0xd214cd160ecc2e8200d96f3d8ba8defc5a707267#code) runs the sell and buy legs only after the stored verifier accepts their states.
- The stored verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose live route is the BN254 Groth16 verifier v6.1.0.

## Reviewer notes

### Mechanism

performUpkeep (line 476, authorised trigger only) decodes the states of the selling and buying legs through _verifyPerformData, which checks the commitments and then verifier.verifyProof (line 738); the legs then trade with the vaults' underlying asset. verifier is storage, replaced by updateVerifier (line 298, the config owner). It points at the SP1 gateway, whose v6.1.0 route is the SP1 Groth16 verifier.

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

### Questions

- What can a forged state make the legs do: send funds out, or only trade at bad prices? The card stops at the trades.
- The trigger is restricted: does a forger also need that key?
