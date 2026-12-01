---
id: game-7409a88f-fixed-gas-recovery
format: 2
title: A lottery game's fixed 3,000-gas recovery stops its pending draw for good
status: confirmed
severity: CRITICAL
justification: 'A literal 3,000-gas call, no proxy, no setter: nothing live restores the proof check.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7409a88f44ac96cfae981f444d377b025002906a'
  name: Game
  code: verified
  code_url: https://etherscan.io/address/0x7409a88f44ac96cfae981f444d377b025002906a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x435eb95f11bc6f8c27bd9e21a8d50ee5a085643b'
value:
  usd: 2
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call getFund to pay out and settle owed prizes; give the signature check all gas in new games.
evidence_level: source
checks:
- id: gascall
  source: '0x7409a88f44ac96cfae981f444d377b025002906a'
  file: Game.sol
  line: 1230
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover forwards a constant 3,000 gas to the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: code2
  source: '0x7409a88f44ac96cfae981f444d377b025002906a'
  file: Game.sol
  line: 1126
  has: if (proofVerified == false) return 2;
  says: a failed proof returns code 2, it does not revert
  for:
  - what
- id: callback
  source: '0x7409a88f44ac96cfae981f444d377b025002906a'
  file: Game.sol
  lines:
  - 1917
  - 1918
  has: require((msg.sender == oraclize_cbAddress()), 'Sender must be Oraclize');
  says: only the Provable callback sender settles bets and the lottery
  for:
  - notes
- id: refundbranch
  source: '0x7409a88f44ac96cfae981f444d377b025002906a'
  file: Game.sol
  lines:
  - 1924
  - 1925
  has: sendWin(query.gamer, query.amount);
  says: when a bet's proof check fails the callback pays the stake back and draws nothing
  for:
  - what
- id: lotproof
  source: '0x7409a88f44ac96cfae981f444d377b025002906a'
  file: Game.sol
  line: 1951
  has: require(oraclize_randomDS_proofVerify__returnCode(myId, result, proof) == 0);
  says: the lottery branch requires the proof to pass before drawing a winner
  for:
  - evidence-2
  - justification
  - what
- id: tokgame
  call: '0xc6d63303fa5613c4db63836bed55f8e52d264289'
  fn: gameAddress()(address)
  is: '0x7409a88f44ac96cfae981f444d377b025002906a'
  says: this game is the BonusToken's own gameAddress
  for:
  - notes
- id: isethlot
  call: '0xc6d63303fa5613c4db63836bed55f8e52d264289'
  fn: isEthLottery()(bool)
  is: 'true'
  says: an ETH lottery round is open
  for:
  - what
- id: lotstage
  call: '0x7409a88f44ac96cfae981f444d377b025002906a'
  fn: lotteryStage()(uint256)
  is: '4'
  says: the open round is on its fifth stage
  for:
  - notes
- id: owner
  call: '0x7409a88f44ac96cfae981f444d377b025002906a'
  fn: owner()(address)
  is: '0x435eb95f11bc6f8c27bd9e21a8d50ee5a085643b'
  says: the owner, also the beneficiar, at the block
  for:
  - action
  - whose
- id: ownercode
  code: '0x435eb95f11bc6f8c27bd9e21a8d50ee5a085643b'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: getfundok
  call: '0x7409a88f44ac96cfae981f444d377b025002906a'
  data: '0x52c8df6400000000000000000000000000000000000000000000000000042333027eede7'
  from: '0x435eb95f11bc6f8c27bd9e21a8d50ee5a085643b'
  is: 0x
  says: getFund of the whole balance succeeds when the owner calls it
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7409a88f44ac96cfae981f444d377b025002906a'
  is: '1164601899019751'
  says: the contract holds 0.00116 ETH
  for:
  - whose
- id: benfund
  call: '0x7409a88f44ac96cfae981f444d377b025002906a'
  fn: beneficiarFund()(uint256)
  is: '70725719999999999995'
  says: the beneficiar's recorded fee fund, 70.7 ETH, exceeds the balance
  for:
  - whose
- id: wp1
  call: '0x7409a88f44ac96cfae981f444d377b025002906a'
  fn: waitingPrizes(address)(uint256)
  args:
  - '0x8edf84863b50a98b66b9af3cb3c3f17ffa91767b'
  is: '634857615502776792'
  says: the smallest recorded owed prize, 0.635 ETH
  for:
  - action
  - whose
- id: refundrev
  call: '0x7409a88f44ac96cfae981f444d377b025002906a'
  data: '0x590e1ae3'
  from: '0x8edf84863b50a98b66b9af3cb3c3f17ffa91767b'
  reverts: true
  says: even the smallest owed prize cannot be drawn through refund() at the block's balance
  for:
  - notes
- id: answered
  tx: '0x8bff8043188cca726df16a83730b671f6d3a9550ad4e3539bad57d63a5d0d753'
  to: '0x7409a88f44ac96cfae981f444d377b025002906a'
  ok: true
  says: a Provable callback to this game, sent by 0x00004242bda3c90e971ebc0a809d488f26e7af2e
  for:
  - what
- id: unreg3
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242bda3c90e971ebc0a809d488f26e7af2e'
  is: '0x0000000000000000000000000000000000000000'
  says: the sender that answered this game is not a registered callback address at the block
  for:
  - what
- id: n3a
  nonce: '0x00004242bda3c90e971ebc0a809d488f26e7af2e'
  is: 21660
  at: 13000000
  says: that sender's transaction count at block 13,000,000
  for:
  - what
- id: n3b
  nonce: '0x00004242bda3c90e971ebc0a809d488f26e7af2e'
  is: 21660
  says: 'unchanged at the block: silent since block 13,000,000'
  for:
  - what
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known sender's count at block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the second known sender's count at block 14,000,000 (January 2022)
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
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

A lottery round is open and waiting on a 3,000-gas proof check; EIP-8151 fails it, so the pending draw can never complete and bets only refund. Its sender 0x00004242bda3…7af2e, silent since 2021, and Provable's two known senders, silent since early 2022, are unregistered; the admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x7409a88f44ac96cfae981f444d377b025002906a#code#L1230) calls address 1 with a constant 3,000 gas.
- [__callback](https://etherscan.io/address/0x7409a88f44ac96cfae981f444d377b025002906a#code#L1951) requires the lottery proof to pass before it can pick a winner.

## Reviewer notes

### Mechanism

Game.sol: safer_ecrecover (line 1230: call(3000, 1, ...)) backs every proof check in __callback (line 1917). A bet's branch treats a failed proof as code 2 (line 1126, no revert) and pays the stake back (lines 1924-1925) instead of drawing. This game's own token is the ETH lottery's gameAddress (confirmed on chain), isEthLottery is true and lotteryStage is 4: a lottery round is open and lotteryQueryId holds a pending Provable query awaiting the next winner. Its callback branch requires the proof to pass (line 1951) and would revert under EIP-8151, so that pending draw, and calling lottery() again to issue a fresh query, both stay stuck behind the same 3,000-gas check for good; the 3,000 is a literal in inline assembly, the contract is not a proxy, and there is no setter for the proof type. ETH exits: getFund (owner, any amount, works at the block's 0.00116 ETH balance), getBeneficiarFund (the beneficiar's 70.7 ETH record exceeds the balance, reverts), refund() (players' waitingPrizes, each far larger than the balance, reverts today, checked against the smallest recorded prize of 0.635 ETH), and bet refunds. Path dormant, not closed for good: the connector's admin can register a callback sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path for the gas or the proof: no proxy, the 3,000 is a literal in inline assembly, no setter for the proof type; setOraclizeGasLimit only sets the callback gas.
- Ruled out: Calling lottery() again as a workaround: it only issues a new randomDS query (line 1854/1841), which needs the same broken proof check to resolve.
- Ruled out: Not-affected (path closed for good): the connector's admin, an account with no code, can still call addCbAddress, so the oracle path is dormant, not closed.
- Ruled out: The owner's getFund is not an update path: it moves the balance out, the lottery and bets stay dead.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
