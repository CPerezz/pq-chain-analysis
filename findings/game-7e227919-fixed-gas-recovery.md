---
id: game-7e227919-fixed-gas-recovery
format: 2
title: EtheRate Game's fixed 3,000-gas recovery stops every draw for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e227919a7da551af542e4574328ef4eeee9398c'
  name: Game
  code: verified
  code_url: https://etherscan.io/address/0x7e227919a7da551af542e4574328ef4eeee9398c#code
  copies: 3
  family: 3506ea2115157e22235a163e82b13159
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
evidence_level: source
checks:
- id: gas
  source: '0x7e227919a7da551af542e4574328ef4eeee9398c'
  file: Game.sol
  line: 1175
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x7e227919a7da551af542e4574328ef4eeee9398c'
  file: Game.sol
  line: 1014
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x7e227919a7da551af542e4574328ef4eeee9398c'
  file: Game.sol
  line: 1660
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) public
  says: the oracle callback runs the draw
  for:
  - what
- id: revert
  source: '0x7e227919a7da551af542e4574328ef4eeee9398c'
  file: Game.sol
  line: 1663
  has: require (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0);
  says: a failed proof reverts the whole callback
  for:
  - evidence-2
  - what
- id: pay
  source: '0x7e227919a7da551af542e4574328ef4eeee9398c'
  file: Game.sol
  line: 1604
  has: winnerAddress.transfer(AP_nowRoundBankBalanceWei);
  says: play() pays the round's bank to the winner
  for:
  - what
- id: reset
  source: '0x7e227919a7da551af542e4574328ef4eeee9398c'
  file: Game.sol
  line: 1612
  has: GP_amountBets = 0;
  says: only play() clears the open bets
  for:
  - what
- id: nobets
  source: '0x7e227919a7da551af542e4574328ef4eeee9398c'
  file: Game.sol
  line: 1376
  has: require(GP_amountBets == 0);
  says: the admin withdrawals and selfdestruct need zero open bets
  for:
  - evidence-2
  - what
- id: betline
  source: '0x7e227919a7da551af542e4574328ef4eeee9398c'
  file: Game.sol
  line: 1558
  has: AP_nowRoundBankBalanceWei = AP_nowRoundBankBalanceWei + amountBetsSizeWei;
  says: players' bets make up the round bank
  for:
  - notes
- id: no-proxy
  storage: '0x7e227919a7da551af542e4574328ef4eeee9398c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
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
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
- id: bank
  call: '0x7e227919a7da551af542e4574328ef4eeee9398c'
  fn: AP_nowRoundBankBalanceWei()(uint256)
  is: '0'
  says: the round bank is empty
  for:
  - what
- id: bets
  call: '0x7e227919a7da551af542e4574328ef4eeee9398c'
  fn: GP_amountBets()(uint256)
  is: '0'
  says: no bet is open in the round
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
related:
- game-656db34f-fixed-gas-recovery
---

## What happens

The Game's payout callback checks its Oraclize proof with a 3,000-gas recovery. Under EIP-8151 every proof fails, so no draw pays. No bet is open here. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x7e227919a7da551af542e4574328ef4eeee9398c#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x7e227919a7da551af542e4574328ef4eeee9398c#code) reverts on a failed proof; withdrawAllWei and thisIsTheEnd need zero open bets.

## Reviewer notes

### Mechanism

The same runtime code as 0x656db34fd512fb22ce16bbc621c58394ebb823c4 (code hash 0x6e4e181823bba0aa64f25ec859d47b4fc13d4541118e4dd1f0eb5a294a3591a8), whose card (game-656db34f-fixed-gas-recovery) gives the path through the code. 22 of that card's 22 checks are kept here.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0x656db34fd512fb22ce16bbc621c58394ebb823c4, because this address answers differently: the reviewed address's own state in What happens, whose money it is, the impact. What holds here in their place?
- There: round bank of 0.05 ETH. Here the same read gives 0.
- There: 5 open bets in the round. Here the same read gives 0.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 3 addresses that run this code.
- 2026-12-07: written by script from the card of 0x656db34fd512fb22ce16bbc621c58394ebb823c4.
