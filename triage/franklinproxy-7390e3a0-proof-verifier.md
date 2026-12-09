---
id: franklinproxy-7390e3a0-proof-verifier
format: 2
title: Franklin prototype rollup accepts BN254 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  name: "FranklinProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7390e3a0a875d84de8fcbf4caaf32ca112d96466#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 147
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
  source: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  file: FranklinProxy.sol
  line: 378
  has: "function verifyProof(Circuit circuitType, uint256[8] memory proof, bytes32 oldRoot, bytes32 newRoot, bytes32 finalHash)"
  says: blocks are accepted on a Groth16 proof per circuit
  for: [what, evidence-1]
- id: pairing
  source: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  file: FranklinProxy.sol
  line: 232
  has: "success := staticcall(sub(gas, 2000), 8, input, 768, out, 0x20)"
  says: the check calls the BN254 pairing precompile
  for: [what]
- id: exit
  source: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  file: FranklinProxy.sol
  line: 450
  has: "function exit() public payable {"
  says: exits go to the exitor module
  for: [what, evidence-1]
- id: exitor
  call: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  fn: "exitor()(address)"
  is: "0xf77909567eac8e5b62dad93a0bb3d5d573d9b925"
  says: the exitor module
  for: [notes]
- id: running
  call: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  fn: "stopped()(bool)"
  is: false
  says: the contract is not stopped
  for: [what]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This early Matter Labs rollup (Franklin) accepts deposit, transfer and exit blocks on Groth16 proofs over BN254 and
pays exits from the ETH it holds, 0.1022 ETH at the block. With the setup's trapdoor a quantum computer proves a false
block and exits ETH it does not own.

## Evidence

- In the [verified source](https://etherscan.io/address/0x7390e3a0a875d84de8fcbf4caaf32ca112d96466#code), verifyProof checks each block with a Groth16 verifier over BN254, and exit delegates to the exitor module.

## Reviewer notes

### Mechanism

FranklinProxy delegates deposit, transfer and exit calls to modules fixed in its constructor (depositor, transactor,
exitor) and verifies each block with Verify (Groth16, pairing precompile 0x08) against verification keys in code. No
upgrade path is seen besides the fixed modules. No call since block 15,000,000.

### Checks

- Block 26,588,000: exitor, stopped, the ETH held (scaffold).
- Activity from XATU traces.

### Questions

- Who may commit and verify blocks (an operator only?), and can users still exit what they hold here?

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
