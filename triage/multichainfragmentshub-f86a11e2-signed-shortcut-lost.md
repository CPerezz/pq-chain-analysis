---
id: multichainfragmentshub-f86a11e2-signed-shortcut-lost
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
  address: "0xf86a11e2fa4e71f6351091250cf1d02487783c19"
  name: "MultiChainFragmentsHub"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf86a11e2fa4e71f6351091250cf1d02487783c19#code
  proxy_of: "0xe5db1a5b74222631892fbde85f185c01f199d058"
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

- eth_getCode at block 26,590,000: 129 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xe5db1a5b74222631892fbde85f185c01f199d058
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify/Blockscout for 0xf86a11e2fa4e71f6351091250cf1d02487783c19: verified, name MultiChainFragmentsHubProxy
- Sourcify/Blockscout for 0xe5db1a5b74222631892fbde85f185c01f199d058: verified, name MultiChainFragmentsHub
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
