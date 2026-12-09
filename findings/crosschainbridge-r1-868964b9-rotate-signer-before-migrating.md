---
id: crosschainbridge-r1-868964b9-rotate-signer-before-migrating
format: 2
title: 'CrossChainBridge_R1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No contract is allowed, so every withdraw reverts. The owner can allow one; then real code breaks withdrawals.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x868964b90589d1695c08cd54dcd44092929662f9'
  name: CrossChainBridge_R1
  code: verified
  code_url: https://etherscan.io/address/0x868964b90589d1695c08cd54dcd44092929662f9#code
  copies: 1
  admin: '0x4069d8a3de3a72eca86ca5e0a4b94619085e7362'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeConsensus before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x868964b90589d1695c08cd54dcd44092929662f9'
  file: contracts/upgrades/CrossChainBridge_R1.sol
  line: 351
  has: require(ECDSAUpgradeable.recover(hash, proofSignature) == _consensusAddress, "bad signature");
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x868964b90589d1695c08cd54dcd44092929662f9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x868964b90589d1695c08cd54dcd44092929662f9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x868964b90589d1695c08cd54dcd44092929662f9'
  file: contracts/upgrades/CrossChainBridge_R1.sol
  line: 522
  has: function changeConsensus
  says: changeConsensus changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allow-condition
  source: '0x868964b90589d1695c08cd54dcd44092929662f9'
  file: contracts/upgrades/CrossChainBridge_R1.sol
  line: 342
  has: require(_bridgeAddressByChainId[proof.chainId] == state.contractAddress, "crosschain event from not allowed contract");
  says: withdraw admits only proofs whose event comes from the contract allowed for its chain
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: never-allowed
  logs: '0x868964b90589d1695c08cd54dcd44092929662f9'
  topic: '0x0635932a1f68747adcc4987e1c1e63fd52f48393b89fc505469165864f2c8491'
  from: 14398826
  count: 0
  says: The bridge emitted no ContractAllowed event from its creation to the block, so no contract is allowed and every withdraw reverts
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: allow-setter
  source: '0x868964b90589d1695c08cd54dcd44092929662f9'
  file: contracts/upgrades/CrossChainBridge_R1.sol
  lines:
  - 499
  - 503
  has: function addAllowedContract(address allowedContract, uint256 toChain) public onlyOwner {
  says: The owner can allow a contract for a chain and reopen withdrawals
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x868964b90589d1695c08cd54dcd44092929662f9'
  fn: owner()(address)
  is: '0x4069d8a3de3a72eca86ca5e0a4b94619085e7362'
  says: The owner is 0x4069d8a3de3a72eca86ca5e0a4b94619085e7362 at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x4069d8a3de3a72eca86ca5e0a4b94619085e7362'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x4069d8a3de3a72eca86ca5e0a4b94619085e7362'
  min: 1
  says: The owner's account has sent transactions, so it can reopen withdrawals
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw requires ECDSA recover == _consensusAddress (line 351) with no 1271 selector in code; changeConsensus (line 522, onlyOwner, live EOA owner) replaces it"
  claims: "8cba1bc749e5d345c99ea0ef476d11ef2da5b64baa01520ab9a2761c5d25f950"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The allow check (line 342) reads a mapping written only by addAllowedContract (line 499) and no ContractAllowed event exists since creation, so every withdraw reverts; the owner can allow one."
  claims: "e3f7ea48315824579da4a16dd01aac06b1d3a57cbbd8a385ca28cb0f04fda684"
related: []
---

## What happens

CrossChainBridge_R1 checks the stored signer's ECDSA signature for withdrawals, but no contract is allowed for any chain, so every withdraw reverts. The owner can allow one; then a signer that takes real code breaks withdrawals. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [withdraw](https://etherscan.io/address/0x868964b90589d1695c08cd54dcd44092929662f9#code) recovers the signature with ECDSA against the stored signer; line 342 first requires the proof's event to come from the contract allowed for its chain.
- [addAllowedContract and changeConsensus](https://etherscan.io/address/0x868964b90589d1695c08cd54dcd44092929662f9#code) allow a contract and replace the signer; only the owner can call them.
- The bridge emitted no ContractAllowed event since its creation at block 14398826. The owner is [0x4069…7362](https://etherscan.io/address/0x4069d8a3de3a72eca86ca5e0a4b94619085e7362), an account without code.

## Reviewer notes

### Mechanism

withdraw (contracts/upgrades/CrossChainBridge_R1.sol, line 327) recovers a signer on line 351 and tests it on line 351 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeConsensus (contracts/upgrades/CrossChainBridge_R1.sol, line 522) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the allow check (line 342) reads _bridgeAddressByChainId, written only by addAllowedContract (line 499), and no ContractAllowed event exists since creation (block 14398826), so no contract is allowed for any chain. The owner, an account without code that has sent transactions, can allow one; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the empty allowlist and the owner's way to reopen it; migration notice and rating stand.
