---
id: eth2015nft-74f6a14d-sp1-proof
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
  address: "0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb"
  name: "ETH2015NFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x22e6fed9a9b8faabb8429afa85d02cfea63b5c04"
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

- eth_getCode at block 26,588,000: 15,930 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,588,000: 0x22e6fed9a9b8faabb8429afa85d02cfea63b5c04
- Sourcify/Blockscout for 0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb: verified, name ETH2015NFT
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
