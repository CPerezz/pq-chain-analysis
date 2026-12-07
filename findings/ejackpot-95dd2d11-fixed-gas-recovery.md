---
id: ejackpot-95dd2d11-fixed-gas-recovery
format: 2
title: EJackpot's fixed 3,000-gas recovery stops every case draw for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy and no function that changes the proof type.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  name: EJackpot
  code: verified
  code_url: https://etherscan.io/address/0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d#code
  copies: 2
  family: 0675208310e19f313b26dd32db48d319
  upgradeable: 'no'
  admin: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: gas
  source: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  file: EJackpot.sol
  line: 1273
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: every recovery calls the precompile with a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbc
  bytecode: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
- id: key
  source: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  file: EJackpot.sol
  line: 1139
  has: if (address(uint160(uint256(keccak256(_pubkey)))) == signer) {
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  file: EJackpot.sol
  line: 1513
  has: require(msg.sender == oraclize_cbAddress());
  says: only the Provable callback sender can settle a case
  for:
  - what
- id: verify
  source: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  file: EJackpot.sol
  line: 1514
  has: require(oraclize_randomDS_proofVerify__returnCode(
  says: a failed proof reverts the callback
  for:
  - evidence-2
  - what
- id: pay
  source: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  file: EJackpot.sol
  line: 1535
  has: query.user.transfer(prize);
  says: only a passing callback pays the player's prize
  for:
  - evidence-2
  - what
- id: setproof
  source: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  file: EJackpot.sol
  line: 1432
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set once, in the constructor
  for:
  - justification
- id: no-proxy
  storage: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: owner
  call: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  fn: owner()(address)
  is: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  says: the owner
  for:
  - notes
- id: ownercode
  code: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  is: 36
  says: the owner has sent transactions
  for:
  - notes
- id: wdsrc
  source: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  file: EJackpot.sol
  line: 1675
  has: msg.sender.transfer(amount);
  says: withdraw sends any amount to the owner
  for:
  - notes
- id: wdx
  call: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  fn: withdraw(uint256)()
  args:
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Called by unknown account
  says: anyone else is refused
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  is: '0'
  says: ETH held at the block
  for:
  - notes
- id: done1
  call: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  fn: caseOpenings(uint256)(uint256)
  args:
  - '100000000000000000'
  is: 0
  says: no 0.1 ETH case was settled
  for:
  - notes
- id: done2
  call: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  fn: caseOpenings(uint256)(uint256)
  args:
  - '2000000000000000000'
  is: 0
  says: no 2 ETH case was settled
  for:
  - notes
- id: playreq
  source: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  file: EJackpot.sol
  line: 1482
  has: address(this).balance >= maxPrize + valueReserved
  says: a new case needs the balance to cover its top prize plus the reserve
  for:
  - notes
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
- id: wdall
  call: '0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d'
  fn: withdraw(uint256)()
  args:
  - '0'
  from: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  is: ''
  says: the owner can withdraw the whole balance today
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- guessgame-442c5fda-fixed-gas-recovery
---

## What happens

EJackpot pays cases from Provable random numbers whose proof gives ecrecover a fixed 3,000 gas; under EIP-8151 every callback reverts. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d#code) calls the precompile with call(3000, 1, ...).
- [__callback](https://etherscan.io/address/0x95dd2d11d85ebe7fcfad4f06d1cd45220ab2c48d#code) requires the Ledger proof to pass before it pays a prize.

## Reviewer notes

### Mechanism

The same code family as 0x442c5fda097715dd2dd3a026157dbc76d97fd8dd: the code differs from that address's in constants only (code hash 0x77146d66d17a1224867ad6c451c628252f2dd58e607285d22f7566aade2a1300), whose card (guessgame-442c5fda-fixed-gas-recovery) gives the path through the code. 29 of that card's 41 checks are kept here, the source lines found again in this address's own verified source.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code family.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0x442c5fda097715dd2dd3a026157dbc76d97fd8dd, because this address answers differently: the reviewed address's own state in What happens, the action, whose money it is. What holds here in their place?
- There: a simulated withdraw of the whole balance from the owner succeeds. Here the same read gives reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'}).
- There: two cases were ever opened. Here the same read gives 0.
- There: one 0.05 ETH case was settled. Here the same read gives 0.
- There: valueReserved (slot 44) still holds 0.25 ETH, the top prize of one unsettled 0.05 ETH case. Here the same read gives 0x0000000000000000000000000000000000000000000000000000000000000000.
- There: the top prize of a 0.05 ETH case is 2,500 x 0.0001 ETH = 0.25 ETH. Here the same read gives 0.
- There: the smallest prize of a 0.05 ETH case is 0.0065 ETH, so an empty balance cannot pay any draw. Here the same read gives 0.
- There: the one settled case's callback. Here the same read gives block 8,595,652, to 0x442c5fda097715dd2dd3a026157dbc76d97fd8dd, succeeded.
- And 1 more reads of that card answer differently here.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 2 addresses that run this code.
- 2026-12-07: written by script from the card of 0x442c5fda097715dd2dd3a026157dbc76d97fd8dd.
