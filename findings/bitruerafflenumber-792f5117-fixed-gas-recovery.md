---
id: bitruerafflenumber-792f5117-fixed-gas-recovery
format: 2
title: BitrueRaffleNumber's fixed 3,000-gas recovery stops every raffle draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas given to the proof's signature check is fixed in code, with no proxy and no setting
  that skips the proof.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x792f511774d083b83f37fe958843e04a46f7efdb'
  name: BitrueRaffleNumber
  code: verified
  code_url: https://etherscan.io/address/0x792f511774d083b83f37fe958843e04a46f7efdb#code
  copies: 2
  family: c51555c098013adcaa7a831fee6abe01
  upgradeable: 'no'
  admin: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
value:
  usd: 481
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Run future raffle draws from a contract that gives the signature recovery all gas, and fund this one no
  further.
evidence_level: source
checks:
- id: gas
  source: '0x792f511774d083b83f37fe958843e04a46f7efdb'
  file: BitrueRaffleNumber.sol
  line: 1109
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x792f511774d083b83f37fe958843e04a46f7efdb'
  file: BitrueRaffleNumber.sol
  line: 948
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: skip
  source: '0x792f511774d083b83f37fe958843e04a46f7efdb'
  file: BitrueRaffleNumber.sol
  line: 1229
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: the callback checks the Ledger proof; a failure takes the empty branch
  for:
  - evidence-2
  - justification
  - what
- id: emit
  source: '0x792f511774d083b83f37fe958843e04a46f7efdb'
  file: BitrueRaffleNumber.sol
  line: 1239
  has: emit newRandomNumber_uint(randomNumber);
  says: only a passed proof publishes a raffle number
  for:
  - evidence-2
  - what
- id: store
  source: '0x792f511774d083b83f37fe958843e04a46f7efdb'
  file: BitrueRaffleNumber.sol
  line: 1246
  has: randomStructs.push(RandomStruct({year:y,month:m,day:da, n1:randomArr[0], n2:randomNumber}));
  says: only a passed proof stores the day's numbers
  for:
  - evidence-2
  - what
- id: ledger
  source: '0x792f511774d083b83f37fe958843e04a46f7efdb'
  file: BitrueRaffleNumber.sol
  line: 1221
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof is set in the constructor
  for:
  - justification
- id: gen
  source: '0x792f511774d083b83f37fe958843e04a46f7efdb'
  file: BitrueRaffleNumber.sol
  line: 1259
  has: function generateN() onlyOwner public payable{
  says: only the owner starts a draw and funds it
  for:
  - action
  - whose
- id: owner
  call: '0x792f511774d083b83f37fe958843e04a46f7efdb'
  fn: owner()(address)
  is: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  is: 758
  says: the owner has sent transactions
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x792f511774d083b83f37fe958843e04a46f7efdb'
  is: '266318479905834800'
  says: ETH held at the block
  for:
  - whose
- id: no-proxy
  storage: '0x792f511774d083b83f37fe958843e04a46f7efdb'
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
- bitruerafflenumber-b4b71bd6-fixed-gas-recovery
---

## What happens

BitrueRaffleNumber draws raffle numbers from a Provable callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 every proof fails and no number is drawn. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x792f511774d083b83f37fe958843e04a46f7efdb#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x792f511774d083b83f37fe958843e04a46f7efdb#code) does nothing on a failed proof; only a passed proof publishes and stores a number.

## Reviewer notes

### Mechanism

The same code family as 0xb4b71bd698422fe8f1d3aaf694a422b45fc425d6: the code differs from that address's in constants only (code hash 0x6fa9f1607525861f33d162ae1cb560e0c8cbcad4618e77aec472c4a7d2edc953), whose card (bitruerafflenumber-b4b71bd6-fixed-gas-recovery) gives the path through the code. 23 of that card's 24 checks are kept here, the source lines found again in this address's own verified source.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code family.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Not kept, and no sentence rests on it: three days of numbers were drawn. Here the same read gives 1.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 2 addresses that run this code.
- 2026-12-07: written by script from the card of 0xb4b71bd698422fe8f1d3aaf694a422b45fc425d6.
