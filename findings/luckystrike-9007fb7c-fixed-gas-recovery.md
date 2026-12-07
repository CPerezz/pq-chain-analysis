---
id: luckystrike-9007fb7c-fixed-gas-recovery
format: 2
title: LuckyStrike's fixed 3,000-gas recovery stops every jackpot draw for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  name: LuckyStrike
  code: verified
  code_url: https://etherscan.io/address/0x9007fb7c101c1bad766099fc57dcb40bd071a16f#code
  copies: 7
  family: 2827ac7bf319221dc45217f819e703bb
  upgradeable: 'no'
  admin: '0xf732628f2757a880a5d73b19fb98bc61c1950d81'
value:
  usd: 45
  basis: held
activity:
  txs_90d: 0
evidence_level: source
checks:
- id: gas
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  line: 1328
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  line: 1162
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  line: 2019
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) public {
  says: the oracle callback is the only path to a jackpot draw
  for:
  - what
- id: revert
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  lines:
  - 2023
  - 2025
  has: revert();
  says: a failed proof reverts the whole callback
  for:
  - evidence-2
  - what
- id: pay
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  line: 2053
  has: winner.transfer(sum[jackpotType]);
  says: only the success branch pays a jackpot pool to its winner
  for:
  - evidence-2
  - what
- id: nootherpay
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  line: 2072
  has: sum[jackpotType] = 0;
  says: the pool is cleared only in that same success branch
  for:
  - what
- id: play
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  line: 1917
  has: prize = allocateSum(playerBet, loser);
  says: instant-game bets keep adding to the jackpot pools regardless of a pending draw
  for:
  - notes
- id: no-proxy
  storage: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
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
- luckystrike-56c66952-fixed-gas-recovery
---

## What happens

LuckyStrike pays its jackpot pools only via an Oraclize callback that checks a proof by ecrecover. It gets a fixed 3,000 gas, so under EIP-8151 it fails; no other function pays. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x9007fb7c101c1bad766099fc57dcb40bd071a16f#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x9007fb7c101c1bad766099fc57dcb40bd071a16f#code) reverts on a failed proof; only the success branch pays a jackpot pool to its winner.

## Reviewer notes

### Mechanism

The same code family as 0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c: the code differs from that address's in constants only (code hash 0x117063106fb4081e9529c9c7b13f6d6e1ae30700e7416ec60d2b1b995841846c), whose card (luckystrike-56c66952-fixed-gas-recovery) gives the path through the code. 19 of that card's 23 checks are kept here, the source lines found again in this address's own verified source.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code family.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c, because this address answers differently: whose money it is, the impact. What holds here in their place?
- There: daily jackpot pool. Here the same read gives 0.
- There: weekly jackpot pool. Here the same read gives 0.
- There: monthly jackpot pool. Here the same read gives 0.
- There: yearly jackpot pool, from players' bets. Here the same read gives 0.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 7 addresses that run this code.
- 2026-12-07: written by script from the card of 0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c.
