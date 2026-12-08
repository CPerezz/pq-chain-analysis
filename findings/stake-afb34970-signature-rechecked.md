---
id: stake-afb34970-signature-rechecked
format: 2
title: ROOK stake spends stop settling once a staker's account takes real code
status: confirmed
severity: CRITICAL
justification: A staker who moves to real code voids its signed spends; ROOK is excluded from the operator's rescue.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xafb3497035be453b26c7ef548093c87d99e64324'
  name: Stake
  code: verified
  code_url: https://etherscan.io/address/0xafb3497035be453b26c7ef548093c87d99e64324#code
  copies: 3
  family: 02357b41e9cfbf0ee4c3d2f9a6b334d6
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Settle every held staker commitment promptly, and deploy a version that asks stakers with real code through
  ERC-1271.
evidence_level: source
checks:
- id: staked
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  line: 1095
  has: stakedAmount[msg.sender] += _amount;
  says: ROOK sent in by stake is credited to the staker
  for:
  - what
  - whose
- id: settle-staker
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  lines:
  - 1142
  - 1145
  has: require(recoveredStakeAddress == commitment.stakeAddress, "recovered address is not the stake address");
  says: settling a commitment requires the recovered staker signature to match the stake address
  for:
  - evidence-1
  - justification
  - what
- id: settle-coordinator
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  line: 1149
  has: require(recoveredCoordinatorAddress == coordinator, "recovered address is not the coordinator");
  says: the same commitment must also carry the coordinator's signature
  for:
  - what
- id: settle-anyone
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  line: 1127
  has: used by the coordinator or users to settle spent stake
  says: settleSpentStake is meant to be called by the coordinator or users, with no caller check
  for:
  - action
- id: timelock-staker
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  lines:
  - 1184
  - 1187
  has: require(recoveredStakeAddress == _commitment.stakeAddress, "recovered address is not the stake address");
  says: the timelocked withdrawal and the coordinator's challenge require the staker's signature
  for:
  - evidence-2
  - what
- id: instant-staker
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  lines:
  - 1246
  - 1249
  has: require(recoveredStakeAddress == _commitment.stakeAddress, "recovered address is not the stake address");
  says: the instant withdrawal requires the staker's signature
  for:
  - evidence-2
  - what
- id: rook-unrecoverable
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  line: 1070
  has: blacklistRecoverableToken(address(ROOK));
  says: ROOK is excluded from the operator's token rescue at deployment
  for:
  - evidence-2
  - justification
  - what
- id: rescue-blacklist
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  lines:
  - 920
  - 923
  has: '!recoverableTokensBlacklist[_token],'
  says: recoverTokens refuses a blacklisted token
  for:
  - justification
- id: claim-pay
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  line: 1287
  has: ROOK.safeTransfer(_claimAddress, claimAmount);
  says: claimable ROOK is paid to claimers
  for:
  - whose
- id: rook-balance
  call: '0xfa5047c9c78b8877af97bdcb85db743fd7313d4a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xafb3497035be453b26c7ef548093c87d99e64324'
  is: '2045886168132600612'
  says: the contract holds about 2.05 ROOK
  for:
  - what
- id: claimable
  call: '0xafb3497035be453b26c7ef548093c87d99e64324'
  fn: totalClaimableAmount()(uint256)
  is: '2004949643082654609'
  says: about 2.00 ROOK is booked as claimable
  for:
  - notes
- id: no-1271
  bytecode: '0xafb3497035be453b26c7ef548093c87d99e64324'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - what
- id: coordinator
  storage: '0xafb3497035be453b26c7ef548093c87d99e64324'
  slot: '0x2'
  is: '0x0000000000000000000000003a8f4dff08c45814d730b5f6b268ad8378bebb36'
  says: the coordinator is 0x3a8f4dff…
  for:
  - notes
- id: coordinator-eoa
  code: '0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
  is: empty
  says: the coordinator has no code
  for:
  - notes
- id: coordinator-operator
  call: '0xafb3497035be453b26c7ef548093c87d99e64324'
  fn: isOperator(address)(bool)
  args:
  - '0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
  is: 'true'
  says: the coordinator holds the operator role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-afb34970, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Rook Stake: stakers'' ROOK is held here; each staker and the coordinator co-sign spends off chain,
    and settleSpentStake, initiateTimelockedWithdrawal (the coordinator''s challenge included) and executeInstantWithdrawal
    recover the staker''s own ECDSA signature later on chain. A staker whose account takes real code voids spends
    already served. Kept as PQ-15 CRITICAL: a party that relied on a signature loses, no proxy or upgrade, and ROOK
    is excluded from the operator''s token rescue. The refuter agreed with every part. Correction: I removed the
    author''s one question (whether any staker channel is still open; about 0.041 ROOK is not booked as claimable),
    on which no sentence of the card depends: value and activity decide neither the card nor its rating, so the
    card is confirmed.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleSpentStake (Stake.sol:1145), the coordinator challenge (1187) and the withdrawals (1249) recheck the staker's ECDSA signature with no ERC-1271 path; ROOK is blacklisted from rescue (1070)"
  claims: "6847a9afa4c74b08013cc71dc35b543936f38d9cfbe6db4266dccb91d70306aa"
related: []
---

## What happens

It holds stakers' ROOK; each staker and the coordinator co-sign spends off chain, and settling them later rechecks the staker's ECDSA signature. A staker whose account takes real code voids spends already served (an EIP-7702 delegation keeps working), and its stake stays locked.

## Evidence

- [settleSpentStake](https://etherscan.io/address/0xafb3497035be453b26c7ef548093c87d99e64324#code) recovers the staker's signature and requires it to match the stake address.
- [initiateTimelockedWithdrawal and executeInstantWithdrawal](https://etherscan.io/address/0xafb3497035be453b26c7ef548093c87d99e64324#code) also need the staker's ECDSA signature; ROOK is excluded from the rescue.

## Reviewer notes

### Mechanism

A staker stakes ROOK (stake, lines 1090-1097). Off chain the staker and the coordinator co-sign StakeCommitments holding the cumulative stake spent; the service is delivered against them. settleSpentStake (lines 1128-1164), callable by anyone, recovers both signatures with OpenZeppelin ECDSA (ecrecover) and requires the first to equal commitment.stakeAddress (line 1145) and the second to equal the stored coordinator (line 1149); the spent amount then accrues to totalClaimableAmount, from which claim (lines 1270-1289) pays users on the claim generator's signature. The coordinator's challenge of a withdrawal in initiateTimelockedWithdrawal (lines 1169-1211) rechecks the same staker signature (line 1187), as does executeInstantWithdrawal (line 1249). Under EIP-8151 a staker whose account has real code recovers to nothing, so every commitment it signed fails to settle, and its own withdrawal paths fail too. ROOK is blacklisted from recoverTokens in the constructor (line 1070) and no function removes it from the blacklist. The contract is not a proxy. At the block it holds 2.0459 ROOK, of which 2.0049 ROOK is booked as totalClaimableAmount; the coordinator and claim generator are both the EOA 0x3a8f4dff08c45814d730b5f6b268ad8378bebb36, which also holds the operator and admin roles.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: taken back without migrating: a staker can start a timelocked withdrawal with an older commitment only if it is the caller (line 1173), and while the 7-day timelock runs (line 1203) the coordinator can restart it with a newer commitment (lines 1172-1181), so the staker cannot take back served spends alone.
- Ruled out: an ERC-1271 path: the runtime code has no isValidSignature selector (1626ba7e absent).
- Ruled out: the coordinator and claim generator keys: both are the EOA 0x3a8f4dff… (no code), which holds the operator role and can replace them (updateCoordinatorAddress, updateClaimGeneratorAddress); that is a separate rotate-before-migrating notice.
- Ruled out: the staker's own locked stake when it migrates is a separate own-signature-only-exit notice, not folded in here.
- Ruled out: a template match: this is Stake (verified source, ROOK constant), not the PaymentChannels code of family f37d66cc; the mechanism was read from this address's own source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
