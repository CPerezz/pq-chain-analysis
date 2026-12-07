---
id: line-809fbbd4-fixed-gas-recovery
format: 2
title: Line's fixed 3,000-gas proof check stops every spin from paying for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy and no setting that changes the proof type.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  name: Line
  code: verified
  code_url: https://etherscan.io/address/0x809fbbd44d3109822d2fe0aa93687c290b08b484#code
  copies: 3
  family: dff94c2a6246d4f784fb55b68c6f26f7
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: gas
  source: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  file: Line.sol
  line: 1184
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  file: Line.sol
  line: 1020
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: key
  source: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  file: Line.sol
  line: 1057
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the fixed Ledger key is checked through the same verifySig and recovery call
  for:
  - notes
- id: cb
  source: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  file: Line.sol
  line: 1372
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) public {
  says: the oracle callback settles each spin
  for:
  - what
- id: skip
  source: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  file: Line.sol
  lines:
  - 1374
  - 1376
  has: '// TODO:'
  says: 'a failed Ledger proof takes an empty branch: the callback returns without paying'
  for:
  - evidence-2
  - what
- id: pay
  source: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  file: Line.sol
  line: 1382
  has: revealResult(randomNumber%345 + 100, _queryId);
  says: only a passed proof reveals and pays a spin
  for:
  - evidence-2
  - what
- id: spin
  source: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  file: Line.sol
  lines:
  - 1357
  - 1363
  has: bytes32 queryId = requestRandom();
  says: any ETH sent to the contract is a spin that sends a random query; no pause exists
  for:
  - what
- id: setproof
  source: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  file: Line.sol
  line: 1397
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set once, in the constructor
  for:
  - justification
- id: resetsrc
  source: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  file: Line.sol
  lines:
  - 1352
  - 1354
  has: owner.transfer(this.balance);
  says: reset sends the whole balance to the owner
  for:
  - notes
- id: no-proxy
  storage: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: owner
  storage: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  slot: '0x5'
  is: '0x00000000000000000000000031dcbe3bb4bdbf6c0787d57afb00aea2f0c4bdbb'
  says: the private owner variable
  for:
  - notes
- id: ownercode
  code: '0x31dcbe3bb4bdbf6c0787d57afb00aea2f0c4bdbb'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x31dcbe3bb4bdbf6c0787d57afb00aea2f0c4bdbb'
  is: 55
  says: the owner has sent transactions
  for:
  - notes
- id: reset-owner
  call: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  data: '0xd826f88f'
  from: '0x31dcbe3bb4bdbf6c0787d57afb00aea2f0c4bdbb'
  is: 0x
  says: the owner can withdraw the balance with reset()
  for:
  - notes
- id: reset-plain
  call: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  data: '0xd826f88f'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  is: '1261191034561389'
  says: ETH held at the block
  for:
  - notes
- id: players
  storage: '0x809fbbd44d3109822d2fe0aa93687c290b08b484'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the player list has two entries after the empty first slot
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
related:
- line-2a7f996c-fixed-gas-recovery
---

## What happens

Line pays spins in a Provable callback that gives ecrecover a fixed 3,000 gas; under EIP-8151 no proof passes and no spin pays. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x809fbbd44d3109822d2fe0aa93687c290b08b484#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x809fbbd44d3109822d2fe0aa93687c290b08b484#code) does nothing when the Ledger proof fails; only a passed proof reveals and pays a spin.

## Reviewer notes

### Mechanism

The same code family as 0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b: the code differs from that address's in constants only (code hash 0xf7c4bf0763bf141e2aa55f237c9a4ea11230d73e9d8fc0e46542c29e1ada186b), whose card (line-2a7f996c-fixed-gas-recovery) gives the path through the code. 28 of that card's 38 checks are kept here, the source lines found again in this address's own verified source.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code family.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b, because this address answers differently: the reviewed address's own state in What happens, Evidence bullet 3, the action, whose money it is. What holds here in their place?
- There: the first player's (the owner's) latest spin has its result. Here the same read gives 435.
- There: the second player's latest spin has its result. Here the same read gives 0.
- There: a proof callback (0x38bbfa50) to this contract in 2019, sent by 0x000042425e06b0b1e8e20a811c91d6864608324b. Here the same read gives block 7,263,209, to 0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b, succeeded.
- There: the proof callback (0x38bbfa50) for the second spin, block 7,265,428, sent by 0x00004242f4449d49ec9c64ad6f9385a56b2a6297. Here the same read gives block 7,265,428, to 0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b, succeeded.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 3 addresses that run this code.
- 2026-12-07: written by script from the card of 0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b.
