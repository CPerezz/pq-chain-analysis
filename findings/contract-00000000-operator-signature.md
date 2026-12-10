---
id: contract-00000000-operator-signature
format: 2
title: Liquidity vault accepts approvals from operator keys checked with ECDSA
status: confirmed
severity: LOW
justification: A forged operator key fills orders from the vault's own inventory; one live owner replaces the key or upgrades, so LOW.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x00000000d1b4f9cfdba3659bd36acd698fa39e1d'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xf43f17c1e3f0c51a8ac3b63a719619aef6cf71afcb569c05f803ccf1711c4777.sol
  proxy_of: '0x920d3d8a9407d0c4cebc68daaaf33ea4f8059757'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x933d23595a53c027be7b0376dc8bf07a2824c7aa'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the operator check with a post-quantum signer, or withdraw the vault's inventory, before the operator migrates.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x00000000d1b4f9cfdba3659bd36acd698fa39e1d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x920d3d8a9407d0c4cebc68daaaf33ea4f8059757'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: sell
  bytecode: '0x920d3d8a9407d0c4cebc68daaaf33ea4f8059757'
  has: 63be3ffa47
  says: the implementation dispatches 0xbe3ffa47
  for:
  - what
- id: buy
  bytecode: '0x920d3d8a9407d0c4cebc68daaaf33ea4f8059757'
  has: 63d12189e8
  says: the implementation dispatches 0xd12189e8
  for:
  - what
- id: recover
  bytecode: '0x920d3d8a9407d0c4cebc68daaaf33ea4f8059757'
  has: a2a8918ca85bafe22016d0b997e4df60
  says: the implementation recovers signers with ECDSA
  for:
  - what
  - evidence-1
- id: set-operator
  selector: '0x920d3d8a9407d0c4cebc68daaaf33ea4f8059757'
  fn: setOperator(address[],bool[])
  says: the owner flags operator keys
  for:
  - what
  - evidence-1
- id: operator
  logs: '0x00000000d1b4f9cfdba3659bd36acd698fa39e1d'
  topic: '0x966c160e1c4dbc7df8d69af4ace01e9297c3cf016397b7914971f2fbfa32672d'
  from: 26584215
  to: 26590000
  count: 1
  has: e3144156c528b006b3463792250de922e0bb4c04
  says: one operator, 0xe3144156, was flagged
  for:
  - what
- id: fill
  tx: '0x5cc7768dd2835767d5a17bc0407f4d67abc48ee0b0c06fcd5e641a6dcc01a9fa'
  to: '0x00000000d1b4f9cfdba3659bd36acd698fa39e1d'
  ok: 'true'
  says: an order paid USDC out of the vault for WETH
  for:
  - what
  - evidence-2
- id: owner-code
  code: '0x933d23595a53c027be7b0376dc8bf07a2824c7aa'
  is: empty
  says: the owner has no code, so one key replaces the operator
  for:
  - notes
  - justification
  - action
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the impl is UUPS with a live owner without code and setOperator, and a real fill paid USDC out of the vault, so one operator replaces the check"
  claims: "168aa6850059d3c043f4ef3c2d032838a1518a6f726f2a18842db578e819e31b"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the impl is UUPS with a live owner without code and setOperator, and a real fill paid USDC out of the vault, so one operator replaces the check"
  claims: "d1d4590f48f8ad7d42446a805836c72efbab4913873be628fd3f2d5f72e38b4a"
related: []
---

## What happens

This vault fills buy and sell orders out of its own USDC and WETH. One signature path recovers an ECDSA signer and accepts it only if the key is flagged as an operator; another asks signers with code to check their own signatures. A quantum computer with an operator key could approve orders.

## Evidence

- The [decompiled code](code/0xf43f17c1e3f0c51a8ac3b63a719619aef6cf71afcb569c05f803ccf1711c4777.sol) recovers a signer over an Ethereum signed-message digest and requires its operator flag.
- [An order](https://etherscan.io/tx/0x5cc7768dd2835767d5a17bc0407f4d67abc48ee0b0c06fcd5e641a6dcc01a9fa) took WETH from a user and paid USDC from the vault.

## Reviewer notes

### Mechanism

Two recovery sites share OZ tryRecover (0x5aca): at pc 4710 the digest is an Ethereum signed message and the recovered address must have a flag in the mapping at slot 0x0c (setOperator; operator 0xe3144156 at block 26,584,309); at pc 23015 a SignatureChecker checks EXTCODESIZE first and asks signers with code through ERC-1271. Both d12189e8 and be3ffa47 (buy and sell orders, BUY_ORDER_TYPEHASH, SELL_ORDER_TYPEHASH) reach the recovery. UUPS, owner 0x933d2359; liquidity added by the owner. Holds 3.89 USDC at the time of reading.

### Checks

- eth_getCode at block 26,590,000: 130 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x920d3d8a9407d0c4cebc68daaaf33ea4f8059757
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x933d23595a53c027be7b0376dc8bf07a2824c7aa
- Sourcify/Blockscout for 0x00000000d1b4f9cfdba3659bd36acd698fa39e1d: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x920d3d8a9407d0c4cebc68daaaf33ea4f8059757: not verified
- value at block 26,590,000: 0.00 ETH + 1 priced token = $4
- Upgraded to 0x920d3d8a at block 26,584,271 (Upgraded log).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-09: the impl read at block 26,590,000: UUPS (upgradeToAndCall and proxiableUUID) with owner 0x933d2359, so one live operator replaces the check; rated LOW, funds-loss on the vault's own inventory, and confirmed.
