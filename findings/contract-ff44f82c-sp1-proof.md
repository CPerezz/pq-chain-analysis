---
id: contract-ff44f82c-sp1-proof
format: 2
title: A rollup records proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "A forged proof could settle this rollup's state; Succinct, the gateway's owner, can freeze the route it uses."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xff44f82c3c17f3eecb491f72413976ce94fb69c4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xff44f82c3c17f3eecb491f72413976ce94fb69c4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Ask Succinct to freeze route 0x4388a21c and add a post-quantum one; only a new deployment changes this verifier."
evidence_level: bytecode
checks:
- id: selector
  bytecode: '0xff44f82c3c17f3eecb491f72413976ce94fb69c4'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0xff44f82c3c17f3eecb491f72413976ce94fb69c4'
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
- id: rollup
  call: "0xff44f82c3c17f3eecb491f72413976ce94fb69c4"
  fn: "rollup()(address)"
  is: "0x4dceb440657f21083db8add07665f8ddbe1dcfc0"
  says: the contract serves the rollup 0x4dce…cfc0
  for: [what, evidence-1]
- id: verified
  call: "0xff44f82c3c17f3eecb491f72413976ce94fb69c4"
  fn: "verifiedCount()(uint256)"
  is: "1"
  says: it has verified one proof
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: rollup() names the rollup 0x4dce\u2026cfc0 it verifies proofs for, and gateway-owner with freeze-owner show Succinct can freeze the v6.1.0 route."
  claims: "67da893c2c9397e4016d906d6232b1dd73ef30a6f64ed14c1e53bc3a0144f4f8"
related: []
---

## What happens

This unverified contract checks the SP1 proofs of the rollup 0x4dce…cfc0 through Succinct's gateway, whose v6.1.0
route is Groth16 over BN254, and counts them. A quantum computer could forge a proof and settle a false rollup state;
Succinct, the gateway's owner, can freeze the route.

## Evidence

- [Contract 0xff44f82c](https://etherscan.io/address/0xff44f82c3c17f3eecb491f72413976ce94fb69c4#code) holds the SP1 verifier's address in its code, names the rollup 0x4dce…cfc0 and a willow program key, and its source is not verified.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.
- That [gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code) belongs to 0xcafe…6878, which alone can freeze the route.

## Reviewer notes

### Mechanism

Unverified bytecode of 3,387 bytes; its selectors name a rollup (0xcb23bcb5), a willowProgramVKey, an expectedVkSet,
an expectedFilterCommitment and a verifiedCount, plus SP1's verifyProof. So it records the proofs of a rollup and
counts them. One proof has been verified. No CALL opcode (0xf1) runs: the contract cannot move ETH or tokens and only
writes its record, so the rollup that reads it is where a false proof would be felt. It holds no ETH. The gateway's
owner alone sets routes (addRoute and freezeRoute, both onlyOwner).

### Checks

- Block 26,588,000: 3,387 bytes; the code holds the gateway address, the v6.1.0 route selector and the rollup getter.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL and no upgrade selector, so not a proxy.
- owner() and admin() at the block: no answer; no owner function in the dispatcher.
- Not verified on Sourcify or Blockscout; value at the block: 0.00 ETH + 0 priced tokens = $0.
- 2 transactions to it, the last at block 26,076,560.
- The fix does not need this contract: the gateway's owner can freeze route 0x4388a21c, which stops every v6.1.0 proof.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read by CPerezz:01a1f881 for #668 with heimdall 0.9.2.
- 2026-12-09: fifth reading for #850: the rollup getter names the purpose, one proof is verified, no CALL runs, and the
  gateway's owner can freeze the route; confirmed LOW.
