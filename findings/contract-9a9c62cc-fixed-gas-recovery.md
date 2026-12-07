---
id: contract-9a9c62cc-fixed-gas-recovery
format: 2
title: Pot game's fixed 3,000-gas recovery stops every draw for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy and no function that changes the proof check.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  code: decompiled
  code_url: code/0x097b542efb2e7c68c10a4d7538beffa819ddc2e0cb6091603735b5b5ba39a0d9.sol
  copies: 2
  family: fb873e3412bd9b0ae139e7a22d12c18d
  upgradeable: 'no'
  admin: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
value:
  usd: 25
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  has: 6001610bb8f1
  says: the only call to the ecrecover precompile (address 1) gets a fixed 3,000 gas (PUSH1 1, PUSH2 0x0bb8, CALL)
  for:
  - evidence-1
  - justification
  - what
- id: key
  bytecode: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  has: 7f7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the fixed Ledger key is in the code, checked through the proof's signature recovery
  for:
  - notes
- id: lp
  bytecode: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  has: 7f4c00000000000000000000000000000000000000000000000000000000000000
  says: the callback first requires the proof to start with the Ledger marker 'L', 'P', 1
  for:
  - evidence-2
  - what
- id: revert
  bytecode: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  has: 8015156108625760006000fd
  says: when the proof check returns false, the callback reverts (offset 0x856)
  for:
  - evidence-2
  - justification
  - what
- id: cbsel
  selector: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the Provable proof callback
  for:
  - what
- id: no-proxy
  storage: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: owner
  call: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  fn: owner()(address)
  is: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  says: the owner
  for:
  - notes
- id: ownercode
  code: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  is: 53
  says: the owner has sent transactions
  for:
  - notes
- id: killcode
  bytecode: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  has: 5b60055433600160a060020a0390811691161415610b0457600554600160a060020a0316ff
  says: Kill selfdestructs to the owner (slot 5) when the caller is the owner, and does nothing otherwise
  for:
  - notes
- id: kill
  call: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  data: '0xbe26733c'
  from: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  is: 0x
  says: a simulated Kill from the owner succeeds
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  is: '13622472375081600'
  says: ETH held at the block
  for:
  - notes
- id: price
  storage: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  slot: '0xa'
  is: 10000000000000000
  says: one slot costs 0.01 ETH (joinPot counts msg.value in units of this)
  for:
  - notes
- id: locked
  call: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  data: '0xcf309012'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no draw is pending
  for:
  - what
- id: endpot
  call: '0x9a9c62cc05ceb3c189c43b18b070821794db6944'
  data: '0xfebdb9b8'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a simulated end-of-pot call from any address succeeds and requests the draw
  for:
  - what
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
- contract-d768bca1-fixed-gas-recovery
---

## What happens

This pot game draws its winner in a Provable callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 every callback reverts. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Bytecode](https://etherscan.io/address/0x9a9c62cc05ceb3c189c43b18b070821794db6944#code) calls the ecrecover precompile with a constant 3,000 gas.
- [Bytecode](https://etherscan.io/address/0x9a9c62cc05ceb3c189c43b18b070821794db6944#code): the callback reverts when the Ledger proof fails; nothing is paid.

## Reviewer notes

### Mechanism

The same runtime code as 0xd768bca1ca5e5deff16274be27e24552ac08d2f2 (code hash 0x097b542efb2e7c68c10a4d7538beffa819ddc2e0cb6091603735b5b5ba39a0d9), whose card (contract-d768bca1-fixed-gas-recovery) gives the path through the code. 26 of that card's 33 checks are kept here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0xd768bca1ca5e5deff16274be27e24552ac08d2f2, because this address answers differently: the reviewed address's own state in What happens, the action, whose money it is. What holds here in their place?
- There: the pot has three entries. Here the same read gives 0x0000000000000000000000000000000000000000000000000000000000000000.
- There: entry 0 is the owner. Here the same read gives reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'}).
- There: entry 1 is the owner. Here the same read gives reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'}).
- There: entry 2 is the owner. Here the same read gives reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'}).
- There: five slots in the pot, 0.05 ETH, the whole balance. Here the same read gives 0.
- There: the pot closed for entries in June 2017. Here the same read gives 1497140078.
- There: no winner has been drawn. Here the same read gives 0x14ce9458ab56fe70d228dad98a4b9a49a60558df.
- The questions open on the card of 0xd768bca1ca5e5deff16274be27e24552ac08d2f2 are open here too.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 2 addresses that run this code.
- 2026-12-07: written by script from the card of 0xd768bca1ca5e5deff16274be27e24552ac08d2f2.
