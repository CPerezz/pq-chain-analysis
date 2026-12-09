---
id: puzzle-4af905a9-groth16-puzzle
format: 2
title: GrothHacker puzzle mints prizes on BN254 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x4af905a972eab5020f965889ead5bb4a20c1c2c3"
  name: "Puzzle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4af905a972eab5020f965889ead5bb4a20c1c2c3#code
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
impact:
action:
evidence_level: source
checks:
- id: verify
  source: "0x4af905a972eab5020f965889ead5bb4a20c1c2c3"
  file: Puzzle.sol
  line: 55
  has: "verifyProof("
  says: solve requires a Groth16 proof bound to the caller to verify
  for: [what, evidence-1]
- id: mint
  source: "0x4af905a972eab5020f965889ead5bb4a20c1c2c3"
  file: Puzzle.sol
  line: 65
  has: "mintToken(msg.sender);"
  says: a solver is minted the prize NFT
  for: [what, evidence-1]
- id: refund
  source: "0x4af905a972eab5020f965889ead5bb4a20c1c2c3"
  file: Puzzle.sol
  line: 183
  has: "sender.transfer(gasSpent * gaspice);"
  says: solve refunds the solver's gas in ETH from the contract
  for: [what, notes]
- id: limit
  source: "0x4af905a972eab5020f965889ead5bb4a20c1c2c3"
  file: Puzzle.sol
  line: 21
  has: "uint256 private constant ENTRY_LIMIT = 12;"
  says: at most 12 prizes are minted
  for: [notes]
- id: pairing
  source: "0x4af905a972eab5020f965889ead5bb4a20c1c2c3"
  file: Verifier.sol
  line: 111
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what]
- id: no-proxy
  storage: "0x4af905a972eab5020f965889ead5bb4a20c1c2c3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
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

This puzzle mints a non-transferable GrothHacker NFT, and refunds the solver's gas in ETH, to whoever submits a
Groth16 proof over BN254 bound to their address. With the setup's trapdoor a quantum computer forges a solution.

## Evidence

- In the [verified source](https://etherscan.io/address/0x4af905a972eab5020f965889ead5bb4a20c1c2c3#code), solve verifies a proof bound to the caller, mints the prize and refunds the caller's gas.

## Reviewer notes

### Mechanism

solve (Puzzle.sol, from line 35) checks field ranges, verifies a Groth16 proof whose public input is the caller's address
(the Verifier calls the pairing precompile) and mints one of at most 12 soulbound NFTs; the refundGas modifier pays
the solver's gas in ETH. Owned (Ownable, Pausable); the owner can withdraw the ETH.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces since block 15,000,000, grouped by call type.

### Questions

- Are prizes left, and what ETH does it hold for refunds? Severity waits on that.

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
