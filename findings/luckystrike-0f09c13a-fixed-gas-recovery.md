---
id: luckystrike-0f09c13a-fixed-gas-recovery
format: 2
title: LuckyStrike's fixed 3,000-gas recovery stops every jackpot draw
status: candidate
severity: CRITICAL
justification: A fixed gas amount in code with no upgrade path; draws fail from activation.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f09c13aa657af7a9f2374380b8dc56bf791e2b7'
  name: LuckyStrike
  code: verified
  code_url: https://etherscan.io/address/0x0f09c13aa657af7a9f2374380b8dc56bf791e2b7#code
  copies: 2
  family: 1ab8a524d80fff349ff9eb286a2362cb
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
evidence_level: source
checks:
- id: gas
  source: '0x0f09c13aa657af7a9f2374380b8dc56bf791e2b7'
  file: LuckyStrike.sol
  line: 1326
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x0f09c13aa657af7a9f2374380b8dc56bf791e2b7'
  file: LuckyStrike.sol
  line: 1160
  has: if (address(sha3(pubkey)) == signer) return true;
  says: the proof's signatures are accepted only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x0f09c13aa657af7a9f2374380b8dc56bf791e2b7'
  file: LuckyStrike.sol
  line: 2141
  has: require(msg.sender == oraclize_cbAddress());
  says: only the Oraclize callback sender delivers a draw
  for:
  - justification
  - what
- id: fail
  source: '0x0f09c13aa657af7a9f2374380b8dc56bf791e2b7'
  file: LuckyStrike.sol
  line: 2147
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: a failed proof check takes the failure branch, which pays nothing
  for:
  - evidence-2
  - justification
  - what
- id: zero
  source: '0x0f09c13aa657af7a9f2374380b8dc56bf791e2b7'
  file: LuckyStrike.sol
  line: 2195
  has: lastJackpotSumWon[jackpotType] = lastJackpotSumWon[jackpotType].add(sum[jackpotType]);
  says: only the success branch moves the jackpot pool to the winner
  for:
  - evidence-2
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
- luckystrike-bfb45549-fixed-gas-recovery
---

## What happens

LuckyStrike pays jackpots only from an Oraclize callback that checks a proof by ecrecover. It gets a fixed 3,000 gas, so under EIP-8151 the pools are never paid. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x0f09c13aa657af7a9f2374380b8dc56bf791e2b7#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x0f09c13aa657af7a9f2374380b8dc56bf791e2b7#code) treats a failed proof as a failed draw; only a passing draw moves the jackpot pool to a winner.

## Reviewer notes

### Mechanism

The same runtime code as 0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9 (code hash 0xfe8f9a3dbda52dcec3bb58175cc2e27df6a6f244f10d9934d6c7baec83d4149e), whose card (luckystrike-bfb45549-fixed-gas-recovery) gives the path through the code. 16 of that card's 20 checks are kept here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9, because this address answers differently: whose money it is, the impact. What holds here in their place?
- There: daily jackpot pool. Here the same read gives 0.
- There: weekly jackpot pool. Here the same read gives 0.
- There: monthly jackpot pool. Here the same read gives 0.
- There: yearly jackpot pool, from players' tickets. Here the same read gives 0.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 2 addresses that run this code.
- 2026-12-07: written by script from the card of 0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9.
