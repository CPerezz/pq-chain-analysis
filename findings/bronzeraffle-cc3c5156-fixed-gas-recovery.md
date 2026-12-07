---
id: bronzeraffle-cc3c5156-fixed-gas-recovery
format: 2
title: BronzeRaffle's RandomDS draw fails under EIP-8151; the owner can use Qrng
status: candidate
severity: LOW
justification: The 3,000 gas is fixed, but the live owner can select the Qrng source, which has no proof check (selected
  now).
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  name: BronzeRaffle
  code: verified
  code_url: https://etherscan.io/address/0xcc3c51568f7897ec3682b3985f209a6e466d1bc4#code
  copies: 3
  family: d75f15fc875518b24af607ba30f058d8
  admin: '0x9ffc7dc18320ba388852456209ca4a9caef4967b'
value:
  usd: 45
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: gas
  source: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  file: BronzeRaffle.sol
  line: 475
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  file: BronzeRaffle.sol
  line: 445
  has: if (address(keccak256(pubkey)) == signer) {
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: fail
  source: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  file: BronzeRaffle.sol
  line: 880
  has: RandomProofFailed(queryId, gameId, now);
  says: a failed proof only emits an event and chooses no winner
  for:
  - what
- id: dsquery
  source: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  file: BronzeRaffle.sol
  line: 951
  has: oraclizeData.oraclize_newRandomDSQuery(0, randomBytes, callbackGas);
  says: the RandomDS source sends a proof-carrying random query
  for:
  - what
- id: qrngquery
  source: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  file: BronzeRaffle.sol
  line: 954
  has: oraclizeData.oraclize_query("URL","json(https://qrng.anu.edu.au/API/jsonI.php?length=1&type=hex16&size=32).data[0]",
    callbackGas);
  says: the Qrng source sends a URL query
  for:
  - justification
- id: setsrc
  source: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  file: BronzeRaffle.sol
  line: 1040
  has: randomSource = RandomSource.Qrng;
  says: updateRandomSource selects Qrng for any value but 1
  for:
  - evidence-2
  - justification
  - what
- id: qrngproof
  source: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  file: BronzeRaffle.sol
  line: 1053
  has: oraclizeData.oraclize_setProof(0x00);
  says: under Qrng the contract asks for no proof
  for:
  - evidence-2
  - justification
  - what
- id: enum
  source: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  file: BronzeRaffle.sol
  line: 768
  has: enum RandomSource { RandomDS, Qrng }
  says: source 1 is Qrng
  for:
  - justification
  - what
- id: refund
  source: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  file: BronzeRaffle.sol
  line: 919
  has: holder.purchaser.transfer(uint256(holder.count).mul(ticketPrice));
  says: forceRefund pays each ticket holder back
  for:
  - notes
- id: src1
  call: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  fn: randomSource()(uint8)
  is: '1'
  says: the Qrng source is selected at the block
  for:
  - justification
  - what
- id: srcowner
  call: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  from: '0x9ffc7dc18320ba388852456209ca4a9caef4967b'
  is: 0x
  says: the owner can select the Qrng source at the block
  data: '0xe9b1f1ce0000000000000000000000000000000000000000000000000000000000000000'
  for:
  - evidence-2
  - justification
  - what
- id: srcplain
  call: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a plain address cannot
  data: '0xe9b1f1ce0000000000000000000000000000000000000000000000000000000000000000'
  for:
  - justification
- id: refundowner
  call: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  from: '0x9ffc7dc18320ba388852456209ca4a9caef4967b'
  is: 0x
  says: the owner can refund the tickets at the block
  data: '0xbd7427f8'
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  is: '25000000000000000'
  says: ETH held at the block
  for:
  - notes
- id: owner
  call: '0xcc3c51568f7897ec3682b3985f209a6e466d1bc4'
  fn: owner()(address)
  is: '0x9ffc7dc18320ba388852456209ca4a9caef4967b'
  says: the owner
  for:
  - justification
- id: ownercode
  code: '0x9ffc7dc18320ba388852456209ca4a9caef4967b'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: ownernonce
  nonce: '0x9ffc7dc18320ba388852456209ca4a9caef4967b'
  is: 53
  says: the owner has sent transactions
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
- silverraffle-21594a9c-fixed-gas-recovery
---

## What happens

BronzeRaffle checks a RandomDS draw's proof with a fixed 3,000-gas ecrecover; under EIP-8151 that draw pays no one. The owner can pick the Qrng source, with no proof; it is picked. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xcc3c51568f7897ec3682b3985f209a6e466d1bc4#code) calls the precompile with a fixed 3,000 gas.
- [updateRandomSource](https://etherscan.io/address/0xcc3c51568f7897ec3682b3985f209a6e466d1bc4#code) lets the owner switch to the Qrng source and sets no proof.

## Reviewer notes

### Mechanism

The same code family as 0x21594a9ce1c290915242e6aa9c8d29c34eb7f9eb: the code differs from that address's in constants only (code hash 0x7f07ed3b2bda52201592844bfa3c235550ae67c70db4d2f26ea1b8d161ecc399), whose card (silverraffle-21594a9c-fixed-gas-recovery) gives the path through the code. 28 of that card's 30 checks are kept here, the source lines found again in this address's own verified source.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code family.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0x21594a9ce1c290915242e6aa9c8d29c34eb7f9eb, because this address answers differently: the action, whose money it is. What holds here in their place?
- There: three tickets are sold in the current game. Here the same read gives 1.
- There: a ticket costs 0.05 ETH. Here the same read gives 20000000000000000.
- There: ETH held at the block. Here the same read gives 25000000000000000.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 3 addresses that run this code.
- 2026-12-07: written by script from the card of 0x21594a9ce1c290915242e6aa9c8d29c34eb7f9eb.
