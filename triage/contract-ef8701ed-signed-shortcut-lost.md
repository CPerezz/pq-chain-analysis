---
id: contract-ef8701ed-signed-shortcut-lost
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
  address: "0xef8701ed2e65eb840941dc1ff6ebb765720be0da"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xef8701ed2e65eb840941dc1ff6ebb765720be0da#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xb4c5b5235b98114e9dc227b54e088c11680b2385"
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

- eth_getCode at block 26,590,000: 44 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,590,000: 0xb4c5b5235b98114e9dc227b54e088c11680b2385
- Sourcify/Blockscout for 0xef8701ed2e65eb840941dc1ff6ebb765720be0da: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
