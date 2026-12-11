---
id: contract-d1ad1336-fixed-signer
format: 2
title: This remitter carries a fixed attestor whose comparison is not read
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd1ad1336e4671f6d0f8fd20d6bf9d27eaa42b5c3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd1ad1336e4671f6d0f8fd20d6bf9d27eaa42b5c3#code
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
  call: "0xd1ad1336e4671f6d0f8fd20d6bf9d27eaa42b5c3"
  fn: attestor()(address)
  is: "0x0b7607ad8b52185a09ae888ac17e9563dffd816c"
  says: attestor is 0x0b7607ad8b52185a09ae888ac17e9563dffd816c
  for:
  - what
  - evidence-1
- id: entry
  selector: "0xd1ad1336e4671f6d0f8fd20d6bf9d27eaa42b5c3"
  fn: remit(address,uint256)
  says: remit(address,uint256) is in the runtime
  for:
  - what
- id: prec
  bytecode: "0xd1ad1336e4671f6d0f8fd20d6bf9d27eaa42b5c3"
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

A remittance contract with a fixed attestor, a keeper and a Permit2 flow (remit, feeCredit, nonces). The runtime calls ecrecover. Whether the recovered address is compared with attestor() is not read.

## Evidence

- attestor() is 0x0b7607ad8b52185a09ae888ac17e9563dffd816c at block 26,590,000 ([contract](https://etherscan.io/address/0xd1ad1336e4671f6d0f8fd20d6bf9d27eaa42b5c3#code)).
- The runtime calls the ecrecover precompile with all remaining gas and embeds that address ([bytecode](https://etherscan.io/address/0xd1ad1336e4671f6d0f8fd20d6bf9d27eaa42b5c3#code)).

## Reviewer notes

### Mechanism

remit(address,uint256) calls the ecrecover precompile. The runtime embeds 0x0b7607ad8b52185a09ae888ac17e9563dffd816c and the getter returns it. The comparison of the recovered address with that constant is the open question; the disassembly was followed to the ecrecover but not through the caller that compares.

### Checks

- eth_getCode at block 26,590,000: 17,803 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xd1ad1336e4671f6d0f8fd20d6bf9d27eaa42b5c3: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.

### Questions

- Is the address recovered by ecrecover compared with attestor() 0x0b7607ad8b52185a09ae888ac17e9563dffd816c? Which entry point does that gate, and what does that entry point move, release or lock?
