---
id: tokenmining-955bed06-sp1-proof
format: 2
title: TokenMining accepts mining roots on SP1 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: quantum-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x955bed06ef4f8e5d212e787cb013c1792140370c"
  name: "TokenMining"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x955bed06ef4f8e5d212e787cb013c1792140370c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdc5d0503b5dc246cdd8d50e7418f44b1f5dd00a5"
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
- id: verifier
  call: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  fn: verifier()(address)
  is: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  says: the stored verifier is SP1's v6.1.0 Groth16 verifier
  for: [what, evidence-2]
- id: verify-1046
  source: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  file: TokenMining.sol
  line: 1046
  has: IZkVerifier(v).verifyProof(k, publicValues, proofBytes);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: selector
  bytecode: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: epoch
  source: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  file: TokenMining.sol
  lines: [913, 921]
  has: if (pendingVkeyEta == 0 || block.timestamp < pendingVkeyEta) return;
  says: a new verifier applies only after its delay
  for: [what, notes]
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

TokenMining checks an SP1 proof for each submitted mining block with the verifier it stores, here SP1's v6.1.0 Groth16 verifier on BN254. A quantum computer could forge such a proof. The verifier changes only through a delayed epoch switch.

## Evidence

- [TokenMining](https://etherscan.io/address/0x955bed06ef4f8e5d212e787cb013c1792140370c#code) calls SP1's verifyProof (verified source).
- Its verifier is SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) over BN254.

## Reviewer notes

### Mechanism

The verifier and key apply through _applyIfDue and _pushEpoch (913-921); the proof check is at 1046 after the public values are bound to the block, root and evidence (1039-1045). #350: an admin submits roots, the proof only constrains that admin, the verifier changes through a 14-day timelock, nothing priced is held. XATU traces: 33 calls to v6.1.0.

### Checks

- eth_getCode at block 26,588,000: 22,885 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,588,000: 0xdc5d0503b5dc246cdd8d50e7418f44b1f5dd00a5
- Sourcify/Blockscout for 0x955bed06ef4f8e5d212e787cb013c1792140370c: verified, name TokenMining
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- What does an accepted block mint or release, and to whom?
- With an admin submitting roots, can a forged proof act without that admin? That decides the rating.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
