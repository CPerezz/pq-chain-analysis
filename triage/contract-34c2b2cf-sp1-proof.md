---
id: contract-34c2b2cf-sp1-proof
format: 2
title: An unverified contract trusts SP1 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x34c2b2cf7a64b5541bbafd99f02f0ca874114e5d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x34c2b2cf7a64b5541bbafd99f02f0ca874114e5d#code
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
impact:
action:
evidence_level: bytecode
checks:
- id: selector
  bytecode: '0x34c2b2cf7a64b5541bbafd99f02f0ca874114e5d'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0x34c2b2cf7a64b5541bbafd99f02f0ca874114e5d'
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
- id: gateway-owner
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "owner()(address)"
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: the gateway's owner, the one address that can freeze the route this contract's proofs take
  for: [justification, evidence-3]
- id: freeze-owner
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: "src/SP1VerifierGateway.sol"
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: only the gateway's owner can freeze a route, which stops every proof through it
  for: [justification, evidence-3]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Contract 0x34c2b2cf checks SP1 proofs through Succinct's gateway, whose v6.1.0 route runs Groth16 on BN254, and writes
the result into its own record. A quantum computer could forge such a proof. What reads that record, and what a
forged proof settles, is not established: its source is not verified.

## Evidence

- [Contract 0x34c2b2cf](https://etherscan.io/address/0x34c2b2cf7a64b5541bbafd99f02f0ca874114e5d#code) holds the SP1 verifier's address in its code; its source is not verified.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.
- That [gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code) belongs to 0xcafe…6878, which alone can freeze the route.

## Reviewer notes

### Mechanism

Unverified bytecode of 2878 bytes. Its selectors name programVKey(), SP1's verifyProof and one function that records a uint32 under a uint256 key. It checks SP1's verifyProof through Succinct's gateway, whose v6.1.0
route is Groth16 over BN254. No CALL opcode (0xf1) runs in the contract, so a false proof cannot make it send ETH or
call a token: it can only write its own record and logs, and it holds no ETH. The gateway's owner alone sets routes
(addRoute and freezeRoute, both onlyOwner), so the one fix this card can name is a route freeze, not a change here.

### Checks

- Block 26,588,000: 2878 bytes; the code holds the gateway address and the verifyProof selector.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL and no upgrade selector, so not a proxy.
- owner() and admin() at the block: no answer; no owner function in the dispatcher.
- Not verified on Sourcify or Blockscout; value at the block: 0.00 ETH + 0 priced tokens = $0.
- 2 transactions to it, the last at block 26024919.
- The gateway's owner can freeze route 0x4388a21c, which stops every v6.1.0 proof, this contract's included.

### Questions

- What does the uint32 it records under a uint256 key decide, and who reads it? Nothing on chain is shown to. The contract cannot move ETH or tokens itself, so a forged proof's only direct effect is a false value.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read by CPerezz:01a1f881 for #668 with heimdall 0.9.2 (which drops the proof logic here).
- 2026-12-09: fifth reading for #850: it records a uint32 per uint256 key, no CALL runs, and the gateway owner can freeze the route; the fix path is checked, the impact is not, so it stays a candidate.
