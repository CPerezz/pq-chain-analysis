---
id: firnlogic-324b6f1a-bulletproof-elgamal-balances
format: 2
title: Older Firn logic pays withdrawals on BN254 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x324b6f1aa034433fc4135e4a59115d29c6e01605"
  name: "FirnLogic"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x324b6f1aa034433fc4135e4a59115d29c6e01605#code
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
impact:
action:
evidence_level: source
checks:
- id: withdraw
  source: "0x324b6f1aa034433fc4135e4a59115d29c6e01605"
  file: FirnLogic.sol
  line: 233
  has: "function withdraw(bytes32[N] calldata Y, bytes32[N] calldata C, bytes32 D, bytes32 u, uint64 epoch, uint32 amount, uint32 tip, bytes calldata proof, a"
  says: withdraw pays out on a proof
  for: [what, evidence-1]
- id: base
  source: "0x324b6f1aa034433fc4135e4a59115d29c6e01605"
  file: FirnLogic.sol
  line: 21
  has: "FirnBase immutable _base;"
  says: the logic acts on a fixed base contract that holds the funds
  for: [what, notes]
- id: ecadd
  source: "0x324b6f1aa034433fc4135e4a59115d29c6e01605"
  file: Utils.sol
  line: 85
  has: "if iszero(staticcall(gas(), 0x06, location, 0x80, r, 0x40)) {"
  says: the proofs use the BN254 addition precompile
  for: [what]
- id: gens
  source: "0x324b6f1aa034433fc4135e4a59115d29c6e01605"
  file: InnerProductVerifier.sol
  line: 21
  has: "Utils.Point memory gTemp = Utils.mapInto(\"g\");"
  says: the proof generators are hashed onto BN254, with no trusted setup
  for: [what, notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This older Firn logic contract pays confidential withdrawals from its base contract on a Bulletproof and Sigma
proof over BN254, with no trusted setup. Whoever finds a discrete log between the proof's generators opens a balance
two ways and withdraws more than was deposited.

## Evidence

- In the [verified source](https://etherscan.io/address/0x324b6f1aa034433fc4135e4a59115d29c6e01605#code), withdraw checks the withdrawal proof and pays from the immutable base; the generators are hashed onto BN254.

## Reviewer notes

### Mechanism

FirnLogic (FirnLogic.sol) runs deposit, transfer and withdraw against an immutable FirnBase that holds the ETH; the
proofs (InnerProductVerifier, Utils: ecAdd 0x06, ecMul 0x07) rest on discrete logs. The current Firn proxy
0x6cb5...b701 has its own card (firn-6cb5b67e); its storage names the same treasury 0x9f70...013b as this logic's slot
3. Calls from 2022; none in the 90 days to the block.

### Checks

- Block 26,588,000: the source lines and calls above; the scaffold's header facts.
- Activity from XATU traces, grouped by call type.

### Questions

- Is this logic still the logic its base accepts, and does that base hold funds?

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
