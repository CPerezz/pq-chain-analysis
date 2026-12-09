---
id: lottery-043c9ae2-rsa-vdf-randomness
format: 2
title: "Lottery's winning numbers rest on a delay proof a quantum computer can fake"
status: candidate
severity: CRITICAL
justification: A forged delay proof sets the winning numbers; the open game is bound to this verifier and has no refund.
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
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This lottery sets each game's winning numbers from a delay proof over the RSA-2048 modulus. A quantum computer
factors the modulus and proves any output, so it picks numbers that match its own tickets and takes the prize pool.
The open game cannot switch verifier or refund tickets.

## Evidence

- In the [verified source](https://etherscan.io/address/0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008#code),
  `submitVDFProof` accepts the output only with a Pietrzak proof and sets the winning numbers from its hash.
- The [verifier](https://etherscan.io/address/0x2f22c37ea674c6977368d3873219c0595a5465f3#code) works modulo the
  RSA-2048 challenge number.
- [Game 1](https://etherscan.io/address/0x043c9ae2764b5a7c2d685bc0262f8cf2f6d86008#readContract) holds 1.7 ETH, and an
  owner's new verifier would take effect only from game 11.

## Reviewer notes

### Mechanism

`initiateDraw` (275-290) needs the pool at DRAW_MIN_PRIZE_POOL, 500 ETH; `setRandom` stores `block.prevrandao` as x;
`submitVDFProof` (337-351) requires `vdfContract.verifyPietrzak(v, x, y)` (345) and calls `_setWinningNumbers`
(349), which draws the four numbers from `keccak256(y)` (362). Pietrzak's halving proof, like Wesolowski's, is sound
only while the group order is unknown; with N's factors one computes any y's proof, so the submitter chooses the
numbers. Anyone may submit, so the forger only has to be first, then claims the prizes of its own tickets
(`claimPrize`, 633). The owner (an account with nonce 85) can schedule a new verifier (`setNewVDFContract`, 947-951)
only for game currentGameNumber + 10, and games advance only by draws, so game 1 is bound to this verifier; there is
no refund of tickets. Rated CRITICAL by rubric steps 3-4: the pool is taken by a forged proof, the verification of
the open game cannot change, and its players cannot leave.

### Checks

- Block 26,588,000: game 1, prize pool 1.7 ETH, never drawn; verifier VDFPietrzak; no switch scheduled; no call in
  the 90 days to the block, last draw time 2024-10-29.
- Header facts from the scaffold.

### Questions

- A draw needs 500 ETH in the pool, so a forger must first fill it with its own tickets; is a pool that small and
  that far from a draw still rated by the rubric alone (value does not change a rating)?
- Whether the open 1.7 ETH is reachable at all before a quantum computer exists is a classical question (no refund),
  outside this card.

### History

- 2026-12-09: filed from issue #265 (RSA groups of unknown order) by parithosh:01a257ba-645f.
