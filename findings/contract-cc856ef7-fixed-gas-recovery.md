---
id: contract-cc856ef7-fixed-gas-recovery
format: 2
title: A Provable random-number example's fixed 3,000-gas proof check stops it for good
status: candidate
severity: CRITICAL
justification: The gas given to the proof check is a literal; the contract is no proxy and has no owner or setter.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  code: bytecode
  code_url: https://etherscan.io/address/0xcc856ef74c01ea3b18815db18167bff2959ce263#code
  copies: 3
  family: 7954d619cf6c1f40c3e632e6aac31116
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Take random numbers from a new deployment whose proof check forwards all gas to the recovery.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  has: 60208160808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-other
  bytecode: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  has: 60015afa
  absent: true
  says: no all-gas STATICCALL to 0x01 elsewhere
  for:
  - justification
  - what
- id: no-other-call
  bytecode: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  has: 60015af1
  absent: true
  says: no all-gas CALL to 0x01 elsewhere
  for:
  - justification
  - what
- id: no-proxy
  storage: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-owner
  selector: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  fn: owner()
  absent: true
  says: no owner()
  for:
  - notes
- id: no-withdraw
  selector: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  fn: withdraw()
  absent: true
  says: no withdraw()
  for:
  - notes
- id: upd
  selector: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  fn: update()
  says: update() is the public entry that requests a random number
  for:
  - what
- id: cb3
  selector: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Provable callbacks with a proof
  for:
  - what
- id: key
  bytecode: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  has: 7fb956469c5c9b89
  says: the fixed Oraclize Ledger root key is in the code
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  is: '0'
  says: ETH held at the block
  for:
  - notes
- id: disp
  bytecode: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  has: 806327dc297e1461003957806338bbfa501461010b578063a2e6204514610274575b600080fd
  says: the dispatcher knows only the two callbacks and update(); any other call reverts
  for:
  - action
  - justification
- id: oar
  storage: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  slot: '0x1'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored Provable resolver
  for:
  - notes
- id: conn
  storage: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  slot: '0x0'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector
  for:
  - notes
- id: callerrevert
  bytecode: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  has: 161461030057600080fd
  says: the only CALLER comparison (with cbAddress) reverts on mismatch and continues at 0x300, into the proof check
  for:
  - notes
- id: badproof
  call: '0xcc856ef74c01ea3b18815db18167bff2959ce263'
  data: '0x38bbfa50f674a7fd8f55a7e57f4617a0e06428da6964ab19ba081b0d44a3b576e7f57750000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000007ccd9943a68cd310000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c14c50010498c36fc999f7a37ffffe7e4207142d9f708b96f190cfaed75133dba388ac694c2f6db039f926344c918a1d96142a95c332a5403b21e94953a9c75bc27d4290a33044022003bd07a86cb31b9beabbeefa55f9343fdff77afd840da1a43a7149483c2e70d1022004f86513ff6689c5553599ccc60da62e063411e484e250545f844a0ba3d1e57ffd94fa71bc0ba10d39d464d0d8f465efeef0a2764e3887fcc9df41ded20f505cc89c37976568937155f49a60fff69fe562787e69154dfd3e20f2fa844a07d7910000000000000000072abf363460fd30150b657af0f5c4e831c896b422266c4fbf050ff8f0baf2e10031440220216329ff587031618e0d62b81228e6f97d357fe64332d5ea11768ee949203a5102202c9061250dc928498724721e7b3f3fac620bc458668464d878212c211a256f8004745d645715d370fdcaf3bdd2ecdbd8efbcfb51e033dea17f3296ab066b524c0b958d8293c0113d0753bb964cd4eaaf38b88dbeac0ffc3059b4ea3ffd36a32c8030450221008950c8f7422eeacde4a5904c0d02add9678d99c0691c0f5989d11ffe0596db2b022053f4edb33cdfd88f74b882fa83ce68d99014c6a63f78e11fa1852653bd2c99fc00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 8986100
  is: 0x
  says: a corrupted proof, replayed a block earlier when the sender was registered, returns without reverting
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
  says: the same count at block 12,000,000 (2021-03-08)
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
- contract-635d7596-fixed-gas-recovery
---

## What happens

This unverified code requests Provable randomness via update() and checks each proof with a fixed 3,000-gas ecrecover; under EIP-8151 every proof fails and no number arrives. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0xcc856ef74c01ea3b18815db18167bff2959ce263#code) calls precompile 0x01 with a constant 3,000 gas.

## Reviewer notes

### Mechanism

The same code family as 0x635d75967707f968101cdc3259461deff3ff0bbe: the code differs from that address's in constants only (code hash 0x5d40bf10c1aa9846da26764b3755c63560854937405180753eed4e4306af14e4), whose card (contract-635d7596-fixed-gas-recovery) gives the path through the code. 26 of that card's 27 checks are kept here.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code family.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0x635d75967707f968101cdc3259461deff3ff0bbe, because this address answers differently: Evidence bullet 2. What holds here in their place?
- There: a proof callback to this contract, sent by Provable's second known sender 0x0000...324b. Here the same read gives block 8,986,101, to 0x635d75967707f968101cdc3259461deff3ff0bbe, succeeded.
- The questions open on the card of 0x635d75967707f968101cdc3259461deff3ff0bbe are open here too.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 3 addresses that run this code.
- 2026-12-07: written by script from the card of 0x635d75967707f968101cdc3259461deff3ff0bbe.
