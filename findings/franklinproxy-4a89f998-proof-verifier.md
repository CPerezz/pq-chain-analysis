---
id: franklinproxy-4a89f998-proof-verifier
format: 2
title: Franklin prototype rollup accepts BN254 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "selfdestruct pays the contract's ETH to the same address that is already its only operator."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  name: "FranklinProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4a89f998dce2453e96b795d47603c4b5a16144b0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 190
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Have the operator selfdestruct this test contract to take its ETH, rather than forging a block proof."
evidence_level: source
checks:
- id: verify
  source: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  file: FranklinProxy.sol
  line: 378
  has: "function verifyProof(Circuit circuitType, uint256[8] memory proof, bytes32 oldRoot, bytes32 newRoot, bytes32 finalHash)"
  says: blocks are accepted on a Groth16 proof per circuit
  for: [what, evidence-1]
- id: pairing
  source: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  file: FranklinProxy.sol
  line: 232
  has: "success := staticcall(sub(gas, 2000), 8, input, 768, out, 0x20)"
  says: the check calls the BN254 pairing precompile
  for: [what]
- id: exit
  source: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  file: FranklinProxy.sol
  line: 450
  has: "function exit() public payable {"
  says: exits go to the exitor module
  for: [what, evidence-1]
- id: operator-gate
  source: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  file: FranklinProxy.sol
  line: 355
  has: "require(operators[msg.sender] == true"
  says: committing and proving blocks needs a registered operator
  for: [what, justification, action]
- id: operator
  call: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  fn: "testCreator()(address)"
  is: "0x3f98bd77203f1bdac2bf71ca1d4e25214d542ebe"
  says: the contract's creator, registered as its one operator at deployment
  for: [justification, action]
- id: operator-registered
  call: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  fn: "operators(address)(bool)"
  args: ["0x3f98bd77203f1bdac2bf71ca1d4e25214d542ebe"]
  is: true
  says: that address is the registered operator
  for: [justification, action, evidence-2]
- id: operator-eoa
  code: "0x3f98bd77203f1bdac2bf71ca1d4e25214d542ebe"
  is: empty
  says: the creator/operator is a plain account, not a contract
  for: [justification, action]
- id: kill-switch
  source: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  file: FranklinProxy.sol
  lines: [13, 15]
  has: "selfdestruct(testCreator);"
  says: killThisTestContract pays the contract's ETH to testCreator, the same address as the operator
  for: [what, justification, action, evidence-2]
- id: noupgrade
  storage: "0x4a89f998dce2453e96b795d47603c4b5a16144b0"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: no EIP-1967 implementation is set; this contract's own code is fixed
  for: [upgradeable]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyProof (378) checks Groth16 on 0x08 (232); commit/verify is operator-only (355), operators set once in the constructor (407); node: creator 0x3f98bd77 is that operator, an EOA"
  claims: "f009bda0a0560fff66a4413ef236f2ec6e550e056ad33fcd8eda086251b2d886"
related: []
---

## What happens

This early Matter Labs rollup (Franklin) accepts deposit, transfer and exit blocks on Groth16 proofs over BN254.
With the setup's trapdoor a quantum computer could prove a false block, but a forged proof gives nobody anything
the contract's own operator cannot already take directly.

## Evidence

- In the [verified source](https://etherscan.io/address/0x4a89f998dce2453e96b795d47603c4b5a16144b0#code), verifyProof checks each block with a Groth16 verifier over BN254, and exit delegates to the exitor module.
- That same [verified source](https://etherscan.io/address/0x4a89f998dce2453e96b795d47603c4b5a16144b0#code) lets the contract's creator selfdestruct it, paying out its ETH to itself; that address is also the one registered operator who alone may commit or prove a block.

## Reviewer notes

### Mechanism

FranklinProxy delegates deposit, transfer and exit to modules fixed in its constructor and verifies each block with
Verify (Groth16, pairing precompile 0x08) against verification keys in code. Two other copies are filed under #415
(franklinproxy-d3e44a63, franklinproxy-7390e3a0). The source names itself test code and gives its creator a
killThisTestContract selfdestruct (lines 13-15) that pays the contract's own ETH balance to testCreator; that same
address is the contract's one registered operator (operators mapping, set once at construction with no way to add
another), so only it may commit or prove blocks, and it is a plain, live EOA. A forged proof would let that same
operator commit a false block, but it already holds a strictly simpler, unconditional path to the same ETH
(selfdestruct), and nobody else can even submit a block to exploit the forgery: the check protects nothing a
quantum computer could take that the operator could not already take without one.

### Checks

- Block 26,588,000: the source lines above; testCreator, operators and the operator's own code; the scaffold's
  header facts.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: rated for #666 by CPerezz:01a257f1; committing and proving are gated to one fixed operator, the
  same live EOA that can selfdestruct the contract: LOW. Holds $190; users can still call exit() permissionlessly,
  but completing a withdrawal needs that operator to commit and prove the exit block.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; the selfdestruct beneficiary (testCreator) is the same
  address as the sole operator, so the proof protects nothing it does not already hold unconditionally; justified
  LOW on that redundancy rather than on the operator gate alone, and corrected impact to funds-loss.
