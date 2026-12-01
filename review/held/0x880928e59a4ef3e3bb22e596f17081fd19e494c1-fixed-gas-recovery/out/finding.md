---
id: lottery-880928e5-fixed-gas-recovery
format: 2
title: Lottery's fixed 3,000-gas recovery means no draw can ever pay a winner
status: confirmed
severity: CRITICAL
justification: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  name: Lottery
  code: verified
  code_url: https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 35
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
evidence_level: source
checks:
- id: gas
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  line: 1004
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  line: 840
  for:
  - what
- id: cb
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: function __callback(bytes32 _queryId, string _result, bytes _proof)
  says: the oracle callback draws the winner
  line: 1080
  for:
  - what
- id: fail
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: stage = 3;
  says: a failed proof closes the round without paying
  lines:
  - 1084
  - 1085
  for:
  - evidence-2
  - what
- id: pay
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: winningaddr.transfer(this.balance);
  says: only the success branch pays the balance to the winner
  line: 1091
  for:
  - evidence-2
  - what
- id: fee
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: owner.transfer(this.balance/150);
  says: payout sends the owner 1/150 of the balance, only at stage 1
  line: 1139
  for:
  - notes
- id: stage1
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: if(stage == 1){
  says: payout runs only at stage 1
  line: 1129
  for:
  - notes
- id: timer
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: if(_queryId == queryId1) {stage = 1; return;}
  says: only the oracle's timer callback sets stage 1
  line: 1083
  for:
  - notes
- id: tostage2
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: stage = 2;
  says: payout leaves the round waiting on the random callback
  line: 1140
  for:
  - notes
- id: newgame
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: if((stage == 3)&&(msg.sender == owner)){
  says: a new round starts only from stage 3 and keeps the balance
  line: 1098
  for:
  - notes
- id: stage
  call: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  fn: stage()(uint256)
  is: '2'
  says: the round waits on the random callback
  for:
  - what
- id: n
  call: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  fn: numTickets()(uint256)
  is: '3'
  says: two tickets were sold
  for:
  - what
  - whose
- id: t1
  call: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  fn: tickets(uint256)(address)
  args:
  - 1
  is: '0x8c9bb9c5632309dc9bcc60e2e5a21cc6da7a1079'
  says: first player
  for:
  - what
  - whose
- id: t2
  call: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  fn: tickets(uint256)(address)
  args:
  - 2
  is: '0x947b1b1b9a458f7e7e247ccd363f85a53d829a9d'
  says: second player
  for:
  - what
  - whose
- id: amt
  call: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  fn: bet_amount()(uint256)
  is: '10000000000000000'
  says: each ticket cost 0.01 ETH
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  is: '19212060000000000'
  says: the contract holds 0.0192 ETH, the players' bets less fees
  for:
  - what
  - whose
- id: no-proxy
  storage: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: o1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender nonce in 2021
  for:
  - what
- id: o1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: o2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: second sender in August 2021
  for:
  - what
- id: o2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: second sender in January 2022
  for:
  - what
- id: o2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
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

Lottery pays its balance to a winner only from an Oraclize callback whose proof check recovers a signature. That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and no draw pays. Two players' bets await a draw; the oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code) pays the balance only when the proof passes; a failed proof closes the round unpaid.

## Reviewer notes

### Mechanism

__callback (line 1080) requires the Oraclize callback sender; the round timer's answer (queryId1) sets stage 1 (line 1083). Any other answer goes through oraclize_randomDS_proofVerify__returnCode, whose verifySig calls safer_ecrecover: call(3000, 1, ...) at line 1004, a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, so the call always fails, the proof fails and the callback sets stage 3 without paying (lines 1084-1085); only the success branch sends this.balance to the winner (line 1091). At block 26,438,999 the round is at stage 2 (payout, line 1140, sent the random query and is waiting), with two tickets of 0.01 ETH and 0.0192 ETH held. The owner can start a new round only from stage 3 (line 1098); the balance carries over and that round's draw fails the same way. The only other transfer is payout's 1/150 fee to the owner (line 1139), which needs stage 1, set only by an oracle callback.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another exit for the players' money: the contract has two transfers, the winner's (line 1091) and the owner's 1/150 fee (line 1139), and no selfdestruct.
- Ruled out: the failure being handled: a failed proof sets stage 3 and pays nobody; the balance waits for a later draw that fails the same way.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
