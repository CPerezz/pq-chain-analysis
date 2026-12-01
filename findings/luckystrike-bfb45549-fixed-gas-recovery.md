---
id: luckystrike-bfb45549-fixed-gas-recovery
format: 2
title: LuckyStrike's fixed 3,000-gas recovery stops every jackpot draw
status: confirmed
severity: CRITICAL
justification: A fixed gas amount in code with no upgrade path; draws fail from activation.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  name: LuckyStrike
  code: verified
  code_url: https://etherscan.io/address/0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9#code
  copies: 2
  family: 1ab8a524d80fff349ff9eb286a2362cb
  upgradeable: 'no'
  admin: '0x0bbab60c495413c870f8cabf09436bee9fe3542f'
value:
  usd: 2070
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
evidence_level: source
checks:
- id: gas
  source: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  file: LuckyStrike.sol
  line: 1326
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  file: LuckyStrike.sol
  line: 1160
  has: if (address(sha3(pubkey)) == signer) return true;
  says: the proof's signatures are accepted only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  file: LuckyStrike.sol
  line: 2141
  has: require(msg.sender == oraclize_cbAddress());
  says: only the Oraclize callback sender delivers a draw
  for:
  - justification
  - what
- id: fail
  source: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  file: LuckyStrike.sol
  line: 2147
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: a failed proof check takes the failure branch, which pays nothing
  for:
  - evidence-2
  - justification
  - what
- id: zero
  source: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  file: LuckyStrike.sol
  line: 2195
  has: lastJackpotSumWon[jackpotType] = lastJackpotSumWon[jackpotType].add(sum[jackpotType]);
  says: only the success branch moves the jackpot pool to the winner
  for:
  - evidence-2
  - what
- id: s1
  call: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  fn: sum(uint8)(uint256)
  args:
  - 1
  is: '5500000000000000'
  says: daily jackpot pool
  for:
  - whose
- id: s2
  call: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  fn: sum(uint8)(uint256)
  args:
  - 2
  is: '3480000000000000'
  says: weekly jackpot pool
  for:
  - whose
- id: s3
  call: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  fn: sum(uint8)(uint256)
  args:
  - 3
  is: '58380000000000000'
  says: monthly jackpot pool
  for:
  - whose
- id: s4
  call: '0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9'
  fn: sum(uint8)(uint256)
  args:
  - 4
  is: '382320000000000000'
  says: yearly jackpot pool, from players' tickets
  for:
  - whose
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
reviews:
- who: r-bfb45549, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: LuckyStrike: every recovery forwards a fixed 3,000 gas, below the new price, and nothing can upgrade
    it, so under EIP-8151 no jackpot draw passes and the 0.4495 ETH in its pools stays locked. PQ-14, CRITICAL (gas
    fixed in code, no update path). Action empty: nobody can fix it. Refuter agreed with no objection.'
related: []
---

## What happens

LuckyStrike pays its jackpots when an Oraclize callback brings a random value whose proof it checks by signature recovery. Each recovery gets a fixed 3,000 gas, so under EIP-8151 every check fails and the jackpot pools are never paid. The oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9#code) treats a failed proof as a failed draw; only a passing draw moves the jackpot pool to a winner.

## Reviewer notes

### Mechanism

__callback (lines 2139-2222) requires the Oraclize callback sender, then oraclize_randomDS_proofVerify__returnCode verifies the Ledger proof through verifySig (lines 1139-1165), which calls safer_ecrecover; that function calls address 1 with gas 3000 (line 1326). Under EIP-8151 a successful recovery costs 3,200 to 6,100 gas, so the call fails, verifySig returns false and __callback takes the failure branch (line 2147): it counts the failure and clears jackpotPlayIsRunning, but sum[jackpotType] stays. Only the success branch moves sum[1..4] (lines 2195, 2215). At block 26,438,999 the four pools hold 0.4495 ETH of the contract's 1.1472 ETH. The contract has no proxy and no upgrade path. The Oraclize senders are dormant, so draws have not happened lately anyway.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an owner exit for the jackpot pools: withdrawFromMarketingFund pays only sum[6]; withdrawJackpotPrize pays prizes already won (lastJackpotSumWon), which this change does not touch.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): covered by this card, since no recovery succeeds at all once the change is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
