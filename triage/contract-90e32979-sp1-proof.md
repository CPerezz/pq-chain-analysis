---
id: contract-90e32979-sp1-proof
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
  address: "0x90e32979611db01cdfba49c1446995ecb97a26bf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x90e32979611db01cdfba49c1446995ecb97a26bf#code
  proxy_of: "0x43b41911afbd2dd2aedb7d5006cc9d2a567e87ca"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb5c7efdf812aafd384a755360e1d26c9f4bf441e"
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

- eth_getCode at block 26,588,000: 130 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x43b41911afbd2dd2aedb7d5006cc9d2a567e87ca
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: 0xb5c7efdf812aafd384a755360e1d26c9f4bf441e
- Sourcify/Blockscout for 0x90e32979611db01cdfba49c1446995ecb97a26bf: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x43b41911afbd2dd2aedb7d5006cc9d2a567e87ca: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
