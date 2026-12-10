---
id: contract-f0b9fe84-fixed-signer
format: 2
title: This self-upgrading contract carries a fixed signer whose comparison is not read
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf0b9fe845a62af2ce023ccce32717e43cc96df09#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xbb772866ceedb937b6be19a1dedd733e9f54ee1a"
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
  call: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  fn: self()(address)
  is: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  says: self is 0xf0b9fe845a62af2ce023ccce32717e43cc96df09
  for:
  - what
  - evidence-1
- id: entry
  selector: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  fn: upgradeToWithSig(address,bytes)
  says: upgradeToWithSig(address,bytes) is in the runtime
  for:
  - what
- id: prec
  bytecode: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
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

A contract that upgrades and freezes itself on a signature (upgradeToWithSig, upgradeTo, freeze). The runtime calls ecrecover. Whether the recovered address is compared with self() is not read.

## Evidence

- self() is 0xf0b9fe845a62af2ce023ccce32717e43cc96df09 at block 26,590,000 ([contract](https://etherscan.io/address/0xf0b9fe845a62af2ce023ccce32717e43cc96df09#code)).
- The runtime calls the ecrecover precompile with all remaining gas and embeds that address ([bytecode](https://etherscan.io/address/0xf0b9fe845a62af2ce023ccce32717e43cc96df09#code)).

## Reviewer notes

### Mechanism

upgradeToWithSig(address,bytes) calls the ecrecover precompile. The runtime embeds 0xf0b9fe845a62af2ce023ccce32717e43cc96df09 and the getter returns it. The comparison of the recovered address with that constant is the open question; the disassembly was followed to the ecrecover but not through the caller that compares.

### Checks

- eth_getCode at block 26,590,000: 3,174 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- admin() at block 26,590,000: 0xbb772866ceedb937b6be19a1dedd733e9f54ee1a
- Sourcify/Blockscout for 0xf0b9fe845a62af2ce023ccce32717e43cc96df09: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.

### Questions

- Is the address recovered by ecrecover compared with self() 0xf0b9fe845a62af2ce023ccce32717e43cc96df09? Which entry point does that gate, and what does that entry point move, release or lock?
