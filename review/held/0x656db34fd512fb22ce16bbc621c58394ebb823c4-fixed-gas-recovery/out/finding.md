---
id: game-656db34f-fixed-gas-recovery
format: 2
title: EtheRate Game's fixed 3,000-gas recovery stops every draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  name: Game
  code: verified
  code_url: https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code
  copies: 3
  family: 3506ea2115157e22235a163e82b13159
  upgradeable: 'no'
value:
  usd: 90
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
evidence_level: source
checks:
- id: gas
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1175
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1014
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1660
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) public
  says: the oracle callback runs the draw
  for:
  - what
- id: revert
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1663
  has: require (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0);
  says: a failed proof reverts the whole callback
  for:
  - evidence-2
  - what
- id: pay
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1604
  has: winnerAddress.transfer(AP_nowRoundBankBalanceWei);
  says: play() pays the round's bank to the winner
  for:
  - what
- id: reset
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1612
  has: GP_amountBets = 0;
  says: only play() clears the open bets
  for:
  - what
- id: nobets
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1376
  has: require(GP_amountBets == 0);
  says: the admin withdrawals and selfdestruct need zero open bets
  for:
  - evidence-2
  - what
- id: betline
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1558
  has: AP_nowRoundBankBalanceWei = AP_nowRoundBankBalanceWei + amountBetsSizeWei;
  says: players' bets make up the round bank
  for:
  - whose
- id: bank
  call: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  fn: AP_nowRoundBankBalanceWei()(uint256)
  is: '50000000000000000'
  says: round bank of 0.05 ETH
  for:
  - what
  - whose
- id: bets
  call: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  fn: GP_amountBets()(uint256)
  is: 5
  says: 5 open bets in the round
  for:
  - whose
- id: lastbet
  call: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  fn: GP_lastBetTimeSec()(uint256)
  is: 1541120827
  says: last bet in November 2018
  for:
  - notes
- id: no-proxy
  storage: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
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

The Game pays each round's bank only from an Oraclize callback whose proof is checked by signature recovery. That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and the 0.05 ETH of bets in round 1 stays locked. The oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code) reverts on a failed proof; withdrawAllWei and thisIsTheEnd need zero open bets.

## Reviewer notes

### Mechanism

__callback (line 1660) requires the Oraclize callback sender, then requires oraclize_randomDS_proofVerify__returnCode to return 0 (line 1663). The proof check recovers the Ledger proof's signatures through verifySig (line 1014 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 1175, a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, so the call always fails, no proof verifies and every __callback reverts. Only play(), reached from __callback, pays the round's bank to the winner (line 1604) and resets GP_amountBets to 0 (line 1612). withdrawAllWei, thisIsTheEnd and changeGameSettings carry onlyNoBets, which requires GP_amountBets == 0 (line 1376). At block 26,438,999 round 1 holds 5 bets and a bank of 0.05 ETH, the last bet placed at 1541120827 (November 2018), GP_statusGame 1. The round is dormant, not closed: any player's bets past the threshold (line 1564) or an agent's forciblyRequest_callback ask the oracle again, and the answer cannot verify under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an admin path out while bets are open: withdrawAllWei, thisIsTheEnd and changeGameSettings require GP_amountBets == 0, which only play() sets after a verified proof; withdrawTotalBalanceDonateWei and withdrawTotalBalanceCommissionWei pay only those two counters, outside the round bank.
- Ruled out: an update path for the gas: the contract is no proxy and the gas is a literal in safer_ecrecover; changeOraclizeAccountingSettings sets only the oracle's callback gas.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
