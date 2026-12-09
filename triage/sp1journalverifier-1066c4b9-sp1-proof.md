---
id: sp1journalverifier-1066c4b9-sp1-proof
format: 2
title: SP1JournalVerifier passes SP1 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20"
  name: "SP1JournalVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20#code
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
evidence_level: source
checks:
- id: verify-44
  source: '0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20'
  file: SP1JournalVerifier.sol
  line: 44
  has: gateway.verifyProof(programVKey, publicValues, proofBytes);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: immutable-gateway
  source: '0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20'
  file: SP1JournalVerifier.sol
  line: 19
  has: ISP1Verifier public immutable gateway;
  says: the gateway address is fixed at deployment
  for: [what, notes]
- id: gateway
  call: '0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20'
  fn: gateway()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the adapter calls Succinct's SP1 gateway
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

SP1JournalVerifier passes the SP1 proofs of its one consumer, 0x19cff740, to Succinct's gateway, whose v6.1.0 route
is Groth16 over BN254. A quantum computer could forge a proof. What the consumer's snapshot roots gate or release, and
who can repoint the consumer's zkVerifier(), are not established.

## Evidence

- [SP1JournalVerifier](https://etherscan.io/address/0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20#code) calls SP1's verifyProof (verified source).
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.
- That [gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code) belongs to 0xcafe…6878, which alone can freeze the route.

## Reviewer notes

### Mechanism

A verified 809-byte adapter: one immutable gateway address and one function that passes (programVKey, publicValues,
proofBytes) to it. The gateway routes v6.1.0 to the Groth16 verifier over BN254. Consumer 0x19cff740 holds this adapter
as its zkVerifier; its own source is not verified, so what the snapshot roots it accepts gate, and who may repoint its
zkVerifier and with what delay, cannot be read here. The adapter itself holds nothing and has had one transaction.

### Checks

- Block 26,588,000: 809 bytes; verified source names SP1JournalVerifier; the immutable gateway is in slot 0 of the code.
- Not a proxy (EIP-1967 slot empty); the gateway is immutable, so only a new adapter changes it.
- Value at the block: 0.00 ETH + 0 priced tokens = $0; one transaction to it, at block 25,978,717.
- The gateway's owner can freeze route 0x4388a21c, which stops every v6.1.0 proof, this adapter's included.

### Questions

- What do the snapshot roots of its one consumer, 0x19cff740 (unverified source), gate or release, and who can repoint that consumer's zkVerifier()? Its own adapter is immutable, so the rating turns on the consumer.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: fifth reading for #850: the adapter and its gateway are established and the gateway's owner can freeze the
  route, but what the consumer releases is not, so it stays a candidate.
