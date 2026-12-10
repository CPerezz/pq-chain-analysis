---
id: contract-5ebd78c0-fixed-signer
format: 2
title: This escrow carries a fixed quote signer whose comparison is not read
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5ebd78c0feae1b9527ef9ead14caba290c554cb5#code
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
  call: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  fn: quoteSigner()(address)
  is: "0x374fe9dcce2cecf0c7f8bdb103a628ee30201df8"
  says: quoteSigner is 0x374fe9dcce2cecf0c7f8bdb103a628ee30201df8
  for:
  - what
  - evidence-1
- id: entry
  selector: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
  fn: refund(bytes32)
  says: refund(bytes32) is in the runtime
  for:
  - what
- id: prec
  bytecode: "0x5ebd78c0feae1b9527ef9ead14caba290c554cb5"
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

An escrow for quoted orders, with a quoteSigner, a settlementSigner and refunds. The runtime calls ecrecover. Whether the recovered address is compared with quoteSigner() is not read.

## Evidence

- quoteSigner() is 0x374fe9dcce2cecf0c7f8bdb103a628ee30201df8 at block 26,590,000 ([contract](https://etherscan.io/address/0x5ebd78c0feae1b9527ef9ead14caba290c554cb5#code)).
- The runtime calls the ecrecover precompile with all remaining gas and embeds that address ([bytecode](https://etherscan.io/address/0x5ebd78c0feae1b9527ef9ead14caba290c554cb5#code)).

## Reviewer notes

### Mechanism

refund(bytes32) calls the ecrecover precompile. The runtime embeds 0x374fe9dcce2cecf0c7f8bdb103a628ee30201df8 and the getter returns it. The comparison of the recovered address with that constant is the open question; the disassembly was followed to the ecrecover but not through the caller that compares.

### Checks

- eth_getCode at block 26,590,000: 7,633 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x5ebd78c0feae1b9527ef9ead14caba290c554cb5: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.

### Questions

- Is the address recovered by ecrecover compared with quoteSigner() 0x374fe9dcce2cecf0c7f8bdb103a628ee30201df8? Which entry point does that gate, and what does that entry point move, release or lock?
