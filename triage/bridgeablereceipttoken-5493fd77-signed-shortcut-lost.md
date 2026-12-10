---
id: bridgeablereceipttoken-5493fd77-signed-shortcut-lost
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
  address: "0x5493fd779695875d2c5e23e6339f2b9368e3b5e6"
  name: "BridgeableReceiptToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5493fd779695875d2c5e23e6339f2b9368e3b5e6#code
  proxy_of: "0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9bc710f41554c1862f4a2ab26d9f44746fb5f0a6"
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

- eth_getCode at block 26,590,000: 2,001 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491
- EIP-1967 admin slot at block 26,590,000: 0x9bc710f41554c1862f4a2ab26d9f44746fb5f0a6
- Sourcify/Blockscout for 0x5493fd779695875d2c5e23e6339f2b9368e3b5e6: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491: verified, name BridgeableReceiptToken
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
