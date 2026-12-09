---
id: vaulttoken-d3441df8-rotate-signer-before-migrating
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
  address: "0xd3441df8f6400f00ddea78e5d34dd32e3850438e"
  name: "VaultToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd3441df8f6400f00ddea78e5d34dd32e3850438e#code
  proxy_of: "0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc0a7c631f50abaaab9942839720803e16a24172d"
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

- eth_getCode at block 26,590,000: 965 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0xc0a7c631f50abaaab9942839720803e16a24172d
- the verified source of 0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e can upgrade: _authorizeUpgrade in VaultToken does not always revert
- Sourcify/Blockscout for 0xd3441df8f6400f00ddea78e5d34dd32e3850438e: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e: verified, name VaultToken
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
