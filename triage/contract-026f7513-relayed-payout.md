---
id: contract-026f7513-relayed-payout
format: 2
title: Payout store accepts an account's ECDSA signature for relayed payouts
status: candidate
severity:
justification: An account's own ECDSA key authorises a relayed payout; what moves and whether a direct path exists is open.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x026f75139fc123442f14ec0ba9af7be871a47126'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xefdc11efaeafc7868540eb9266553523b6e18358dbcc8e6218d3546dcbd0d2a0.sol
  proxy_of: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: impl
  storage: '0x026f75139fc123442f14ec0ba9af7be871a47126'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: admin-slot
  storage: '0x026f75139fc123442f14ec0ba9af7be871a47126'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the EIP-1967 admin slot holds the account that can upgrade the proxy
  for:
  - notes
- id: relayed
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: 63955ea367
  says: the store dispatches the relayed function 0x955ea367
  for:
  - what
  - evidence-1
- id: fee-cap
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: 56616c756553746f72653a206665652061626f7665203525206f662074686520
  says: the relayer fee is capped at 5% of the pay
  for:
  - what
  - evidence-1
- id: recover
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: a2a8918ca85bafe22016d0b997e4df60
  says: the store recovers signatures with ECDSA
  for:
  - what
  - evidence-1
- id: pay-lib
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: ffbc5ae49541ae5404c85c7ecdc9e68e9655e87e
  says: the payout is made through the library at 0xffbc5ae4
  for:
  - what
- id: fee-token
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: 7277e20423d62b5bc0511c2546b168a80c0b4633
  says: the relayer's fee is paid in token 0x7277e204
  for:
  - what
  - notes
- id: relayer-paid
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: e7f44ff900251fd9310d18af3d3f560baad17f3eec9b266de09a70365bdf269f
  says: it emits RelayerPaid for each relayed payout
  for:
  - notes
- id: lib-impl
  storage: '0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  says: the payout library is itself a proxy whose code is at 0xeddabd11
  for: [notes]
- id: lib-payto
  selector: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  fn: payToOf(address)
  says: the library answers where a key's pay goes (payToOf)
  for: [what, notes]
- id: store-asks-payto
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: '63464614c9'
  says: the store asks the library payToOf before it transfers pay
  for: [what, notes]
- id: lib-work-key
  bytecode: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  has: 506179546f3a206e6f74207369676e65642062792074686520776f726b206b65
  says: 'naming a wallet needs the work key''s signature ("PayTo: not signed by the work ke...")'
  for: [notes]
- id: lib-set-once
  bytecode: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  has: 506179546f3a20616c7265616479207365743b206f6e6c79206974732077616c
  says: 'a named wallet can be changed only by that wallet ("PayTo: already set; only its wal...")'
  for: [notes]
- id: admin-code
  code: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  is: contract
  says: the proxy's admin is a contract
  for: [notes]
- id: admin-live
  nonce: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  min: 1
  says: the admin has sent transactions, so it can act
  for: [notes]
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This store holds pay for accounts of a work marketplace. A relayer can have an account's pay sent, keeping a fee of at most 5%, if the account signed the request with ECDSA. A quantum computer that recovers an account's key could sign such requests; where the pay goes is not established.

## Evidence

- The [decompiled relayed function](code/0xefdc11efaeafc7868540eb9266553523b6e18358dbcc8e6218d3546dcbd0d2a0.sol) checks a deadline and a fee of at most 5% of the pay, recovers the account's signature and pays the relayer.

## Reviewer notes

### Mechanism

955ea367(address account, uint256[] items, uint256 fee, uint256 deadline, bytes sig): calls 0xffbc5ae4 for the account, requires the deadline, a fee within 5% (0x01f4 of 0x2710), recovers the signature (one ecrecover site, reached only from this selector) and pays the relayer in token 0x7277e204 (RelayerPaid). Transparent proxy, admin 0x4841eb2b (live). No transaction to the store up to the block.

### Checks

- eth_getCode at block 26,590,000: 794 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x4f9432f0ad3f450d4bf086adfb16b43133ac2531
- EIP-1967 admin slot at block 26,590,000: 0x4841eb2b445e1ee2da4d88756f3a08f24f33376f
- Sourcify/Blockscout for 0x026f75139fc123442f14ec0ba9af7be871a47126: not verified
- Sourcify/Blockscout for 0x4f9432f0ad3f450d4bf086adfb16b43133ac2531: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Holdings: none on Blockscout; token 0x7277e204 is not priced.
- Ruled out an ERC-1271 path: no isValidSignature call on this path.

### History

- 2026-12-10: read for #1040 by skylenet: the payout library 0xffbc5ae4 is a proxy over 0xeddabd11 (a PayTo registry, unverified): payToOf(key) gives the key's named wallet or the key; naming one needs the work key's ECDSA signature and the wallet's acceptance, and a named wallet changes only by itself. The store calls payToOf before transfers. The relayed path's own library call 0x02ae6313 has no match in the library's dispatcher, so whether 955ea367 runs and where it pays stays one question. The PQ-1 against PQ-19 question is dropped: a quantum forger takes pay through the signature whatever direct path exists.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-09: three facts added from the impl bytecode at block 26,590,000 (payout library, fee token, RelayerPaid); the question narrowed to the recipient and to whether a direct payout exists.

### Questions

- Does the relayed call 0x955ea367 send the key's pay to payToOf(key), the wallet the key named or else the key itself? The store asks payToOf before its transfers, and naming a wallet takes the work key's ECDSA signature and the wallet's acceptance, once; but the relayed path's first library call (0x02ae6313) is not a function of the library's code, so the route is not read. If the pay goes to payToOf, a forged key with no wallet named can name its own and take the pay (PQ-1, MEDIUM by upgrade); if the call cannot run, nothing moves through it.
