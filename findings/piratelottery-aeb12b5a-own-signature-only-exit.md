---
id: piratelottery-aeb12b5a-own-signature-only-exit
format: 2
title: PirateLottery winners whose accounts take real code cannot claim their prize
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the winning ticket's owner moves its own account to real code before claiming.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaeb12b5ab62a49c14e72fb3ad2c0e809a9b446b3'
  name: PirateLottery
  code: verified
  code_url: https://etherscan.io/address/0xaeb12b5ab62a49c14e72fb3ad2c0e809a9b446b3#code
  copies: 2
  family: 5868423f7f310a6d8f152c403d2e95c4
  upgradeable: 'no'
  admin: '0x707b24953da39006c98c2e2e3be355d9d57e9f9b'
value:
  usd: 180
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Winner: get round 6 closed (10 tickets, or a purchase 5 days after its first), then claim before moving
  the account to real code.'
evidence_level: source
checks:
- id: recover
  source: '0xaeb12b5ab62a49c14e72fb3ad2c0e809a9b446b3'
  file: PirateLottery.sol
  line: 308
  has: require(_previousRound.ticketOwners[_ticket] == _recovered
  says: the claim must recover to the ticket's owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: abandon
  source: '0xaeb12b5ab62a49c14e72fb3ad2c0e809a9b446b3'
  file: PirateLottery.sol
  line: 292
  has: require(now >= _currentRound.endDate + MAX_CLAIM_DURATION
  says: an unclaimed prize opens to others after MAX_CLAIM_DURATION
  for:
  - justification
- id: dur
  source: '0xaeb12b5ab62a49c14e72fb3ad2c0e809a9b446b3'
  file: PirateLottery.sol
  line: 56
  has: uint constant MAX_CLAIM_DURATION = 5 days;
  says: the claim window is 5 days
  for:
  - notes
- id: r5
  call: '0xaeb12b5ab62a49c14e72fb3ad2c0e809a9b446b3'
  fn: rounds(uint256)(uint256,uint256,uint256,bytes32,uint256,uint256,uint256,uint256,bool)
  args:
  - '5'
  is:
  - '16'
  - '50000000000000000'
  - '2'
  - '0x68f3638d5e9f0c4cece884fd00a2786c3d074bf0f0be51f8c832366faf179abc'
  - '1719111131'
  - '1719551207'
  - '2'
  - '100000000000000000'
  - 'false'
  says: round 5 is closed with 2 tickets, winner ticket 2, prize 0.1 ETH
  for:
  - what
  - whose
- id: r6
  call: '0xaeb12b5ab62a49c14e72fb3ad2c0e809a9b446b3'
  fn: rounds(uint256)(uint256,uint256,uint256,bytes32,uint256,uint256,uint256,uint256,bool)
  args:
  - '6'
  is:
  - '10'
  - '50000000000000000'
  - '0'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  - '0'
  - '0'
  - '0'
  - 'true'
  says: round 6 is open with no tickets
  for:
  - action
  - what
- id: owner5
  call: '0xaeb12b5ab62a49c14e72fb3ad2c0e809a9b446b3'
  fn: getTicketOwner(uint256,uint256)(address)
  args:
  - '5'
  - '2'
  is: '0x8c7e38abab2e66fe259d9d1b1448e6d2d567f5dc'
  says: the winning round-5 ticket belongs to this player
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaeb12b5ab62a49c14e72fb3ad2c0e809a9b446b3'
  is: '100000000000000000'
  says: the contract holds exactly the 0.1 ETH prize
  for:
  - what
- id: t1-same
  call: '0xaeb12b5ab62a49c14e72fb3ad2c0e809a9b446b3'
  fn: getTicketOwner(uint256,uint256)(address)
  args:
  - '5'
  - '1'
  is: '0x8c7e38abab2e66fe259d9d1b1448e6d2d567f5dc'
  says: round-5 ticket 1 also belongs to the winner
  for:
  - what
- id: t2-same
  call: '0xaeb12b5ab62a49c14e72fb3ad2c0e809a9b446b3'
  fn: getTicketOwner(uint256,uint256)(address)
  args:
  - '5'
  - '2'
  is: '0x8c7e38abab2e66fe259d9d1b1448e6d2d567f5dc'
  says: the winning ticket 2 belongs to the winner
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-aeb12b5a, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: both round-5 tickets belong to the winner 0x8c7e…, so there is no other ticket owner
    who could take an abandoned prize. If the winner gets real code, the prize is locked for good and the lottery
    cannot move past round 6; action: a claim is impossible until round 6 closes (10 tickets, or a purchase more
    than 5 days after its first). The winner, not the team, must get round 6 closed and then claim before migrating
    (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PirateLottery (0.1 ETH, the round-5 prize): a prize is paid only on the winning ticket owner''s
    ECDSA signature (no ERC-1271), and both round-5 tickets belong to the winner, so if that account takes real
    code before claiming the prize locks for good; the owner cannot kill the contract (locked). INFORMATIONAL PQ-16,
    funds-locked. The refuter''s two objections are applied: what-2 no longer says another ticket owner can take
    an abandoned prize, and the action is the winner''s (get round 6 closed, then claim).'
related: []
---

## What happens

A prize is paid only on an ECDSA signature by the winning ticket's owner. The round-5 prize (0.1 ETH) waits until round 6, open and empty, closes. Both round-5 tickets are the winner's: if its account takes real code first, the prize locks for good.

## Evidence

- [claimPrizeForTicket](https://etherscan.io/address/0xaeb12b5ab62a49c14e72fb3ad2c0e809a9b446b3#code) requires the recovered address to equal the ticket's owner.

## Reviewer notes

### Mechanism

claimPrize (line 275) and claimAbondonedPrize (line 289) both call claimPrizeForTicket, which recovers an EIP-712 claim with ecrecover (line 307) and requires it to equal the ticket's recorded owner (line 308). claimAbondonedPrize opens after MAX_CLAIM_DURATION (5 days, lines 56, 292) to any ticket owner of the previous round. At the block roundCount is 6: round 6 is open with 0 tickets, round 5 is closed with 0.1 ETH prize and winning ticket 2, held by 0x8c7e38abab2e66fe259d9d1b1448e6d2d567f5dc (no code), owner of both round-5 tickets. The contract is dormant (no call in 90 days) but anyone can restart it by buying tickets.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or direct-call claim: claimPrizeForTicket has only ecrecover (lines 307-308).
- Ruled out: an owner rescue: killContract needs isLocked false and isLocked() is true.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
