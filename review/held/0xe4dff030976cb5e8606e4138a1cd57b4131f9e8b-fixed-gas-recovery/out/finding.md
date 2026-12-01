---
id: luckystrike-e4dff030-fixed-gas-recovery
format: 2
title: LuckyStrike's fixed 3,000-gas recovery stops every jackpot draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  name: LuckyStrike
  code: verified
  code_url: https://etherscan.io/address/0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0bbab60c495413c870f8cabf09436bee9fe3542f'
value:
  usd: 36
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
evidence_level: source
checks:
- id: gas
  source: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  file: LuckyStrike.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  line: 1325
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  file: LuckyStrike.sol
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  line: 1159
  for:
  - what
- id: cb
  source: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  file: LuckyStrike.sol
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) public {
  says: the oracle callback draws the jackpot
  line: 2026
  for:
  - what
- id: revert
  source: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  file: LuckyStrike.sol
  has: revert();
  says: a failed proof reverts the whole callback
  lines:
  - 2030
  - 2032
  for:
  - evidence-2
  - what
- id: pay
  source: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  file: LuckyStrike.sol
  has: winner.transfer(sum[jackpotType]);
  says: only the success branch pays a jackpot pool to its winner
  line: 2060
  for:
  - evidence-2
  - what
- id: clear
  source: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  file: LuckyStrike.sol
  has: sum[jackpotType] = 0;
  says: the pool is cleared only in that success branch
  line: 2079
  for:
  - what
- id: alloc
  source: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  file: LuckyStrike.sol
  has: sum[i] = sum[i].add(sumToAdd);
  says: each instant game adds part of the bet to the four jackpot pools
  line: 1634
  for:
  - notes
- id: initdep
  source: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  file: LuckyStrike.sol
  has: require(msg.value / ticketPriceInWei >= 1);
  says: init requires the deployer to pay at least one ticket price (0.02 ETH)
  line: 1501
  for:
  - whose
- id: price
  call: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  fn: ticketPriceInWei()(uint256)
  is: '20000000000000000'
  says: one ticket is 0.02 ETH
  for:
  - whose
- id: bets
  call: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  fn: betCounter()(uint256)
  is: '0'
  says: no bet was ever placed
  for:
  - what
  - whose
- id: events
  call: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  fn: eventsCounter()(uint256)
  is: '0'
  says: no game event, jackpot start or withdrawal ever ran
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  is: '20000000000000000'
  says: the contract holds 0.02 ETH
  for:
  - whose
- id: no-proxy
  storage: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: s1
  call: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  fn: sum(uint8)(uint256)
  args:
  - 1
  is: '0'
  says: bucket 1 (daily jackpot) is empty
  for:
  - what
  - whose
- id: s2
  call: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  fn: sum(uint8)(uint256)
  args:
  - 2
  is: '0'
  says: bucket 2 (weekly jackpot) is empty
  for:
  - what
  - whose
- id: s3
  call: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  fn: sum(uint8)(uint256)
  args:
  - 3
  is: '0'
  says: bucket 3 (monthly jackpot) is empty
  for:
  - what
  - whose
- id: s4
  call: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  fn: sum(uint8)(uint256)
  args:
  - 4
  is: '0'
  says: bucket 4 (yearly jackpot) is empty
  for:
  - what
  - whose
- id: s5
  call: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  fn: sum(uint8)(uint256)
  args:
  - 5
  is: '0'
  says: bucket 5 (income) is empty
  for:
  - whose
- id: s6
  call: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  fn: sum(uint8)(uint256)
  args:
  - 6
  is: '0'
  says: bucket 6 (marketing fund) is empty
  for:
  - whose
- id: s7
  call: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  fn: sum(uint8)(uint256)
  args:
  - 7
  is: '0'
  says: bucket 7 (affiliate rewards) is empty
  for:
  - whose
- id: s8
  call: '0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b'
  fn: sum(uint8)(uint256)
  args:
  - 8
  is: '0'
  says: bucket 8 (players bets) is empty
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
reviews: []
related: []
---

## What happens

LuckyStrike pays its jackpot pools only from an Oraclize callback whose proof check recovers a signature. That recovery gets a fixed 3,000 gas, so under EIP-8151 every callback reverts. No bet was ever placed and the pools are empty; the oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b#code) reverts on a failed proof; only the success branch pays a jackpot pool.

## Reviewer notes

### Mechanism

__callback (line 2026) requires the Oraclize callback sender (line 2028), then reverts when oraclize_randomDS_proofVerify__returnCode reports a failed proof (lines 2030-2032). That check recovers the Ledger proof's signatures through verifySig, which calls safer_ecrecover: call(3000, 1, ...) at line 1325, a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, so the call always fails, the proof never verifies and every __callback reverts; only the success branch pays sum[jackpotType] to the winner and clears the pool (lines 2060, 2079). At block 26,438,999 no bet was ever placed (betCounter 0, eventsCounter 0) and every bucket is empty; the 0.02 ETH held is one ticket price, what init required of the deployer (line 1501), and sits in no bucket. The game is not paused: anyone can still bet, and each instant game (play) moves part of the bet into the four jackpot pools (allocateSum, line 1634), which then only a callback can pay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another function paying the jackpot pools: getReward pays reward[msg.sender], withdrawFromMarketingFund pays sum[marketingFund] to the owner, play pays the instant-game prize, payDividends moves sum[income]; none reads sum[1..4].
- Ruled out: the failure being handled: the callback reverts (lines 2030-2032), so no draw completes.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: the copy at 0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c runs an earlier version with its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
