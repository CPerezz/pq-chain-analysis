---
id: contract-01d3a603-sp1-proof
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
  address: "0x01d3a6032df5f892dfa8a1fc11f04f1c123c985f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x01d3a6032df5f892dfa8a1fc11f04f1c123c985f#code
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
  bytecode: '0x01d3a6032df5f892dfa8a1fc11f04f1c123c985f'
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
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Contract 0x01d3a603 checks SP1 proofs through Succinct's SP1 gateway, whose v6.1.0 route runs Groth16 on BN254. A quantum computer could forge such a proof. What it releases or records on a forged proof, and who can repoint its verifier, are not established.

## Evidence

- [Contract 0x01d3a603](https://etherscan.io/address/0x01d3a6032df5f892dfa8a1fc11f04f1c123c985f#code) holds the SP1 verifier's address in its code; its source is not verified.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

Found from XATU traces (blocks 25,940,000 to 26,588,000) calling verifyProof (0x41493c60) on the SP1 gateway or v6.1.0; listed on #350.

### Checks

- eth_getCode at block 26,588,000: 8,257 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x01d3a6032df5f892dfa8a1fc11f04f1c123c985f: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- What do its four proof-taking functions record, and who reads the three boolean registries it keeps?
- Who can change the verifier? heimdall shows no owner function.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read by CPerezz:01a1f881 for #668 (decompiled with heimdall 0.9.2, which drops the proof logic here). Same eight selectors as contract-b79ff97e and contract-ebfb0acd: four functions taking two byte arrays (a proof and its public values), three boolean registries by uint256 key and one counter. Four logs in two transactions (events 0x7c1f59db and 0xe6db6ca3). Its caller 0x2c7db4c2 (Blockscout) is an unverified contract that its creator 0xF77B1876 called directly, with no ETH or tokens. No ETH here. Left a candidate.
