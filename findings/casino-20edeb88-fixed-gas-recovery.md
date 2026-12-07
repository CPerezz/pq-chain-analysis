---
id: casino-20edeb88-fixed-gas-recovery
format: 2
title: Casino's number draws lock bets once EIP-8151 raises the signature cost
status: candidate
severity: CRITICAL
justification: 'No update path: the fixed 3,000 gas fails every draw for good under EIP-8151, whatever the pot holds.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  name: Casino
  code: verified
  code_url: https://etherscan.io/address/0x20edeb88f0a2379957ff2011702538eca721d3b8#code
  copies: 2
  family: 65a51c97f0056517699a0b94a12d7e38
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
evidence_level: source
checks:
- id: gas
  source: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  file: oraclizeAPI_0.4.sol
  line: 1203
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover calls precompile 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbyte
  bytecode: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  has: 6001610bb8f1
  says: the deployed code calls address 1 with a constant 3,000 gas (PUSH1 1 PUSH2 0x0bb8 CALL)
  for:
  - evidence-1
  - justification
  - what
- id: sigcmp
  source: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  file: oraclizeAPI_0.4.sol
  line: 1039
  has: if (address(sha3(pubkey)) == signer) return true;
  says: verifySig accepts only when the recovered address equals the address of the expected public key
  for:
  - evidence-1
  - what
- id: step5
  source: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  file: oraclizeAPI_0.4.sol
  line: 1145
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) return false;
  says: every proof verifies the session key's signature over the result, a recovery on every callback
  for:
  - what
- id: proofthrow
  source: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  file: oraclizeAPI_0.4.sol
  line: 1086
  has: if (proofVerified == false) throw;
  says: a proof that fails verification makes the callback revert
  for:
  - evidence-1
  - justification
  - what
- id: callback
  source: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  file: Casino.sol
  line: 114
  has: oraclize_randomDS_proofVerify(_queryId, _result, _proof) onEndGame
  says: __callback runs the proof check before anything else
  for:
  - what
- id: draw
  source: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  file: Casino.sol
  lines:
  - 119
  - 120
  has: numberWinner = (uint(sha3(_result))%10+1);
  says: the callback sets the winning number and pays out
  for:
  - what
- id: payout
  source: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  file: Casino.sol
  line: 130
  has: numberBetPlayers[numberWinner][i].transfer(winnerEtherAmount);
  says: distributePrizes pays each winner with a 2,300-gas transfer
  for:
  - what
- id: divide
  source: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  file: Casino.sol
  line: 126
  has: uint winnerEtherAmount = totalBet / numberBetPlayers[numberWinner].length;
  says: distributePrizes divides the pot by the bettors on numberWinner
  for:
  - evidence-2
- id: bet
  source: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  file: Casino.sol
  line: 92
  has: if(numberOfBets >= maxAmountOfBets) generateNumberWinner();
  says: the bet that fills the game asks the oracle for the draw
  for:
  - notes
- id: maxbets
  call: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  fn: maxAmountOfBets()(uint256)
  is: 10
  says: a game fills at ten bets
  for:
  - notes
- id: nowinner
  call: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  fn: numberWinner()(uint256)
  is: 0
  says: no draw has ever set a winning number
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  is: '0'
  says: ETH held at the block
  for:
  - notes
- id: noproxy
  storage: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: noupgrade
  selector: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s pinned commit: a successful recovery costs 3,200 gas (warm) or 6,100 (cold)'
  for:
  - justification
  - what
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - evidence-2
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - evidence-2
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - evidence-2
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - evidence-2
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - evidence-2
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - evidence-2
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
- id: nbets
  call: '0x20edeb88f0a2379957ff2011702538eca721d3b8'
  fn: numberOfBets()(uint256)
  is: '0'
  says: no bet is open in the current game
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
- casino-fe4a45d6-fixed-gas-recovery
---

## What happens

Casino pays each pot to bettors on the number a Provable callback draws. Its proof check gets a fixed 3,000 gas, below EIP-8151's price, so draws revert. No bet is open here. Provable's two known senders, silent since early 2022, are unregistered; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x20edeb88f0a2379957ff2011702538eca721d3b8#code) gives the proof's signature check a fixed 3,000 gas; a failed check makes the callback revert.
- [Provable's connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6) accepts neither known callback sender; its admin, an account without code, can register one.

## Reviewer notes

### Mechanism

The same runtime code as 0xfe4a45d6827dcb20a027a891122683e61d6a039c (code hash 0xbaa812bd203d01399e4c0885993bb9747a54b411b872dee2e2966c6c97c49585), whose card (casino-fe4a45d6-fixed-gas-recovery) gives the path through the code. 28 of that card's 29 checks are kept here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0xfe4a45d6827dcb20a027a891122683e61d6a039c, because this address answers differently: the reviewed address's own state in What happens, Evidence bullet 2, the action, whose money it is, the impact. What holds here in their place?
- There: four bets are open in the current game. Here the same read gives 0.
- There: the open bets total 0.0000121 ETH. Here the same read gives 0.
- There: the contract holds exactly the open bets' stakes. Here the same read gives 0.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 2 addresses that run this code.
- 2026-12-07: written by script from the card of 0xfe4a45d6827dcb20a027a891122683e61d6a039c.
