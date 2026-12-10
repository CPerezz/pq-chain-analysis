---
id: contract-f64ee448-fixed-signer
format: 2
title: This sale contract carries a fixed signer whose comparison is not read
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf64ee448f536181ebf691549a5cd5ace2482deab#code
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
- id: getter
  call: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  fn: signer()(address)
  is: "0x35b2b160c2738c862fd69ebc8d62793fa4cc8ddf"
  says: signer is 0x35b2b160c2738c862fd69ebc8d62793fa4cc8ddf
  for:
  - what
  - evidence-1
- id: entry
  selector: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  fn: pay(uint256)
  says: pay(uint256) is in the runtime
  for:
  - what
- id: prec
  bytecode: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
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

A sale contract with a fixed signer, a Safe, an investor and USDT payments (pay, filled, spent). The runtime calls ecrecover. Whether the recovered address is compared with signer() is not read.

## Evidence

- signer() is 0x35b2b160c2738c862fd69ebc8d62793fa4cc8ddf at block 26,590,000 ([contract](https://etherscan.io/address/0xf64ee448f536181ebf691549a5cd5ace2482deab#code)).
- The runtime calls the ecrecover precompile with all remaining gas and embeds that address ([bytecode](https://etherscan.io/address/0xf64ee448f536181ebf691549a5cd5ace2482deab#code)).

## Reviewer notes

### Mechanism

pay(uint256) calls the ecrecover precompile. The runtime embeds 0x35b2b160c2738c862fd69ebc8d62793fa4cc8ddf and the getter returns it. The comparison of the recovered address with that constant is the open question; the disassembly was followed to the ecrecover but not through the caller that compares.

### Checks

- eth_getCode at block 26,590,000: 11,561 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xf64ee448f536181ebf691549a5cd5ace2482deab: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.

### Questions

- Is the address recovered by ecrecover compared with signer() 0x35b2b160c2738c862fd69ebc8d62793fa4cc8ddf? Which entry point does that gate, and what does that entry point move, release or lock?
