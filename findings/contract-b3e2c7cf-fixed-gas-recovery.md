---
id: contract-b3e2c7cf-fixed-gas-recovery
format: 2
title: A gas-fixed proof recovery sits in a function Provable's delivery never calls
status: candidate
severity: CRITICAL
justification: No update path; the recovery is CRITICAL even though Provable's own delivery never reached it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3e2c7cf2c5f1b72386ac82792c8156c698e24d5'
  code: decompiled
  code_url: code/0x7d5f737a2a91d304ab6d906d081038def9a09f49d2c00b1f5b6543adb75e2b60.sol
  copies: 4
  family: 7d0cf8b424b5530cda63b8e35a2250b6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Nobody can upgrade this contract; the deployer can only redeploy. Its ETH leaves only as Provable query
  fees when getRandomNumber is called.
evidence_level: bytecode
checks:
- id: gas-site
  bytecode: '0xb3e2c7cf2c5f1b72386ac82792c8156c698e24d5'
  has: 60006001610bb8f1
  says: a CALL with value 0 to address 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stub
  call: '0xb3e2c7cf2c5f1b72386ac82792c8156c698e24d5'
  data: '0x38bbfa500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'Provable''s proof callback succeeds from any caller with a junk proof: an empty stub that checks nothing'
  for:
  - what
- id: e7-sender
  call: '0xb3e2c7cf2c5f1b72386ac82792c8156c698e24d5'
  data: '0xe7bfd4310000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000'
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  reverts: true
  says: the function holding the recovery, 0xe7bfd431, reverts even for Provable's historical sender
  for:
  - what
- id: rn-zero
  call: '0xb3e2c7cf2c5f1b72386ac82792c8156c698e24d5'
  fn: randomNumber()(uint256)
  is: 0
  says: no random number has ever been stored
  for:
  - what
- id: disp-e7
  bytecode: '0xb3e2c7cf2c5f1b72386ac82792c8156c698e24d5'
  has: 63e7bfd431
  says: 0xe7bfd431 is a dispatcher entry, the function reaching the 3,000-gas recovery
  for:
  - evidence-1
  - what
- id: disp-rn
  bytecode: '0xb3e2c7cf2c5f1b72386ac82792c8156c698e24d5'
  has: 63dbdff2c1
  says: getRandomNumber() is a dispatcher entry
  for:
  - notes
- id: no-proxy
  storage: '0xb3e2c7cf2c5f1b72386ac82792c8156c698e24d5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb3e2c7cf2c5f1b72386ac82792c8156c698e24d5'
  is: '300000000000'
  says: ETH held at the block
  for:
  - notes
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - notes
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not registered at the block
  for:
  - notes
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - notes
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- contract-59c10dff-fixed-gas-recovery
---

## What happens

Provable's callback (0x38bbfa50) is an empty stub here; randomNumber is 0, so it never delivered a number. The 3,000-gas recovery sits only in 0xe7bfd431, reachable only by Provable's registered sender, which is nobody today, though its admin could still register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0xb3e2c7cf2c5f1b72386ac82792c8156c698e24d5#code) calls precompile 0x01 with a constant 3,000 gas inside selector 0xe7bfd431, not Provable's callback.

## Reviewer notes

### Mechanism

The same runtime code as 0x59c10dff7cf241836a341898d3bf8f3130985fbe (code hash 0x7d5f737a2a91d304ab6d906d081038def9a09f49d2c00b1f5b6543adb75e2b60), whose card (contract-59c10dff-fixed-gas-recovery) gives the path through the code. 14 of that card's 14 checks are kept here.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- The questions open on the card of 0x59c10dff7cf241836a341898d3bf8f3130985fbe are open here too.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 4 addresses that run this code.
- 2026-12-07: written by script from the card of 0x59c10dff7cf241836a341898d3bf8f3130985fbe.
