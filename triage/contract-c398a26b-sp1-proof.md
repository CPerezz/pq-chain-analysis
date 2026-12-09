---
id: contract-c398a26b-sp1-proof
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
  address: "0xc398a26bd997168c3c966763b0a97829d14db655"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc398a26bd997168c3c966763b0a97829d14db655#code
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

- eth_getCode at block 26,588,000: 11,319 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xc398a26bd997168c3c966763b0a97829d14db655: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
