---
id: puzzle-4575d05f-groth16-puzzle
format: 2
title: A paused puzzle takes nothing from a forged BN254 Groth16 proof
status: confirmed
severity: LOW
justification: "The puzzle is paused and the owner withdrew its ETH in 2022, so a forged solution takes nothing."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x4575d05f604ec912148c79e79be09659186d63fa"
  name: "Puzzle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4575d05f604ec912148c79e79be09659186d63fa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1df9010766026c9f810f154feb8881a751f4c6a5"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: liveness
action: "Leave the puzzle paused and unfunded; unpausing reopens the prize and the gas refund to a forged proof."
evidence_level: source
checks:
- id: verify
  source: "0x4575d05f604ec912148c79e79be09659186d63fa"
  file: Puzzle.sol
  line: 56
  has: "verifyProof("
  says: solve requires a Groth16 proof bound to the caller to verify
  for: [what, evidence-1]
- id: mint
  source: "0x4575d05f604ec912148c79e79be09659186d63fa"
  file: Puzzle.sol
  line: 66
  has: "mintToken(msg.sender);"
  says: a solver is minted the prize NFT
  for: [what, evidence-1]
- id: refund
  source: "0x4575d05f604ec912148c79e79be09659186d63fa"
  file: Puzzle.sol
  line: 184
  has: "sender.transfer(gasSpent * gaspice);"
  says: solve refunds the solver's gas in ETH from the contract
  for: [what, notes]
- id: limit
  source: "0x4575d05f604ec912148c79e79be09659186d63fa"
  file: Puzzle.sol
  line: 21
  has: "uint256 private constant ENTRY_LIMIT = 12;"
  says: at most 12 prizes are minted
  for: [notes]
- id: pairing
  source: "0x4575d05f604ec912148c79e79be09659186d63fa"
  file: Verifier.sol
  line: 111
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what]
- id: no-proxy
  storage: "0x4575d05f604ec912148c79e79be09659186d63fa"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
- id: paused
  call: "0x4575d05f604ec912148c79e79be09659186d63fa"
  fn: "paused()(bool)"
  is: true
  says: the puzzle is paused, so solve reverts
  for: [what, justification, action]
- id: withdraw
  tx: "0x0a4ee21fb064fd2742b584d7eae4172d991638a980a77bc4e67a31d7c243a451"
  to: "0x4575d05f604ec912148c79e79be09659186d63fa"
  ok: true
  says: the owner withdrew the ETH the gas refunds came from
  for: [what, evidence-2, justification, action]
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
  note: "tools/verify_card.py, another model, from --prepare: paused() is true and the owner's withdraw took the ETH, so a forged Groth16 solution takes nothing; the source and the remaining checks agree."
  claims: "16644e9cf13fee91b54577acbb20a9e43837dcc51f839bee0b25f7fc7cd07105"
related: []
---

## What happens

This puzzle mints a non-transferable GrothHacker NFT, and refunds the solver's gas in ETH, to whoever submits a
Groth16 proof over BN254 bound to their address. A quantum computer could forge a solution, but the owner withdrew the
ETH in 2022 and paused the puzzle, so it takes nothing.

## Evidence

- In the [verified source](https://etherscan.io/address/0x4575d05f604ec912148c79e79be09659186d63fa#code), solve verifies a proof bound to the caller, mints the prize and refunds the caller's gas.
- The owner's [withdraw](https://etherscan.io/tx/0x0a4ee21fb064fd2742b584d7eae4172d991638a980a77bc4e67a31d7c243a451) took the ETH the refunds came from, and paused() is true at the block.

## Reviewer notes

### Mechanism

solve (Puzzle.sol, from line 35) checks field ranges, verifies a Groth16 proof whose public input is the caller's address
(the Verifier calls the pairing precompile) and mints one of at most 12 soulbound NFTs; the refundGas modifier pays the
solver's gas in ETH. Owned (Ownable, Pausable). The owner withdrew the contract's ETH at block 15287136 and the puzzle is
paused, so solve reverts today; the owner alone can unpause, which is the reopening condition, and with no ETH left the
refund pays nothing.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- paused() answers true, and the owner's withdraw at block 15287136 is the last ETH out; the address holds 0.00 ETH.
- The owner is 0x1df9010766026c9f810f154feb8881a751f4c6a5, a plain key, and Ownable has no renounce path in this source.
- Not a proxy (EIP-1967 slot empty); the prize counter and ENTRY_LIMIT = 12 are the only cap.

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: fifth reading for #850: the puzzle is paused, the owner withdrew its ETH in 2022 and it holds nothing, so a
  forged solution takes nothing; confirmed LOW.
