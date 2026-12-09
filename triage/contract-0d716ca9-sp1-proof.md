---
id: contract-0d716ca9-sp1-proof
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
  address: "0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc#code
  proxy_of: "0x8ee36ecdcf6af8a42c09554cc03c415554a20b42"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x919bf7ba0795bb7e69d6920864ecb3861a2359dd"
value:
  usd: 5020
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

- eth_getCode at block 26,588,000: 130 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x8ee36ecdcf6af8a42c09554cc03c415554a20b42
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: 0x919bf7ba0795bb7e69d6920864ecb3861a2359dd
- Sourcify/Blockscout for 0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x8ee36ecdcf6af8a42c09554cc03c415554a20b42: not verified
- value at block 26,588,000: 0.00 ETH + 1 priced token = $5,020

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
