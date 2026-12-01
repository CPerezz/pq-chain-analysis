---
id: contract-edb69fe5-fixed-gas-recovery
format: 2
title: An unnamed Oraclize crate sale's fixed gas blocks a retry of its unopened crate
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a literal call operand and the code is not a proxy; pause, withdraw and ownership
  never touch it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  code: decompiled
  code_url: code/0x1d6a4f494a6a15944b803dff6bd9354d05e1ab1f1a876557a96b1b0a79ede190.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xcfe47bb8f1c6cde04e4ba73a89747e7f62f98b36'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Withdraw the 0.0004 ETH with withdraw() and settle the buyer: the crate opens only if Provable answers
  again.'
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  has: 60006001610bb8f1
  says: the runtime code calls the ecrecover precompile with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: cbgate
  selector: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  fn: __callback(bytes32,string,bytes)
  says: the 3-argument Oraclize proof callback is in the dispatcher
  for:
  - what
- id: notproxy
  code: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  is: contract
  says: the address runs its own code, not a proxy
  for:
  - justification
- id: saleend
  call: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  data: '0x99110d3c'
  is: '0x000000000000000000000000000000000000000000000000000000005a858450'
  says: the sale's end time is 1518699600 (15 February 2018)
  for:
  - what
- id: cbtx
  tx: '0x73c5accf52bb5d386f8c7c6fef9229485d5cdf296232f2d8c9e0abcdf18a2d57'
  to: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  ok: false
  says: Provable answered from 0x2658...2d51 two blocks later (block 5,036,097) and the callback failed
  for:
  - evidence-2
- id: cbthen
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 5036096
  says: 0x2658...2d51 was the registered sender then
  for:
  - evidence-2
- id: tsgate
  bytecode: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  has: 635a8584504210
  says: purchases require block.timestamp below that end time
  for:
  - what
- id: sold
  call: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  fn: cratesSold()(uint32)
  is: '1032'
  says: 1,032 crates counted
  for:
  - what
- id: oldsold
  call: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  fn: oldCratesSold()(uint32)
  is: '1031'
  says: 1,031 of them from before this contract, so one sold here
  for:
  - what
- id: buytx
  tx: '0xe45646dfd148e9f2bbd0b2291531bd92e01bf4f2644396b0379b93942eefd419'
  to: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  ok: true
  says: the crate purchase by 0x5a4d...a0d9 at block 5,036,095 succeeded and queued a Provable query
  for:
  - evidence-2
  - what
  - whose
- id: robots
  call: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  fn: getRobotCountForUser(address)(uint256)
  args:
  - '0x5a4d185c590c5815a070ed62c278e665d137a0d9'
  is: '0'
  says: 'the buyer has no robot: the crate was never opened'
  for:
  - evidence-2
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  is: '400000000000000'
  says: the contract holds 0.0004 ETH
  for:
  - whose
- id: withdraw
  call: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  data: '0x3ccfd60b'
  from: '0xcfe47bb8f1c6cde04e4ba73a89747e7f62f98b36'
  is: 0x
  says: withdraw() succeeds for the owner, sending the whole balance out
  for:
  - action
- id: owner
  call: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  fn: owner()(address)
  is: '0xcfe47bb8f1c6cde04e4ba73a89747e7f62f98b36'
  says: the owner is 0xcfe4...8b36
  for:
  - action
- id: ownercode
  code: '0xcfe47bb8f1c6cde04e4ba73a89747e7f62f98b36'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: myconn
  storage: '0xedb69fe5c154eb74d1a5d48203b43086d812ad77'
  slot: '0x2'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector is 0x3dbd...fcf6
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
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known sender's count at block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the second known sender's count at block 14,000,000 (January 2022)
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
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

Crates open on an Oraclize random number whose proof a 3,000-gas ecrecover checks; EIP-8151 fails every proof. Sales closed in February 2018; its one crate sold is unopened. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- The [runtime code](https://etherscan.io/address/0xedb69fe5c154eb74d1a5d48203b43086d812ad77#code) calls address 1 with a constant 3,000 gas.
- Provable answered the one [crate purchase](https://etherscan.io/tx/0xe45646dfd148e9f2bbd0b2291531bd92e01bf4f2644396b0379b93942eefd419)'s query at block 5,036,097, and that callback failed; the crate has been unopened since February 2018, and EIP-8151 only stops any answer sent again.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly and decompile. purchaseCrate (0xceb2731a) and purchaseCrates (0x36db810a) require block.timestamp < 1518699600 (PUSH4 0x5a858450 TIMESTAMP LT; the getter 0x99110d3c returns it), take the price, refund the excess and send a randomDS query to the Provable connector stored in slot 2 (0x3dbd...fcf6). The callbacks (0x27dc297e, 0x38bbfa50) require msg.sender == the connector's cbAddress(), run the randomDS proof check and only then credit a robot to the buyer stored for the query. Every signature in that proof is recovered through one CALL to address 1 with a literal gas of 3,000 (60006001610bb8f1). At the block cratesSold() is 1,032 and oldCratesSold() 1,031: one crate was sold here, in tx 0xe456...d419 at block 5,036,095 by 0x5a4d...a0d9. Provable answered that query two blocks later (tx 0x73c5...2d57, block 5,036,097) from the then-registered sender 0x2658...2d51, and the callback failed: the buyer's robot count is still 0. No new query can be made: the sale's timestamp gate has passed for good. Under EIP-8151 any future callback's recovery also runs out of gas, so a fresh answer could never be accepted either; the query stays answerable in principle only by a sender the connector's admin registers, so the path is dormant, not closed. withdraw() (owner only) sends the whole balance to the owner, an account without code; it does not open the crate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: not a proxy, not upgradeable, and the 3,000 gas is a literal operand; pause/unpause, withdraw and transferOwnership do not touch it.
- Ruled out: Not-affected (path closed for good): the pending crate's query can still be answered if the connector's admin registers a callback sender, so the path is dormant, not closed.
- Ruled out: An owner withdrawal that fixes it: withdraw() moves the 0.0004 ETH to the owner (checked, succeeds), but the crate stays unopened; this remains CRITICAL.
- Ruled out: PQ-17 as a separate finding: Provable's Ledger key is recovered only inside this same 3,000-gas call; this card covers it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
