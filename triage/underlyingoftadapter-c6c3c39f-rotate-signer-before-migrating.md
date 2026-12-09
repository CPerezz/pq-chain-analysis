---
id: underlyingoftadapter-c6c3c39f-rotate-signer-before-migrating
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
  address: "0xc6c3c39fb71b7fa105aca56862a6d236f0817422"
  name: "UnderlyingOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc6c3c39fb71b7fa105aca56862a6d236f0817422#code
  proxy_of: "0x7e28319490ed729a1926e62dc528cc7d08270039"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc0a7c631f50abaaab9942839720803e16a24172d"
value:
  usd: 4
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

- eth_getCode at block 26,590,000: 965 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x7e28319490ed729a1926e62dc528cc7d08270039
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0xc0a7c631f50abaaab9942839720803e16a24172d
- the verified source of 0x7e28319490ed729a1926e62dc528cc7d08270039 can upgrade: _authorizeUpgrade in UnderlyingOFTAdapter does not always revert
- Sourcify/Blockscout for 0xc6c3c39fb71b7fa105aca56862a6d236f0817422: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x7e28319490ed729a1926e62dc528cc7d08270039: verified, name UnderlyingOFTAdapter
- value at block 26,590,000: 0.00 ETH + 1 priced token = $4

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
