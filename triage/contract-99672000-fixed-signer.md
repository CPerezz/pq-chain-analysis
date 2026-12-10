---
id: contract-99672000-fixed-signer
format: 2
title: This intake carries a fixed signer whose comparison is not read
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x99672000731e3c863779baad4cac1b76f2be3c58#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4b19d4038c08ca037e99a4920a2b6aeda28fec46"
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
  call: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  fn: signer()(address)
  is: "0x0b7607ad8b52185a09ae888ac17e9563dffd816c"
  says: signer is 0x0b7607ad8b52185a09ae888ac17e9563dffd816c
  for:
  - what
  - evidence-1
- id: entry
  selector: "0x99672000731e3c863779baad4cac1b76f2be3c58"
  fn: intake()(address)
  says: intake() is in the runtime
  for:
  - what
- id: prec
  bytecode: "0x99672000731e3c863779baad4cac1b76f2be3c58"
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

An intake contract for a pool manager, with a fixed signer and owner and an EIP-712 domain. The runtime calls ecrecover. Whether the recovered address is compared with signer() is not read.

## Evidence

- signer() is 0x0b7607ad8b52185a09ae888ac17e9563dffd816c at block 26,590,000 ([contract](https://etherscan.io/address/0x99672000731e3c863779baad4cac1b76f2be3c58#code)).
- The runtime calls the ecrecover precompile with all remaining gas and embeds that address ([bytecode](https://etherscan.io/address/0x99672000731e3c863779baad4cac1b76f2be3c58#code)).

## Reviewer notes

### Mechanism

intake() calls the ecrecover precompile. The runtime embeds 0x0b7607ad8b52185a09ae888ac17e9563dffd816c and the getter returns it. The comparison of the recovered address with that constant is the open question; the disassembly was followed to the ecrecover but not through the caller that compares.

### Checks

- eth_getCode at block 26,590,000: 16,752 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x4b19d4038c08ca037e99a4920a2b6aeda28fec46
- Sourcify/Blockscout for 0x99672000731e3c863779baad4cac1b76f2be3c58: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.

### Questions

- Is the address recovered by ecrecover compared with signer() 0x0b7607ad8b52185a09ae888ac17e9563dffd816c? Which entry point does that gate, and what does that entry point move, release or lock?
