---
id: lottery-043c9ae2-rsa-vdf-randomness
format: 2
title: "Lottery's winning numbers rest on a delay proof a classical attacker can fake"
status: confirmed
severity: CRITICAL
justification: "A forged delay proof sets the winning numbers; the open game is bound to this verifier and has no refund."
category: classical-exposure
pattern: PQ-37
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  name: "Lottery"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2e2ab1c1383c7be56ffb8c9039e2d85681c936fd"
value:
  usd: 2442
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: Draw winning numbers from a source without an RSA modulus; the verifier switch takes ten games, so plan a new lottery.
evidence_level: source
checks:
- id: verify
  source: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  file: Lottery.sol
  line: 345
  has: "bool isValid = vdfContract.verifyPietrzak(v, x, y);"
  says: submitVDFProof accepts a game's delay output only with a Pietrzak proof
  for: [what, evidence-1, justification]
- id: numbers
  source: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  file: Lottery.sol
  line: 349
  has: "_setWinningNumbers(gameNumber, y.val);"
  says: the verified output sets the game's winning numbers
  for: [what, evidence-1]
- id: seed
  source: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  file: Lottery.sol
  line: 362
  has: "bytes32 randomSeed = keccak256(vdfOutput);"
  says: the numbers are drawn from the hash of the output
  for: [what]
- id: verifier
  call: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  fn: vdfContract()(address)
  is: "0x2f22c37ea674c6977368d3873219c0595a5465f3"
  says: the lottery uses this VDFPietrzak contract
  for: [what, evidence-2]
- id: modulus
  source: "0x2f22c37ea674c6977368d3873219c0595a5465f3"
  file: VDFPietrzak.sol
  line: 22
  has: 'bytes public constant nBytes = hex"c7970ceedcc3b0754490201a7aa613cd73911081'
  says: the verifier works modulo the RSA-2048 challenge number
  for: [what, evidence-2]
- id: switch-delay
  source: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  file: Lottery.sol
  line: 950
  has: "newVDFContractGameNumber = currentGameNumber + 10;"
  says: an owner's new verifier takes effect only ten games later
  for: [justification, action, evidence-3]
- id: min-pool
  source: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  file: Lottery.sol
  line: 278
  has: 'require(gamePrizePool[currentGameNumber] >= DRAW_MIN_PRIZE_POOL, "Insufficient prize pool");'
  says: a draw needs the prize pool to reach DRAW_MIN_PRIZE_POOL
  for: [notes]
- id: min-pool-value
  call: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  fn: DRAW_MIN_PRIZE_POOL()(uint256)
  is: 500000000000000000000
  says: the minimum pool is 500 ETH
  for: [notes]
- id: game
  call: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  fn: currentGameNumber()(uint256)
  is: 1
  says: the lottery is still in its first game
  for: [evidence-3, justification, notes]
- id: pool
  call: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  fn: gamePrizePool(uint256)(uint256)
  args: [1]
  is: 1700000000000000000
  says: game 1 holds 1.7 ETH of ticket money
  for: [evidence-3, whose, notes]
- id: no-switch
  call: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  fn: newVDFContract()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no verifier switch is scheduled
  for: [notes]
- id: owner
  call: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  fn: owner()(address)
  is: "0x2e2ab1c1383c7be56ffb8c9039e2d85681c936fd"
  says: the owner that could schedule a new verifier
  for: [notes]
- id: owner-nonce
  nonce: "0x2e2ab1c1383c7be56ffb8c9039e2d85681c936fd"
  is: 85
  says: the owner is an account that has sent 85 transactions
  for: [notes]
- id: last-draw
  call: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  fn: lastDrawTime()(uint256)
  is: 1730195447
  says: the last draw clock was set on 2024-10-29
  for: [notes]
- id: payout-prize
  source: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  file: Lottery.sol
  line: 633
  has: "function claimPrize(uint256 gameNumber) external nonReentrant {"
  says: a player is paid by claiming a prize after a completed draw
  for: [justification, notes]
- id: payout-send
  source: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  file: Lottery.sol
  line: 685
  has: '(bool success, ) = payable(winner).call{value: amount}("");'
  says: the only payment to a player is a prize for a winning ticket
  for: [justification, notes]
- id: payout-fee
  source: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  file: Lottery.sol
  line: 625
  has: '(bool success, ) = payable(feeRecipient).call{value: fee}("");'
  says: the other ETH the contract sends out is the draw fee
  for: [notes]
- id: no-impl-slot
  storage: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification]
- id: no-admin-slot
  storage: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [justification]
- id: no-beacon-slot
  storage: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the EIP-1967 beacon slot is empty
  for: [justification]
- id: no-upgrade
  selector: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for: [justification, action]
- id: no-upgrade-call
  selector: "0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgrade-and-call function
  for: [justification, action]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitVDFProof() takes y only with a Pietrzak proof over the RSA-2048 modulus and sets the winning numbers from keccak(y); the switch applies at game 11 and no refund exists."
  claims: "f6ad9b15245b559cf66898360955c8acb875cff3b3c914ac710f3675e05faedd"
related: []
---

## What happens

This lottery draws each game's numbers from a delay proof over RSA-2048. An attacker with classical computing at
RSA-2048's 112-bit strength factors the modulus and proves any output, picks numbers for its own tickets and takes the
prize pool. The open game cannot switch verifier or refund tickets.

## Evidence

- In the [verified source](https://etherscan.io/address/0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008#code),
  `submitVDFProof` accepts the output only with a Pietrzak proof and sets the winning numbers from its hash.
- The [verifier](https://etherscan.io/address/0x2f22c37ea674c6977368d3873219c0595a5465f3#code) works modulo the
  RSA-2048 challenge number.
- [Game 1](https://etherscan.io/address/0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008#readContract) holds 1.7 ETH, and an
  owner's new verifier would take effect only from game 11.

## Reviewer notes

### Mechanism

`initiateDraw` (275-290) is permissionless and needs the open game's pool at DRAW_MIN_PRIZE_POOL, 500 ETH (278), and a
week since the last draw (277); it starts the next game, so the game counter advances only when someone initiates a
draw. `setRandom` stores `block.prevrandao` as x; `submitVDFProof` (337-351) requires `vdfContract.verifyPietrzak(v, x,
y)` (345) and calls `_setWinningNumbers` (349), which draws the four numbers from `keccak256(y)` (362). Pietrzak's
halving proof, like Wesolowski's, is sound only while the group order is unknown; with N's factors one computes any
y's proof, so the submitter chooses the numbers. Anyone may submit, so the forger only has to be first, then claims
the prizes of its own tickets (`claimPrize`, 633). The owner (an account with nonce 85) can schedule a new verifier
(`setNewVDFContract`, 947-951) only for game currentGameNumber + 10, and nothing refunds a ticket: the contract sends
ETH out only as the fee (`_sendFee`, 625) and a claimed prize (`_sendPrize`, 685). So game 1 is bound to this verifier
and its tickets cannot leave. The exposure is prospective: no draw can be initiated until the pool reaches 500 ETH, and
a forger that fills the pool buys the tickets it must then win back. Rated CRITICAL by rubric steps 3-4: the pool is
taken by a forged proof, the verification of the open game cannot change, and its players cannot leave.

### Checks

- Block 26,588,000: game 1, prize pool 1.7 ETH, never drawn; verifier VDFPietrzak; no switch scheduled; no call in the 90 days to the block, last draw time 2024-10-29; the EIP-1967 implementation, admin and beacon slots are zero and the code has no `upgradeTo(address)` or `upgradeToAndCall(address,bytes)` selector.
- `DRAW_MIN_PRIZE_POOL` is a source constant (76) and the `min-pool-value` call repeats it; `initiateDraw` needs a week and 500 ETH (275-280) and is open to anyone.
- The only ETH out of the contract is `_sendFee` (625) and `_sendPrize` (685); no function in the source refunds a ticket.
- Header facts from the scaffold.

### History

- 2026-12-09: filed from issue #265 (RSA groups of unknown order) by parithosh:01a257ba-645f.
- 2026-12-09: confirmed at block 26,588,000: game 1 holds 1.7 ETH, the verifier switch applies only at game 11, every proxy slot is zero, no upgrade selector and no refund path; wording read for a classical RSA-2048 attacker.
