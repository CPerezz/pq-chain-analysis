---
id: salesorderupgradeable-0afb39fe-rotate-signer-before-migrating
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
  address: "0x0afb39fed7a46a119752bc43b7edbc5b3ddaf5ea"
  name: "SalesOrderUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0afb39fed7a46a119752bc43b7edbc5b3ddaf5ea#code
  proxy_of: "0xa8113b5a72ab992d06b39eecfcf12fa422f27b0c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x77c5a209b3104fe3277305d1852ae2a46a123386"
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

- eth_getCode at block 26,590,000: 1,167 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xa8113b5a72ab992d06b39eecfcf12fa422f27b0c
- EIP-1967 admin slot at block 26,590,000: 0x77c5a209b3104fe3277305d1852ae2a46a123386
- Sourcify/Blockscout for 0x0afb39fed7a46a119752bc43b7edbc5b3ddaf5ea: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xa8113b5a72ab992d06b39eecfcf12fa422f27b0c: verified, name SalesOrderUpgradeable
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
