---
id: game-47ff79b1-fixed-gas-recovery
format: 2
title: A dice game's fixed 3,000-gas recovery turns every bet into a refund for good
status: confirmed
severity: CRITICAL
justification: 'A literal 3,000-gas call, no proxy, no setter: nothing live restores the proof check.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47ff79b11cb1470329567360a9e065587d956ba3'
  name: Game
  code: verified
  code_url: https://etherscan.io/address/0x47ff79b11cb1470329567360a9e065587d956ba3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x81c83721d1e95b10adfd373ab241d995871f4eed'
value:
  usd: 3
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call getFund to pay out and settle owed prizes; give the signature check all gas in new games.
evidence_level: source
checks:
- id: gascall
  source: '0x47ff79b11cb1470329567360a9e065587d956ba3'
  file: Game.sol
  line: 1230
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover forwards a constant 3,000 gas to the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: code2
  source: '0x47ff79b11cb1470329567360a9e065587d956ba3'
  file: Game.sol
  line: 1126
  has: if (proofVerified == false) return 2;
  says: a failed proof returns code 2, it does not revert
  for:
  - evidence-2
  - what
- id: callback
  source: '0x47ff79b11cb1470329567360a9e065587d956ba3'
  file: Game.sol
  lines:
  - 1934
  - 1935
  has: require((msg.sender == oraclize_cbAddress()), 'Sender must be Oraclize');
  says: only the Provable callback sender settles bets
  for:
  - justification
- id: refundbranch
  source: '0x47ff79b11cb1470329567360a9e065587d956ba3'
  file: Game.sol
  lines:
  - 1941
  - 1942
  has: sendWin(query.gamer, query.amount);
  says: when the proof check fails the callback pays the bet's amount back and draws nothing
  for:
  - evidence-2
  - what
- id: lotproof
  source: '0x47ff79b11cb1470329567360a9e065587d956ba3'
  file: Game.sol
  line: 1968
  has: require(oraclize_randomDS_proofVerify__returnCode(myId, result, proof) == 0);
  says: the lottery branch requires the proof to pass
  for:
  - justification
- id: tokgame
  call: '0x31c643c416368c988f2b8894684e419e260b174a'
  fn: gameAddress()(address)
  is: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  says: the BonusToken's game is another address, so this game cannot start a lottery
  for:
  - notes
- id: isethlot
  call: '0x31c643c416368c988f2b8894684e419e260b174a'
  fn: isEthLottery()(bool)
  is: 'false'
  says: no ETH lottery round is running
  for:
  - notes
- id: owner
  call: '0x47ff79b11cb1470329567360a9e065587d956ba3'
  fn: owner()(address)
  is: '0x81c83721d1e95b10adfd373ab241d995871f4eed'
  says: the owner, also the beneficiar, at the block
  for:
  - action
  - whose
- id: ownercode
  code: '0x81c83721d1e95b10adfd373ab241d995871f4eed'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: getfundok
  call: '0x47ff79b11cb1470329567360a9e065587d956ba3'
  data: '0x52c8df6400000000000000000000000000000000000000000000000000069f3081bef35d'
  from: '0x81c83721d1e95b10adfd373ab241d995871f4eed'
  is: 0x
  says: getFund of the whole balance succeeds when the owner calls it
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x47ff79b11cb1470329567360a9e065587d956ba3'
  is: '1863880544285533'
  says: the contract holds 0.00186 ETH
  for:
  - whose
- id: benfund
  call: '0x47ff79b11cb1470329567360a9e065587d956ba3'
  fn: beneficiarFund()(uint256)
  is: '176935039999999999715'
  says: the beneficiar's recorded fee fund, 176.9 ETH, exceeds the balance
  for:
  - whose
- id: wp1
  call: '0x47ff79b11cb1470329567360a9e065587d956ba3'
  fn: waitingPrizes(address)(uint256)
  args:
  - '0x4c0b0d9486e32c26b572024657097527772364ac'
  is: '117400000000000000000'
  says: a player is owed 117.4 ETH of unpaid prize
  for:
  - action
  - whose
- id: refundrev
  call: '0x47ff79b11cb1470329567360a9e065587d956ba3'
  data: '0x590e1ae3'
  from: '0xf968be8faff044680e3db038d98638ae796ac51a'
  reverts: true
  says: even the smallest owed prize (0.048 ETH) cannot be drawn through refund() at the block's balance
  for:
  - notes
- id: answered
  tx: '0xbb10a4de78e64b294650be6c7c99ff13a267b18e31981634bacbc6d31104cc17'
  to: '0x47ff79b11cb1470329567360a9e065587d956ba3'
  ok: true
  says: a Provable callback to this game, sent by 0x00004242712d0fa9e44533f7c836b2024bcb69ab
  for:
  - what
- id: unreg3
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: '0x0000000000000000000000000000000000000000'
  says: the sender that answered this game is not a registered callback address at the block
  for:
  - what
- id: n3a
  nonce: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: 22237
  at: 13000000
  says: that sender's transaction count at block 13,000,000
  for:
  - what
- id: n3b
  nonce: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: 22237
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

Bets settle when a 3,000-gas ecrecover checks Provable's proof; under EIP-8151 it fails, so every bet only refunds its stake. Its sender 0x00004242712d…69ab, silent since 2021, and Provable's two known senders, silent since early 2022, are unregistered; the admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x47ff79b11cb1470329567360a9e065587d956ba3#code#L1230) calls address 1 with a constant 3,000 gas.
- [__callback](https://etherscan.io/address/0x47ff79b11cb1470329567360a9e065587d956ba3#code#L1941) pays the stake back when the proof check fails, instead of drawing.

## Reviewer notes

### Mechanism

Game.sol: __callback (line 1934) requires the caller to be oraclize_cbAddress(). For a bet it calls oraclize_randomDS_proofVerify__returnCode, whose signature check reaches safer_ecrecover (line 1230: call(3000, 1, ...)). Under EIP-8151 that call fails, the proof check returns 2 (line 1126, no revert), and the callback sends the bet's amount back through sendWin (lines 1941-1942) instead of drawing. The lottery branch requires the proof (line 1968) and would revert, but the lottery is closed here: the BonusToken's gameAddress is another contract, so lottery() fails at startEthLottery (onlyGame), and the token's ETH lottery is not running. The 3,000 is a literal in inline assembly; the contract is not a proxy and has no setter for the proof type. ETH exits: getFund (owner, any amount, works at the block's balance), getBeneficiarFund (the beneficiar's 176.9 ETH record exceeds the 0.00186 ETH balance, so it reverts), refund() (players' waitingPrizes, each larger than the balance, so it reverts today), and bet refunds. The players array records about 19 players with waitingPrizes, 0.05 to 117 ETH each. Path dormant, not closed for good: the connector's admin can register a callback sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path for the gas or the proof: no proxy, the 3,000 is a literal in inline assembly, no setter for the proof type; setOraclizeGasLimit only sets the callback gas.
- Ruled out: Lottery draws affected today: the token's gameAddress is 0x75eee2b5…f975, not this game, so lottery() cannot start a round, and isEthLottery is false.
- Ruled out: Not-affected (path closed for good): the connector's admin, an account with no code, can still call addCbAddress, so the oracle path is dormant, not closed.
- Ruled out: The owner's getFund is not an update path: it moves the balance out, the draws stay dead.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
