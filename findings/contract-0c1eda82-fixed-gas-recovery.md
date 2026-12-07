---
id: contract-0c1eda82-fixed-gas-recovery
format: 2
title: A dice game's Provable proof check uses a fixed 3,000-gas ecrecover
status: candidate
severity: CRITICAL
justification: The gas is fixed in code with no setter; a failed proof refunds the bet here instead of settling
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c1eda8289f2ffcaf8fde2e4c1338716326b3caf'
  code: decompiled
  code_url: code/0xe0176b31cd3758e3612e42c7a0139be26e129ec53195b370f9a8d739923678c7.sol
  copies: 3
  family: 65a8c494b88eddb15d62689f197d3dd6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the connector's admin 0xa35f...61cb register a sender; proofs still fail, so draws only ever refund,
  never settle.
evidence_level: bytecode
checks:
- id: gasbc
  bytecode: '0x0c1eda8289f2ffcaf8fde2e4c1338716326b3caf'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: storeh
  storage: '0x0c1eda8289f2ffcaf8fde2e4c1338716326b3caf'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 0 holds the mainnet Provable resolver
  for:
  - what
- id: storej
  storage: '0x0c1eda8289f2ffcaf8fde2e4c1338716326b3caf'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: slot 1 holds the connector the resolver names
  for:
  - what
- id: proofcb
  bytecode: '0x0c1eda8289f2ffcaf8fde2e4c1338716326b3caf'
  has: 806338bbfa5014
  says: the proof-checked callback selector 0x38bbfa50 is in the dispatcher
  for:
  - what
- id: refund
  bytecode: '0x0c1eda8289f2ffcaf8fde2e4c1338716326b3caf'
  has: 5b60ff1615610835576000868152600c6020908152604080832054600b835281842054600160a060020a0316845260079092529091205461077c9163ffffffff610f9116565b6000878152600b6020908152604080832054600160a060020a0316835260079091529081902091909155
  says: when the proof return code is non-zero, the bet is added back to the player's balance (slot 7) and stored,
    with no revert
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  bytecode: '0x0c1eda8289f2ffcaf8fde2e4c1338716326b3caf'
  has: 80632e1a7d4d14
  says: withdraw (0x2e1a7d4d) is in the dispatcher
  for:
  - notes
- id: wdtoken
  bytecode: '0x0c1eda8289f2ffcaf8fde2e4c1338716326b3caf'
  has: 63a9059cbb
  says: withdraw pays through a transfer(address,uint256) call to the slot-6 contract, the code's only use of that
    selector
  for:
  - notes
- id: s6code
  code: '0x9f06aef97bebb55394e0ce87a308b0d8c7292ce8'
  is: contract
  says: the payer contract has its own code, distinct from this address
  for:
  - notes
- id: ownersetgas
  call: '0x0c1eda8289f2ffcaf8fde2e4c1338716326b3caf'
  data: '0x71c82c140000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0d5330ed59866efacdad16b4a5674587205d8a38'
  is: 0x
  says: the owner-only query-gas setter does not touch the 3,000-gas call
  for:
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0c1eda8289f2ffcaf8fde2e4c1338716326b3caf'
  is: '0'
  says: ETH held at the block
  for:
  - notes
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: the sender that answered this game is not a registered callback address at the block
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - action
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - action
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - action
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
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
- contract-af0283b5-fixed-gas-recovery
---

## What happens

A Provable randomDS proof must pass a 3,000-gas ecrecover before this dice game settles a bet. Under EIP-8151 that fails; the callback reads it as a bad proof and refunds the bet. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x0c1eda8289f2ffcaf8fde2e4c1338716326b3caf#code) calls address 1 with a constant 3,000 gas (0x0bb8), the Oraclize/Provable safer_ecrecover idiom.
- [Runtime code](https://etherscan.io/address/0x0c1eda8289f2ffcaf8fde2e4c1338716326b3caf#code): a non-zero proof return code adds the bet back to the player's balance instead of settling it.

## Reviewer notes

### Mechanism

The same runtime code as 0xaf0283b517d2a31235eab54cf2cd0430e32d7795 (code hash 0xe0176b31cd3758e3612e42c7a0139be26e129ec53195b370f9a8d739923678c7), whose card (contract-af0283b5-fixed-gas-recovery) gives the path through the code. 20 of that card's 22 checks are kept here.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0xaf0283b517d2a31235eab54cf2cd0430e32d7795, because this address answers differently: whose money it is. What holds here in their place?
- There: the proof-checked callback from 0x2658...2d51 succeeded at block 5,358,402, this game's one answered draw. Here the same read gives block 5,358,402, to 0xaf0283b517d2a31235eab54cf2cd0430e32d7795, succeeded.
- There: withdraw's payer is contract 0x9f06...2ce8, not this address. Here the same read gives 0x0000000000000000000000012e35d4e27f2977602178663818b5048dc9426317.
- The questions open on the card of 0xaf0283b517d2a31235eab54cf2cd0430e32d7795 are open here too.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 3 addresses that run this code.
- 2026-12-07: written by script from the card of 0xaf0283b517d2a31235eab54cf2cd0430e32d7795.
