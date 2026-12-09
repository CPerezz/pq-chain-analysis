---
id: avosafe-6ec504a1-signed-shortcut-lost
format: 2
title:
status: candidate
severity:
justification:
category:
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6ec504a1bf9326a0153829d5c641cf6f3d1b01e7"
  name: "AvoSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6ec504a1bf9326a0153829d5c641cf6f3d1b01e7#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x12b967b8b9eddb5185922375f1f7dc1f3791d9dc"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level:
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

TODO: what this contract does, where it trusts the signature, what goes wrong.

## Evidence

TODO: one fact that shows the problem, with a link.

## Reviewer notes

### Mechanism

TODO: the path through the code, for this contract.

### Checks

- eth_getCode at block 26,590,000: 170 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,590,000: 0x12b967b8b9eddb5185922375f1f7dc1f3791d9dc
- Sourcify/Blockscout for 0x6ec504a1bf9326a0153829d5c641cf6f3d1b01e7: verified, name AvoSafe
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
