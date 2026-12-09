---
id: pendleerc4626noredeemwithadapterandsupplycapsy-b1076b3e-signed-shortcut-lost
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
  address: "0xb1076b3e931ccd06fdd341721ae9e4be031e6623"
  name: "PendleERC4626NoRedeemWithAdapterAndSupplyCapSY"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb1076b3e931ccd06fdd341721ae9e4be031e6623#code
  proxy_of: "0x457991e4a780bb06876dae4f35642729c66f984c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa28c08f165116587d4f3e708743b4dee155c5e64"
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

- eth_getCode at block 26,590,000: 2,932 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x457991e4a780bb06876dae4f35642729c66f984c
- EIP-1967 admin slot at block 26,590,000: 0xa28c08f165116587d4f3e708743b4dee155c5e64
- Sourcify/Blockscout for 0xb1076b3e931ccd06fdd341721ae9e4be031e6623: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x457991e4a780bb06876dae4f35642729c66f984c: verified, name PendleERC4626NoRedeemWithAdapterAndSupplyCapSY
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
