---
id: contract-ddef181a-sp1-proof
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
  address: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd0d72e3b30e3527490d5526456d58d1ea32905e0"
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
  bytecode: '0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Contract 0xddef181a checks SP1 proofs through SP1's v6.1.0 Groth16 verifier on BN254. A quantum computer could forge such a proof. What it releases or records on a forged proof, and who can repoint its verifier, are not established.

## Evidence

- [Contract 0xddef181a](https://etherscan.io/address/0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e#code) calls SP1's verifyProof (seen in its bytecode).
- Its verifier is SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) over BN254.

## Reviewer notes

### Mechanism

Found from XATU traces (blocks 25,940,000 to 26,588,000) calling verifyProof (0x41493c60) on the SP1 gateway or v6.1.0; listed on #350.

### Checks

- eth_getCode at block 26,588,000: 14,052 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xd0d72e3b30e3527490d5526456d58d1ea32905e0
- Sourcify/Blockscout for 0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- What does the contract release, mint or record when a proof passes?
- Who can change the verifier it calls (immutable, an owner, a timelock)? That decides the rating.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
