---
id: babyitsme-7817fa29-proof-verifier
format: 2
title: BabyItsMe puzzle accepts BN254 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: A forged proof only marks its sender as a solver; the contract holds and pays nothing.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7817fa297edd88a21f9f99c0422f26c02af3f1a5"
  name: "BabyItsMe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7817fa297edd88a21f9f99c0422f26c02af3f1a5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: liveness
action:
evidence_level: source
checks:
- id: verify-proof
  source: "0x7817fa297edd88a21f9f99c0422f26c02af3f1a5"
  file: BabyItsMe.sol
  line: 26
  has: "bool user_solved = 0 == verify([PK_X, PK_Y, start, uint256(uint160(msg.sender))], _proof);"
  says: verifyProof runs a Groth16 check over BN254 with the fixed public key as input
  for: [what, evidence-1]
- id: solved
  source: "0x7817fa297edd88a21f9f99c0422f26c02af3f1a5"
  file: BabyItsMe.sol
  line: 28
  has: "solved[msg.sender] = start;"
  says: a passing proof records the caller as a solver
  for: [what, evidence-1]
- id: read
  source: "0x7817fa297edd88a21f9f99c0422f26c02af3f1a5"
  file: BabyItsMe.sol
  line: 16
  has: "return solved[address(uint160(_solution))] == _start;"
  says: verify only reads that record; nothing is paid
  for: [what, justification]
- id: pairing
  source: "0x7817fa297edd88a21f9f99c0422f26c02af3f1a5"
  file: Verifier.sol
  line: 104
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the check ends in the BN254 pairing precompile
  for: [what]
- id: not-payable
  source: "0x7817fa297edd88a21f9f99c0422f26c02af3f1a5"
  file: BabyItsMe.sol
  line: 24
  has: "function verifyProof(Proof memory _proof) external returns (bool) {"
  says: the proof call takes no value, and the contract has no receive or fallback, so it cannot be paid or hold ETH
  for: [notes]
- id: no-transfer
  source: "0x7817fa297edd88a21f9f99c0422f26c02af3f1a5"
  file: BabyItsMe.sol
  lines: [24, 33]
  has: "solved[msg.sender] = start;"
  says: the only state a solve changes is the solver record; the source moves no token or ETH
  for: [what, justification]
- id: curta-reads
  source: "0x0000000006bc8d9e5e9d436217b88de704a9f307"
  file: src/Curta.sol
  line: 150
  has: "if (!puzzle.verify(puzzle.generate(msg.sender), _solution)) {"
  says: Curta's solve reads a puzzle's verify, which for this puzzle is the solver record
  for: [what, evidence-2, notes]
- id: curta-closed
  source: "0x0000000006bc8d9e5e9d436217b88de704a9f307"
  file: src/Curta.sol
  line: 147
  has: "if (phase == 3) revert SubmissionClosed(_puzzleId);"
  says: Curta refuses a solve once the puzzle's submissions have closed
  for: [what, evidence-2]
- id: curta-window
  source: "0x0000000006bc8d9e5e9d436217b88de704a9f307"
  file: src/Curta.sol
  line: 41
  has: "uint256 constant SUBMISSION_LENGTH = 5 days;"
  says: submissions close five days after a puzzle's first solve
  for: [what, evidence-2]
- id: curta-puzzle
  call: "0x0000000006bc8d9e5e9d436217b88de704a9f307"
  fn: getPuzzle(uint32)(address,uint40,uint40)
  args: [11]
  is: ["0x7817fa297edd88a21f9f99c0422f26c02af3f1a5", 1684945403, 1684955375]
  says: Curta's puzzle 11 is this contract, first solved on 2023-05-24, so its submissions closed on 2023-05-29
  for: [what, evidence-2, notes]
- id: curta-pays-author
  source: "0x0000000006bc8d9e5e9d436217b88de704a9f307"
  file: src/Curta.sol
  line: 194
  has: "SafeTransferLib.safeTransferETH(getPuzzleAuthor[_puzzleId], ethRemaining);"
  says: a solve sends the solver's ETH to the puzzle's author; Curta pays the solver none
  for: [what, justification]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25d61-1e56-72e4-bef2-9c8d7d98af13, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Groth16 check (BabyItsMe.sol 26-28) only records a solver; Curta reads it (150), getPuzzle(11) dates its close to 2023, and Curta pays authors, not solvers (194)"
  claims: "3e3c3f5605096f614525f615ea0d0eccf5d31e2ed3454b97d90a14c051d7460e"
related: []
---

## What happens

BabyItsMe is a Curta puzzle: a Groth16 proof over BN254 records its caller as a solver. A forged proof records
anyone. Curta, which reads the record, closed this puzzle to new solves in 2023 and never pays a
solver, so nothing can be taken.

## Evidence

- In the [verified source](https://etherscan.io/address/0x7817fa297edd88a21f9f99c0422f26c02af3f1a5#code), verifyProof checks a Groth16 proof and, if it passes, records `solved[msg.sender]`; verify only reads that record.
- [Curta](https://etherscan.io/address/0x0000000006bc8d9e5e9d436217b88de704a9f307#code) reads the record in solve, refuses solves five days after a puzzle's first, and pays solvers nothing.

## Reviewer notes

### Mechanism

verifyProof (BabyItsMe.sol 25-35) runs the Groth16 verifier (Verifier.sol, pairing precompile 0x08) on the fixed
BabyJubjub key, a per-sender message and the sender, and stores the sender's start value. verify (16-18) answers
whether an address solved it. No owner, no proxy, no transfer in the source; it holds nothing. 43 transactions called
it from block 17,331,018 to 17,365,342, none in the 90 days to block 26,588,000. Rated LOW: the check guards an
auxiliary feature through which nothing can be taken.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces.
- The contract takes no value and holds nothing: value at the block is $0, and its only state write is the solver record (BabyItsMe.sol 24-33).
- Blockscout lists 23 calls to it, in blocks 17,330,165 to 17,365,338, from 21 accounts and two smart-contract wallets (0x4a69B81A, an EIP-7702 delegator, and 0xBDfeB543, a Calibur wallet); none is a protocol that pays.
- XATU traces from block 17,000,000 to 26,588,000: the only contract that calls it is Curta (0x0000000006bc8d9e), which called generate and verify inside solve(11, ...) from block 17,331,031 to 17,365,342; a view call made inside a transaction is in the trace, so no other contract read the record on chain. Curta's getPuzzle(11) names this contract and its first solve, so its submissions closed five days later (Curta.sol 41, 147), and nothing reopens them: the phase is computed from timestamps alone.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-10: answered the open question as far as the chain allows for #918: this contract cannot receive or pay, and its callers are user accounts and two smart wallets; whether an off-chain site rewards a recorded solve cannot be read from chain, so the question is restated and the entry stays a candidate.
- 2026-12-10: answered for #960 by casparschwa: the only contract that reads the record is Curta, which closed this puzzle in 2023 and pays solvers nothing; confirmed LOW.
