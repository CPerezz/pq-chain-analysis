---
id: propammethereumfront-72bcf593-rotate-signer-before-migrating
format: 2
title:
status: candidate
severity:
justification:
category:
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x72bcf59370f5404b392b71fb737464eda4e3f3ab"
  name: "PropAMMEthereumFront"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x72bcf59370f5404b392b71fb737464eda4e3f3ab#code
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

- eth_getCode at block 26,590,000: 23,988 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x72bcf59370f5404b392b71fb737464eda4e3f3ab: verified, name PropAMMEthereumFront
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
