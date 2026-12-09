---
id: contract-f3a9412b-sp1-proof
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
  address: "0xf3a9412bb9abb3caeef3d4397e728564bc521196"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf3a9412bb9abb3caeef3d4397e728564bc521196#code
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
- id: gateway-in-code
  bytecode: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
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
- id: no-proxy-admin
  storage: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: no-proxy-beacon
  storage: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon slot is empty
  for:
  - notes
- id: no-owner-getter
  selector: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
  fn: 'owner()'
  absent: true
  says: the code has no owner getter
  for:
  - notes
- id: no-upgrade-and-call
  selector: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
  fn: 'upgradeToAndCall(address,bytes)'
  absent: true
  says: the code has no upgrade-and-call function either
  for:
  - notes
- id: no-proof-selector
  selector: '0xf3a9412bb9abb3caeef3d4397e728564bc521196'
  fn: 'verifyProof(bytes32,bytes,bytes)'
  absent: true
  says: the code holds the gateway's address but not the selector of the function it would call
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Contract 0xf3a9412b checks SP1 proofs through Succinct's SP1 gateway, whose v6.1.0 route runs Groth16 on BN254. A quantum computer could forge such a proof. What it releases or records on a forged proof, and who can repoint its verifier, are not established.

## Evidence

- [Contract 0xf3a9412b](https://etherscan.io/address/0xf3a9412bb9abb3caeef3d4397e728564bc521196#code) holds the SP1 verifier's address in its code; its source is not verified.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

Found from XATU traces (blocks 25,940,000 to 26,588,000) calling verifyProof (0x41493c60) on the SP1 gateway or v6.1.0; listed on #350.

### Checks

- eth_getCode at block 26,588,000: 1,608 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xf3a9412bb9abb3caeef3d4397e728564bc521196: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- What does the contract release, mint or record when a proof passes? Its source is not verified, so neither the chain
  nor the verified source answers it, and the entry stays a candidate until a decompilation shows the money path.
- How does it reach the gateway at all? Its code holds the gateway's address but not the verifyProof selector, so the
  call path is not established either; a decompilation has to show both.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read again for #850: the gateway's address is a constant in the code (no storage slot 0 to 15 is set),
  and there is no owner, admin or upgrade path, so only a new deployment changes it; but the code holds no
  verifyProof selector either, so how it calls the gateway is still open, as is the release question: a candidate.
