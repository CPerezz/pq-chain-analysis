---
id: contract-c1543dc6-fixed-signer
format: 2
title: This relayer carries a fixed signer whose comparison is not read
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc1543dc6eaae3d49197dc651947f8c4804751a0a#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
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
- id: getter
  call: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  fn: signer()(address)
  is: "0x24ddc509b501570267bfe8b81b15d0a50ebb1e4a"
  says: signer is 0x24ddc509b501570267bfe8b81b15d0a50ebb1e4a
  for:
  - what
  - evidence-1
- id: entry
  bytecode: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  has: "04639662"
  says: the dispatcher has the 0x04639662 entry point
  for:
  - what
- id: prec
  bytecode: "0xc1543dc6eaae3d49197dc651947f8c4804751a0a"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Two payable entry points behind a reentrancy guard, a fixed signer and a handler. The runtime calls ecrecover. Whether the recovered address is compared with signer() is not read.

## Evidence

- signer() is 0x24ddc509b501570267bfe8b81b15d0a50ebb1e4a at block 26,590,000 ([contract](https://etherscan.io/address/0xc1543dc6eaae3d49197dc651947f8c4804751a0a#code)).
- The runtime calls the ecrecover precompile with all remaining gas and embeds that address ([bytecode](https://etherscan.io/address/0xc1543dc6eaae3d49197dc651947f8c4804751a0a#code)).

## Reviewer notes

### Mechanism

the 0x04639662 entry point calls the ecrecover precompile. The runtime embeds 0x24ddc509b501570267bfe8b81b15d0a50ebb1e4a and the getter returns it. The comparison of the recovered address with that constant is the open question; the disassembly was followed to the ecrecover but not through the caller that compares.

### Checks

- eth_getCode at block 26,590,000: 4,332 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xc1543dc6eaae3d49197dc651947f8c4804751a0a: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.

### Questions

- Is the address recovered by ecrecover compared with signer() 0x24ddc509b501570267bfe8b81b15d0a50ebb1e4a? Which entry point does that gate, and what does that entry point move, release or lock?
