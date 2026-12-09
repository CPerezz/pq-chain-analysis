---
id: contract-1500fd78-signed-shortcut-lost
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
  address: "0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2#code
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
evidence_level:
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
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

- eth_getCode at block 26,590,000: 10,167 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x1500fd78c6946b6c061c465dabf4e6f20dbf11a2: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
