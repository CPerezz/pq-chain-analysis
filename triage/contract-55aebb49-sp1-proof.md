---
id: contract-55aebb49-sp1-proof
format: 2
title:
status: candidate
severity:
justification:
category:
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
evidence_level:
sources:
- who: "parithosh:01a257b2-46d3"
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

- eth_getCode at block 26,588,000: 8,570 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xd0d72e3b30e3527490d5526456d58d1ea32905e0
- Sourcify/Blockscout for 0x55aebb496f306b650048151fe9019d81819c6f47: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
