---
id: guessgame-c118ff47-fixed-gas-recovery
format: 2
title: GuessGame bets can never be settled once EIP-8151 raises the recovery cost
status: candidate
severity: CRITICAL
justification: Every randomness proof will fail under EIP-8151, and the contract has no upgrade or setting that
  could fix it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc118ff4762bd568231678918f6c888dda7d6446a'
  name: GuessGame
  code: verified
  code_url: https://etherscan.io/address/0xc118ff4762bd568231678918f6c888dda7d6446a#code
  copies: 2
  family: 9b92410f0fb30b924d7631e90b2d0bc2
  upgradeable: 'no'
  admin: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Stop taking bets before EIP-8151 activates, and withdraw what the contract holds; its code cannot be changed.
evidence_level: source
checks:
- id: fixed-gas
  source: '0xc118ff4762bd568231678918f6c888dda7d6446a'
  file: GuessGame.sol
  line: 1273
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the signature precompile a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas-bytecode
  bytecode: '0xc118ff4762bd568231678918f6c888dda7d6446a'
  has: 60006001610bb8f1
  says: the deployed code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback-proof
  source: '0xc118ff4762bd568231678918f6c888dda7d6446a'
  file: GuessGame.sol
  lines:
  - 1511
  - 1518
  has: require(oraclize_randomDS_proofVerify__returnCode(
  says: the callback that settles a bet reverts unless the randomness proof passes
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0xc118ff4762bd568231678918f6c888dda7d6446a'
  file: GuessGame.sol
  lines:
  - 1672
  - 1675
  has: function withdraw(uint amount) external onlyOwner {
  says: the owner can withdraw any amount of ETH the contract holds
  for:
  - action
  - evidence-2
  - what
  - whose
- id: owner-deposit
  source: '0xc118ff4762bd568231678918f6c888dda7d6446a'
  file: GuessGame.sol
  line: 1480
  has: if (msg.sender == owner) return;
  says: the owner's ETH sent to play stays as the game's bankroll
  for:
  - whose
- id: play-balance
  source: '0xc118ff4762bd568231678918f6c888dda7d6446a'
  file: GuessGame.sol
  line: 1482
  has: address(this).balance >= maxPrize + valueReserved
  says: a player's bet is accepted only while the balance covers the top prize
  for:
  - whose
- id: no-proxy
  storage: '0xc118ff4762bd568231678918f6c888dda7d6446a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xc118ff4762bd568231678918f6c888dda7d6446a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: owner
  call: '0xc118ff4762bd568231678918f6c888dda7d6446a'
  fn: owner()(address)
  is: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  says: the owner at the block
  for:
  - action
- id: owner-nonce
  nonce: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  is: 36
  says: the owner is an account that has sent transactions
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc118ff4762bd568231678918f6c888dda7d6446a'
  is: 0
  says: it holds no ETH at the block
  for:
  - what
- id: oraclize-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known Oraclize callback sender's count at block 12,000,000
  for:
  - what
- id: oraclize-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the block: it sent nothing since'
  for:
  - what
- id: oraclize-b-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second known Oraclize callback sender's count in August 2021
  for:
  - what
- id: oraclize-b-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oraclize-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the block: it sent nothing since January 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews: []
related:
- guessgame-1d02f74c-fixed-gas-recovery
---

## What happens

GuessGame pays a bet only after the oracle's randomness proof passes; it checks the signatures with a fixed 3,000 gas. Under EIP-8151 that always fails: new bets never pay, and their stakes stay for the owner to withdraw. It holds no ETH; the oracle's known senders are silent since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xc118ff4762bd568231678918f6c888dda7d6446a#code) calls the signature precompile with a constant 3,000 gas.
- [__callback](https://etherscan.io/address/0xc118ff4762bd568231678918f6c888dda7d6446a#code) reverts unless the proof passes, and only the owner's withdraw moves ETH otherwise.

## Reviewer notes

### Mechanism

The same code family as 0x1d02f74ca991e415916afab11c4d853784df8d9e (code hash 0x73baca7b525f7825ba18396ccd045dd1f2905967aaecd390f03f9a1943a2e58b), whose reviewed card (guessgame-1d02f74c-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (owner, balance) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (guessgame-1d02f74c-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
