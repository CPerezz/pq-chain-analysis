---
id: contract-05777be2-sp1-proof
format: 2
title: A settler marks deposits used on SP1 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "A forged proof could mark a deposit consumed through the gateway; Succinct, its owner, can freeze the route."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x05777be2d1a1135af6e6314705c238da7d07c542"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x05777be2d1a1135af6e6314705c238da7d07c542#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Ask Succinct to freeze route 0x4388a21c and add a post-quantum one; only a new deployment changes this contract's verifier."
evidence_level: bytecode
checks:
- id: gateway-in-code
  bytecode: '0x05777be2d1a1135af6e6314705c238da7d07c542'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: threshold
  call: "0x05777be2d1a1135af6e6314705c238da7d07c542"
  fn: "threshold()(uint256)"
  is: "2"
  says: two validators must agree
  for: [what, evidence-1]
- id: validators
  call: "0x05777be2d1a1135af6e6314705c238da7d07c542"
  fn: "validatorCount()(uint256)"
  is: "2"
  says: the settler has two validators
  for: [what, evidence-1]
- id: gateway-owner
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "owner()(address)"
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: the gateway's owner, the one address that can freeze the route this contract's proofs take
  for: [justification, action, evidence-3]
- id: freeze-owner
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: "src/SP1VerifierGateway.sol"
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: only the gateway's owner can freeze a route, which stops every proof through it
  for: [justification, action, evidence-3]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: threshold (2 of 2) and validators name the deposit settler, and gateway-owner with freeze-owner show Succinct alone can freeze the v6.1.0 route it uses."
  claims: "7c81d07d89d0ae9ad31218dcab66e0d4050fc7fa3506bde40d25a9ece181dd02"
related: []
---

## What happens

This unverified contract marks a deposit id consumed: it needs 2 of its 2 validators and an SP1 proof, which it checks
through Succinct's gateway, whose v6.1.0 route is Groth16 over BN254. A quantum computer could forge a proof and mark a
deposit used; Succinct can freeze the route.

## Evidence

- [Contract 0x05777be2](https://etherscan.io/address/0x05777be2d1a1135af6e6314705c238da7d07c542#code) holds the SP1 verifier's address in its code, keeps a validator threshold, and its source is not verified.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.
- That [gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code) belongs to 0xcafe…6878, which alone can freeze the route.

## Reviewer notes

### Mechanism

Unverified bytecode of 5677 bytes. Its selectors name a threshold (0x42cde4e8), a validator set (setValidator, isValidator), a consumed-deposit registry SP1's verifyProof is checked through Succinct's gateway, whose v6.1.0
route is Groth16 over BN254. No CALL opcode (0xf1) runs in the contract, so a false proof cannot make it send ETH or
call a token; it holds no ETH. The gateway's owner alone sets routes (addRoute and freezeRoute, both onlyOwner).

### Checks

- Block 26,588,000: 5677 bytes; the code holds the gateway address and the verifyProof selector.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL and no upgrade selector, so not a proxy.
- owner() is 0x4b7ccecc…d7d6, which sets the validators and the threshold; the verifier is a constant in code.
- Not verified on Sourcify or Blockscout; value at the block: 0.00 ETH + 0 priced tokens = $0.
- 3 transactions to it, the last at block 26157144.
- The fix does not need this contract: the gateway's owner can freeze route 0x4388a21c, which stops every v6.1.0 proof.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read by CPerezz:01a1f881 for #668 with heimdall 0.9.2.
- 2026-12-09: fifth reading for #850: the owner's threshold and validator set name a deposit settler that marks a deposit id consumed on a proof; confirmed LOW.
