---
id: contract-55aebb49-sp1-proof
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
  address: "0x55aebb496f306b650048151fe9019d81819c6f47"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x55aebb496f306b650048151fe9019d81819c6f47#code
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
  bytecode: '0x55aebb496f306b650048151fe9019d81819c6f47'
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

Contract 0x55aebb49 checks SP1 proofs through SP1's v6.1.0 Groth16 verifier on BN254. A quantum computer could forge such a proof. What it releases or records on a forged proof, and who can repoint its verifier, are not established.

## Evidence

- [Contract 0x55aebb49](https://etherscan.io/address/0x55aebb496f306b650048151fe9019d81819c6f47#code) calls SP1's verifyProof (seen in its bytecode).
- Its verifier is SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) over BN254.

## Reviewer notes

### Mechanism

Found from XATU traces (blocks 25,940,000 to 26,588,000) calling verifyProof (0x41493c60) on the SP1 gateway or v6.1.0; listed on #350.

### Checks

- eth_getCode at block 26,588,000: 8,570 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xd0d72e3b30e3527490d5526456d58d1ea32905e0
- Sourcify/Blockscout for 0x55aebb496f306b650048151fe9019d81819c6f47: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- What does submitBatch's proof gate: it is followed by claimMany and a `Proven(uint32,address)` event, and the contract mints ERC-721 tokens. Who may call submitBatch?
- Can the owner repoint the verifier it calls? heimdall's output does not show it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read by CPerezz:01a1f881 for #668 (decompiled with heimdall 0.9.2; verifier left as a storage variable). It is an ERC-721 with votes and ERC-2981 royalty named "Bad Kids Test" (BKTEST), 5 tokens, owner 0xd0D72e3b, no ETH. Seven transactions: submitBatch and claimMany twice each by 0xa98E7189, setRoyalty by the owner, one transferFrom. Left a candidate.
