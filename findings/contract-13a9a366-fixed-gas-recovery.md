---
id: contract-13a9a366-fixed-gas-recovery
format: 2
title: A Provable random-number contract's fixed 3,000-gas recovery stops it for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas given to the precompile is a constant in the code, and the contract is no proxy.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13a9a366d808d874e8c853fafc5851e8559e030e'
  code: bytecode
  code_url: https://etherscan.io/address/0x13a9a366d808d874e8c853fafc5851e8559e030e#code
  copies: 2
  family: d286792239233b625b9abf638fb3861f
  upgradeable: 'no'
  admin: '0x6a1e11e8877228dd8013faf433cce1900bff9e4c'
value:
  usd: 165
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x13a9a366d808d874e8c853fafc5851e8559e030e'
  has: 60208160808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: cb3
  selector: '0x13a9a366d808d874e8c853fafc5851e8559e030e'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Provable callbacks with a proof
  for:
  - what
- id: cb2
  selector: '0x13a9a366d808d874e8c853fafc5851e8559e030e'
  fn: __callback(bytes32,string)
  says: and without one
  for:
  - what
- id: conn
  storage: '0x13a9a366d808d874e8c853fafc5851e8559e030e'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector
  for:
  - what
- id: oar
  storage: '0x13a9a366d808d874e8c853fafc5851e8559e030e'
  slot: '0x2'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored Provable resolver
  for:
  - what
- id: owner
  call: '0x13a9a366d808d874e8c853fafc5851e8559e030e'
  fn: owner()(address)
  is: '0x6a1e11e8877228dd8013faf433cce1900bff9e4c'
  says: the owner
  for:
  - notes
- id: ownercode
  code: '0x6a1e11e8877228dd8013faf433cce1900bff9e4c'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x6a1e11e8877228dd8013faf433cce1900bff9e4c'
  is: 57
  says: the owner has sent transactions
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x13a9a366d808d874e8c853fafc5851e8559e030e'
  is: '91701599427070900'
  says: ETH held at the block
  for:
  - notes
- id: no-proxy
  storage: '0x13a9a366d808d874e8c853fafc5851e8559e030e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- contract-2c484e7f-fixed-gas-recovery
---

## What happens

This unverified contract takes Provable random callbacks and calls ecrecover with a fixed 3,000 gas; under EIP-8151 that recovery always fails. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x13a9a366d808d874e8c853fafc5851e8559e030e#code) calls precompile 0x01 with a constant 3,000 gas.

## Reviewer notes

### Mechanism

The same code family as 0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290: the code differs from that address's in constants only (code hash 0x99363902686647eba43754fa9a4e791c96893c2b48a2f3712e566b6ea2a0222e), whose card (contract-2c484e7f-fixed-gas-recovery) gives the path through the code. 21 of that card's 21 checks are kept here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code family.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- The questions open on the card of 0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290 are open here too.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 2 addresses that run this code.
- 2026-12-07: written by script from the card of 0x2c484e7f74fe49380d6ccbbb1be4f428c31c8290.
