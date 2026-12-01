---
id: contract-fcd61090-fixed-gas-recovery
format: 2
title: Random-number contract's fixed 3,000-gas recovery rejects every Provable answer
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a constant in the code, which has no proxy and no owner function to change the proof
  check.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcd61090654e690801a64abf123171379f514d0b'
  code: decompiled
  code_url: code/0x8c9e59b3bc4495c00d8cfe1005d5fdc7c0a03db2b3bd837a22fa995b87155d03.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xfcd61090654e690801a64abf123171379f514d0b'
  has: 6001610bb8f1
  says: 'PUSH1 1, PUSH2 3000, CALL: the precompile gets a fixed 3,000 gas'
  for:
  - evidence-1
  - justification
  - what
- id: key
  bytecode: '0xfcd61090654e690801a64abf123171379f514d0b'
  has: 7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the Ledger key of Provable's random-number proof is a constant in the code
  for:
  - what
- id: cb
  selector: '0xfcd61090654e690801a64abf123171379f514d0b'
  fn: __callback(bytes32,string,bytes)
  says: the code has Provable's proof callback
  for:
  - justification
  - what
- id: cbx
  call: '0xfcd61090654e690801a64abf123171379f514d0b'
  fn: __callback(bytes32,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - x
  - '0x4c50010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: a callback from an address that is not Provable's sender reverts
  for:
  - evidence-2
- id: failret
  call: '0xfcd61090654e690801a64abf123171379f514d0b'
  fn: __callback(bytes32,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - x
  - '0x4c50010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000000'
  is: ''
  says: a callback with a failing proof, simulated from the zero address (unregistered sender's check value), returns
    without reverting
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0xfcd61090654e690801a64abf123171379f514d0b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: upd
  selector: '0xfcd61090654e690801a64abf123171379f514d0b'
  fn: update()
  says: update sends a new random query
  for:
  - justification
- id: rand
  call: '0xfcd61090654e690801a64abf123171379f514d0b'
  fn: rand()(uint256)
  is: '70583054782800412'
  says: the last random number stored
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfcd61090654e690801a64abf123171379f514d0b'
  is: '2802000000000000'
  says: ETH held at the block
  for:
  - notes
- id: cbtx
  tx: '0x80020ef6b2285193f7c678a3156b30f858a456a3392f40b0dc985d398cd3eb98'
  to: '0xfcd61090654e690801a64abf123171379f514d0b'
  ok: true
  says: a past Provable proof callback to this contract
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related: []
---

## What happens

This contract stores random numbers from Provable after a proof check that gives ecrecover a fixed 3,000 gas; under EIP-8151 every proof fails and the callback stores nothing. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [The code](https://etherscan.io/address/0xfcd61090654e690801a64abf123171379f514d0b#code) calls the precompile with a fixed 3,000 gas (PUSH2 0x0bb8 before the CALL to address 1).
- [__callback](https://etherscan.io/address/0xfcd61090654e690801a64abf123171379f514d0b#code) returns without a new number when the proof fails.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompiler. The dispatcher has five functions: getBalance, rand, update (sends a Provable random query paid from the balance), and the two __callback variants. __callback(bytes32,string,bytes) checks the Provable sender, then verifies the random-number proof; the proof's signatures, including Provable's Ledger key (a constant in the code), are recovered through one call to the precompile at pc 0x3172 with a constant gas of 3,000 (6001 610bb8 f1). Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, and every proof fails. A simulated callback with a failing proof returns without reverting, so no new number is stored. The code has no proxy and no owner or setter: nothing can change the gas or the proof type. The 0.0028 ETH balance only pays query fees through update; the plain receive function accepts ETH from anyone. Past callbacks came from Provable's first known sender (tx 0x80020e..., block 5,312,754).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no proxy (EIP-1967 slot empty) and the dispatcher has no owner, setter or upgrade function.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
