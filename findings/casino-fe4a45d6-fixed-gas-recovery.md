---
id: casino-fe4a45d6-fixed-gas-recovery
format: 2
title: Casino's number draws lock bets once EIP-8151 raises the signature cost
status: confirmed
severity: CRITICAL
justification: 'No update path: the fixed 3,000 gas fails every draw for good under EIP-8151, whatever the pot holds.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  name: Casino
  code: verified
  code_url: https://etherscan.io/address/0xfe4a45d6827dcb20a027a891122683e61d6a039c#code
  copies: 2
  family: 65a51c97f0056517699a0b94a12d7e38
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Warn open-game bettors the draw pays only if Provable answers before EIP-8151, to winners who accept a 2,300-gas
  transfer.
evidence_level: source
checks:
- id: gas
  source: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  file: oraclizeAPI_0.4.sol
  line: 1203
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover calls precompile 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbyte
  bytecode: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  has: 6001610bb8f1
  says: the deployed code calls address 1 with a constant 3,000 gas (PUSH1 1 PUSH2 0x0bb8 CALL)
  for:
  - evidence-1
  - justification
  - what
- id: sigcmp
  source: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  file: oraclizeAPI_0.4.sol
  line: 1039
  has: if (address(sha3(pubkey)) == signer) return true;
  says: verifySig accepts only when the recovered address equals the address of the expected public key
  for:
  - evidence-1
  - what
- id: step5
  source: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  file: oraclizeAPI_0.4.sol
  line: 1145
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) return false;
  says: every proof verifies the session key's signature over the result, a recovery on every callback
  for:
  - what
- id: proofthrow
  source: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  file: oraclizeAPI_0.4.sol
  line: 1086
  has: if (proofVerified == false) throw;
  says: a proof that fails verification makes the callback revert
  for:
  - evidence-1
  - justification
  - what
- id: callback
  source: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  file: Casino.sol
  line: 114
  has: oraclize_randomDS_proofVerify(_queryId, _result, _proof) onEndGame
  says: __callback runs the proof check before anything else
  for:
  - what
- id: draw
  source: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  file: Casino.sol
  lines:
  - 119
  - 120
  has: numberWinner = (uint(sha3(_result))%10+1);
  says: the callback sets the winning number and pays out
  for:
  - what
- id: payout
  source: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  file: Casino.sol
  line: 130
  has: numberBetPlayers[numberWinner][i].transfer(winnerEtherAmount);
  says: distributePrizes pays each winner with a 2,300-gas transfer
  for:
  - action
  - what
- id: divide
  source: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  file: Casino.sol
  line: 126
  has: uint winnerEtherAmount = totalBet / numberBetPlayers[numberWinner].length;
  says: distributePrizes divides the pot by the bettors on numberWinner
  for:
  - evidence-2
- id: bet
  source: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  file: Casino.sol
  line: 92
  has: if(numberOfBets >= maxAmountOfBets) generateNumberWinner();
  says: the bet that fills the game asks the oracle for the draw
  for:
  - action
- id: nbets
  call: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  fn: numberOfBets()(uint256)
  is: 4
  says: four bets are open in the current game
  for:
  - action
  - evidence-2
  - what
  - whose
- id: maxbets
  call: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  fn: maxAmountOfBets()(uint256)
  is: 10
  says: a game fills at ten bets
  for:
  - action
- id: nowinner
  call: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  fn: numberWinner()(uint256)
  is: 0
  says: no draw has ever set a winning number
  for:
  - evidence-2
- id: totalbet
  call: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  fn: totalBet()(uint256)
  is: 12100000000000
  says: the open bets total 0.0000121 ETH
  for:
  - evidence-2
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  is: 12100000000000
  says: the contract holds exactly the open bets' stakes
  for:
  - evidence-2
  - what
  - whose
- id: noproxy
  storage: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: noupgrade
  selector: '0xfe4a45d6827dcb20a027a891122683e61d6a039c'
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
  - evidence-3
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - action
  - evidence-3
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - action
  - evidence-3
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - action
  - evidence-3
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - action
  - evidence-3
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - action
  - evidence-3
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-fe4a45d6-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Casino: the number-draw proof check gives ecrecover a fixed 3,000 gas; no proxy or upgrade, so draws
    fail for good under EIP-8151 and the four open bets'' stakes (0.0000121 ETH) lock. Provable''s two known callback
    senders are silent since early 2022 and unregistered; its admin can register one (dormant). PQ-14, CRITICAL
    whatever it holds. The first refuter asked for the REFUTER.md silence sentence; the author added it with the
    nonce checks and a second refuter agreed.'
related: []
---

## What happens

Casino pays each pot to bettors on the number a Provable callback draws. Its proof check gets a fixed 3,000 gas, below EIP-8151's price, so draws revert and four open bets lock. Provable's two known senders, silent since early 2022, are unregistered; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xfe4a45d6827dcb20a027a891122683e61d6a039c#code) gives the proof's signature check a fixed 3,000 gas; a failed check makes the callback revert.
- [Casino](https://etherscan.io/address/0xfe4a45d6827dcb20a027a891122683e61d6a039c#code) holds 0.0000121 ETH, the stakes of four open bets; no draw has ever paid and no function refunds a bet.
- [Provable's connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6) accepts neither known callback sender; its admin, an account without code, can register one.

## Reviewer notes

### Mechanism

bet (Casino.sol 69-93) records a stake on a number 1-10; the bet that reaches maxAmountOfBets (10 at the block) calls generateNumberWinner, which asks Provable for Ledger-proven randomness. __callback (110-121) runs the oraclize_randomDS_proofVerify modifier first (oraclizeAPI 1081-1089); step 5 (line 1145) verifies the session key's signature on every callback through verifySig, which calls safer_ecrecover: CALL to 0x01 with a literal 3,000 gas (line 1203; bytecode 6001610bb8f1). Under EIP-8151 a valid recovery costs 3,200 or 6,100, so the CALL fails, the output word is not the signer, verifySig returns false and the modifier throws. numberWinner is never written and distributePrizes never pays, so the stakes stay. The path is dormant, not closed for good: the connector's admin can register a callback sender again with addCbAddress.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a handled failure: safer_ecrecover returns the CALL flag but verifySig ignores it and compares the output word with the key's address (lines 1038-1043), so a failed CALL is a rejection.
- Ruled out: a payout or refund without the oracle: distributePrizes is public but needs a full game (4 of 10 bets at the block) and divides totalBet by the bettors on numberWinner, which is 0 at the block while bets must be 1-10 (line 78), so it reverts before a draw; no other function sends ETH; owner is stored (line 47) but no function reads it.
- Ruled out: an update path: not a proxy (EIP-1967 slot empty), no upgrade function; the resolver can name a new connector, but the 3,000 gas is compiled into this contract.
- Ruled out: the fixed Ledger key row on this address (LEDGERKEY, line 1067): its recovery is the same 3,000-gas call, so this card covers it; that row is proposed not-affected.
- Ruled out: the row stands for two addresses with this code; this card is this address's own state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
