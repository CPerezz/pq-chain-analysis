---
id: contract-b57fe3df-fixed-signer
format: 2
title: This token sweeper carries a fixed signer whose comparison is not read
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb57fe3df4cc9f76c10473c808cece0be22f51713#code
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
  call: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  fn: SIGNER()(address)
  is: "0x17701ea4718c8228b26912d6dd81a64341a2d2b9"
  says: SIGNER is 0x17701ea4718c8228b26912d6dd81a64341a2d2b9
  for:
  - what
  - evidence-1
- id: entry
  bytecode: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  has: "2ce3f6a4"
  says: the dispatcher has the 0x2ce3f6a4 entry point
  for:
  - what
- id: prec
  bytecode: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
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

A token sweeper. sweepToken moves a token to SIGNER and requires msg.sender to be SIGNER; a second entry point calls ecrecover. Whether the recovered address is compared with SIGNER is not read.

## Evidence

- SIGNER() is 0x17701ea4718c8228b26912d6dd81a64341a2d2b9 at block 26,590,000 ([contract](https://etherscan.io/address/0xb57fe3df4cc9f76c10473c808cece0be22f51713#code)).
- The runtime calls the ecrecover precompile with all remaining gas and embeds that address ([bytecode](https://etherscan.io/address/0xb57fe3df4cc9f76c10473c808cece0be22f51713#code)).

## Reviewer notes

### Mechanism

the 0x2ce3f6a4 entry point calls the ecrecover precompile. The runtime embeds 0x17701ea4718c8228b26912d6dd81a64341a2d2b9 and the getter returns it. The comparison of the recovered address with that constant is the open question; the disassembly was followed to the ecrecover but not through the caller that compares.

### Checks

- eth_getCode at block 26,590,000: 4,628 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xb57fe3df4cc9f76c10473c808cece0be22f51713: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.

### Questions

- Is the address recovered by ecrecover compared with SIGNER() 0x17701ea4718c8228b26912d6dd81a64341a2d2b9? Which entry point does that gate, and what does that entry point move, release or lock?
