---
id: contract-c25bd2d5-fixed-gas-recovery
format: 2
title: This HexLotto copy's fixed 3,000-gas recovery stops its draws for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas to the precompile is fixed in code, with no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
  code: bytecode
  code_url: https://etherscan.io/address/0xc25bd2d532cc424af60e631acc292b3142ccf197#code
  copies: 2
  family: cb29fcb8dd7349d673c30c44f906496d
  upgradeable: 'no'
  admin: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
  has: 6001610bb8f1
  says: the precompile is called with a fixed 3,000 gas, same as the verified sibling
  for:
  - evidence-1
  - justification
  - what
- id: revert-sel
  bytecode: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
  has: 50726f6f6620766572696669636174696f6e206661696c65642e
  says: the ASCII revert string 'Proof verification failed.' is present
  for:
  - evidence-2
  - what
- id: cb-sel
  bytecode: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
  has: 7636b4a1
  says: the distributeToHex2 selector from the verified sibling's layout is present (dispatcher shares the sibling's
    shape)
  for:
  - what
- id: ver-sel
  bytecode: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
  has: 6001610bb8f1
  says: the recovery call sits in the same safer_ecrecover idiom as the verified sibling
  for:
  - what
- id: pay-sel
  bytecode: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
  has: f375e4e0
  says: finishHourly's selector (shared with the verified sibling) is present
  for:
  - what
- id: minparticipants
  call: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
  fn: minimumParticipants()(uint256)
  is: '3'
  says: minimum participants for a draw
  for:
  - what
- id: minpot
  call: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
  fn: minimumPotAmount()(uint256)
  is: '2550000000000'
  says: 'minimum pot: 25,500 HEX, cleared by the hourly pot alone'
  for:
  - notes
- id: fh
  bytecode: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
  has: f375e4e0
  says: finishHourly is callable; it only checks the pot, ticket count and timer, all already satisfied
  for:
  - notes
- id: minpot-sel
  bytecode: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
  has: 41e24127
  says: setMinimumPot's selector (owner-only) is present
  for:
  - notes
- id: owner
  call: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
  fn: owner()(address)
  is: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  says: the owner, the same key as the verified sibling
  for:
  - notes
- id: owner-eoa
  code: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  is: empty
  says: the owner is a key without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  is: 133
  says: the owner key has sent transactions
  for:
  - notes
- id: no-proxy
  storage: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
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
- id: hourlypot
  call: '0xc25bd2d532cc424af60e631acc292b3142ccf197'
  fn: hourlyPot()(uint256)
  is: '0'
  says: the hourly pot is empty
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
- contract-e639a9dc-fixed-gas-recovery
---

## What happens

This HexLotto variant's pot callback checks its oracle proof with a 3,000-gas recovery. Under EIP-8151 every proof fails. Its hourly pot is empty. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime bytecode](https://etherscan.io/address/0xc25bd2d532cc424af60e631acc292b3142ccf197#code) calls precompile 1 with a fixed 3,000 gas, identical in layout to the verified HexLotto's safer_ecrecover.
- [__callback](https://etherscan.io/address/0xc25bd2d532cc424af60e631acc292b3142ccf197#code) reverts with 'Proof verification failed.' on a failed proof, the same string as the verified sibling.

## Reviewer notes

### Mechanism

The same code family as 0xe639a9dc33a169b53aac079436b346be86763ea2: the code differs from that address's in constants only (code hash 0xaf4d27d0c5c1796cd3716a86b1c96f584eeef371b7e1addce189127c77e72d83), whose card (contract-e639a9dc-fixed-gas-recovery) gives the path through the code. 25 of that card's 28 checks are kept here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code family.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0xe639a9dc33a169b53aac079436b346be86763ea2, because this address answers differently: the reviewed address's own state in What happens, the action, whose money it is, the impact. What holds here in their place?
- There: hourly pot: 62,100 HEX. Here the same read gives 0.
- There: 18 tickets bought, above the minimum of 3. Here the same read gives 0.
- There: last hourly draw: 2020-03-07, long past the one-hour interval. Here the same read gives 1583607122.
- There: the contract holds 76,350 HEX. Here the same read gives 0.
- The questions open on the card of 0xe639a9dc33a169b53aac079436b346be86763ea2 are open here too.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 2 addresses that run this code.
- 2026-12-07: written by script from the card of 0xe639a9dc33a169b53aac079436b346be86763ea2.
