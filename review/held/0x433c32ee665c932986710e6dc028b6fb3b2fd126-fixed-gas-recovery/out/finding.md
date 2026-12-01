---
id: luckystrike-433c32ee-fixed-gas-recovery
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
  address: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  name: LuckyStrike
  code: verified
  code_url: https://etherscan.io/address/0x433c32ee665c932986710e6dc028b6fb3b2fd126#code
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
  source: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  file: LuckyStrike.sol
  line: 1325
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  file: LuckyStrike.sol
  line: 1159
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  file: LuckyStrike.sol
  line: 2024
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) public {
  says: the oracle callback is the only path to a jackpot draw
  for:
  - what
- id: revert
  source: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  file: LuckyStrike.sol
  lines:
  - 2028
  - 2030
  has: revert();
  says: a failed proof reverts the whole callback
  for:
  - evidence-2
  - what
- id: pay
  source: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  file: LuckyStrike.sol
  line: 2058
  has: winner.transfer(sum[jackpotType]);
  says: only the success branch pays a jackpot pool to its winner
  for:
  - evidence-2
  - what
- id: nootherpay
  source: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  file: LuckyStrike.sol
  line: 2077
  has: sum[jackpotType] = 0;
  says: the pool is cleared only in that same success branch
  for:
  - what
- id: init
  source: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  file: LuckyStrike.sol
  line: 1499
  has: require(msg.value / ticketPriceInWei >= 1);
  says: the deployer paid at least one ticket in init, credited to no bucket
  for:
  - whose
- id: kingset
  source: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  file: LuckyStrike.sol
  line: 1507
  has: kingOfTheHill = msg.sender;
  says: init makes its caller the king of the hill
  for:
  - whose
- id: king
  call: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  fn: kingOfTheHill()(address)
  is: '0x18559fec3da99c730b60c4dcd59151d76e9ce932'
  says: the king of the hill is still the init caller
  for:
  - whose
- id: games
  call: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  fn: instantGameCounter()(uint256)
  is: 0
  says: no instant game was ever played
  for:
  - whose
- id: bets
  call: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  fn: betCounter()(uint256)
  is: 0
  says: no bet was ever placed
  for:
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  is: '20000000000000000'
  says: the contract holds 0.02 ETH, one ticket's price
  for:
  - whose
- id: s1
  call: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  fn: sum(uint8)(uint256)
  args:
  - 1
  is: 0
  says: daily jackpot pool is empty
  for:
  - what
  - whose
- id: s2
  call: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  fn: sum(uint8)(uint256)
  args:
  - 2
  is: 0
  says: weekly jackpot pool is empty
  for:
  - what
  - whose
- id: s3
  call: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  fn: sum(uint8)(uint256)
  args:
  - 3
  is: 0
  says: monthly jackpot pool is empty
  for:
  - what
  - whose
- id: s4
  call: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  fn: sum(uint8)(uint256)
  args:
  - 4
  is: 0
  says: yearly jackpot pool is empty
  for:
  - what
  - whose
- id: s5
  call: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  fn: sum(uint8)(uint256)
  args:
  - 5
  is: 0
  says: income bucket is empty
  for:
  - whose
- id: s6
  call: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  fn: sum(uint8)(uint256)
  args:
  - 6
  is: 0
  says: marketing bucket is empty
  for:
  - whose
- id: s7
  call: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  fn: sum(uint8)(uint256)
  args:
  - 7
  is: 0
  says: affiliate rewards bucket is empty
  for:
  - whose
- id: s8
  call: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
  fn: sum(uint8)(uint256)
  args:
  - 8
  is: 0
  says: no players' bets are pending
  for:
  - whose
- id: no-proxy
  storage: '0x433c32ee665c932986710e6dc028b6fb3b2fd126'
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

LuckyStrike pays its jackpot pools only from an Oraclize callback whose proof check gets a fixed 3,000 gas. Under EIP-8151 that check always fails, so no jackpot is ever drawn; no bet was ever placed and the pools are empty. The oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x433c32ee665c932986710e6dc028b6fb3b2fd126#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x433c32ee665c932986710e6dc028b6fb3b2fd126#code) reverts on a failed proof; only the success branch pays a jackpot pool to its winner.

## Reviewer notes

### Mechanism

__callback (line 2024) requires the Oraclize callback sender, then reverts when oraclize_randomDS_proofVerify__returnCode reports a failed proof (lines 2028-2030). That check recovers the Ledger proof's signature through verifySig (line 1159), which calls safer_ecrecover: call(3000, 1, ...) at line 1325, a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, so every __callback reverts; only its success branch pays sum[jackpotType] to the winner and clears the pool (lines 2058, 2077). Bets feed the four pools through allocateSum (line 1632) when an instant game is played (line 1922). At block 26,438,999 the game is dormant but open: betCounter, instantGameCounter and allJackpotsCounter are 0, every sum bucket is 0, and anyone can still place a bet. The 0.02 ETH held is the one ticket the deployer paid in init (line 1499; kingOfTheHill, set to the init caller at line 1507, is unchanged since no game was played); it sits in no bucket, so no exit pays it today, with or without EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner or other function paying the jackpot pools: getReward pays reward[msg.sender], withdrawFromMarketingFund pays sum[marketingFund], payDividends pays sum[income]; none reads sum[1..4].
- Ruled out: an update path for the gas: no proxy slot and no upgrade function; adjustAllocation (owner, line 1575) only changes how new bets are split, it cannot fix the draw.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
