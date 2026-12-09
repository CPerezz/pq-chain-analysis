---
id: contract-10e46628-sp1-proof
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
  address: "0x10e466282fdec3470c9eb8d3a7ff9d4bc2bf9e82"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x10e466282fdec3470c9eb8d3a7ff9d4bc2bf9e82#code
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
  bytecode: '0x10e466282fdec3470c9eb8d3a7ff9d4bc2bf9e82'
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

Contract 0x10e46628 checks SP1 proofs through Succinct's SP1 gateway, whose v6.1.0 route runs Groth16 on BN254. A quantum computer could forge such a proof. What it releases or records on a forged proof, and who can repoint its verifier, are not established.

## Evidence

- [Contract 0x10e46628](https://etherscan.io/address/0x10e466282fdec3470c9eb8d3a7ff9d4bc2bf9e82#code) holds the SP1 verifier's address in its code; its source is not verified.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

Found from XATU traces (blocks 25,940,000 to 26,588,000) calling verifyProof (0x41493c60) on the SP1 gateway or v6.1.0; listed on #350.

### Checks

- eth_getCode at block 26,588,000: 2,060 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x10e466282fdec3470c9eb8d3a7ff9d4bc2bf9e82: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Who reads the verified-intent record it keeps, and what do they release?
- It has no owner function in its decompile and the gateway is a constant: only a new deployment changes the proof system.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read by CPerezz:01a1f881 for #668 (decompiled with heimdall 0.9.2). A variant of the intent-verification contracts contract-32c8134c and contract-6fb90a59 (same getters and the revert string "Intent not verified"); it calls the SP1 gateway and holds a second fixed address, 0xe0d2eda6. One log in total (event 0x8a58cc3d); no ETH. Left a candidate.
- 2026-12-09: Blockscout lists one direct transaction to it, by 0xca153dD5 (the creator of the FortuneFiProxy contracts that consume 32c8134c and 6fb90a59), calling selector 0x7449c3bf; no contract calls it.
