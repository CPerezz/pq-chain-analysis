---
id: contract-c05fe83f-signature-rechecked
format: 2
title: Escrow recovers a signed receipt only when the buyer claims, with ECDSA
status: candidate
severity:
justification: A signature another party relied on is recovered later; who signs it and what a failure changes are open.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xc05fe83f14b319931e36135ec0e79b64c2c1ba96'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xf44f4dfdaaf683507e38065322a7752674f764c0af655f1aa01181ea2b73dacb.sol
  proxy_of: '0xc999be490f5993a39e443865686951aab172c45a'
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
  storage: '0xc05fe83f14b319931e36135ec0e79b64c2c1ba96'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xc999be490f5993a39e443865686951aab172c45a'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: admin-slot
  storage: '0xc05fe83f14b319931e36135ec0e79b64c2c1ba96'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the EIP-1967 admin slot holds the account that can upgrade the proxy
  for:
  - notes
- id: claim
  bytecode: '0xc999be490f5993a39e443865686951aab172c45a'
  has: 457363726f773a206f6e6c792074686520627579657220636c61696d73
  says: 'the code holds the text "Escrow: only the buyer claims"'
  for:
  - what
  - evidence-1
- id: recover
  bytecode: '0xc999be490f5993a39e443865686951aab172c45a'
  has: a2a8918ca85bafe22016d0b997e4df60
  says: the escrow recovers signatures with ECDSA
  for:
  - what
  - evidence-1
- id: settle
  selector: '0xc999be490f5993a39e443865686951aab172c45a'
  fn: settle(address,uint256,uint256,uint256,bytes)
  says: sellers settle with a signed voucher
  for:
  - what
- id: wired
  logs: '0xc05fe83f14b319931e36135ec0e79b64c2c1ba96'
  topic: '0xcb1e6893a94f1584f97cfe7bc5f6468faace93d3346fd4cc35f1243252ac1ffe'
  from: 26576000
  to: 26590000
  count: 1
  says: the escrow was wired to its marketplace once
  for:
  - what
- id: admin-code
  code: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  is: contract
  says: the proxy's admin is a contract, not an end-of-life address
  for:
  - notes
- id: admin-live
  nonce: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  min: 1
  says: the admin keeps sending transactions, so it can act
  for:
  - notes
- id: admin-gated
  call: '0xc05fe83f14b319931e36135ec0e79b64c2c1ba96'
  fn: implementation()(address)
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the proxy answers implementation() only to its admin, as a transparent proxy does
  for:
  - notes
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This escrow locks a buyer's deposit for a seller's work in a marketplace. A buyer's claim carries a signed receipt that the escrow recovers with ECDSA at claim time and uses to find the payment. If that signer has moved its account to real code by then, the claim fails.

## Evidence

- The [decompiled claim](code/0xf44f4dfdaaf683507e38065322a7752674f764c0af655f1aa01181ea2b73dacb.sol) requires the buyer as caller, recovers a 65-byte signature and keys the payment by the recovered signer.

## Reviewer notes

### Mechanism

One tryRecover (0x59ec), called at pc 3679 in c23ef28b after require(buyer == CALLER) ("Escrow: only the buyer claims"); the recovered signer indexes mapping slot 3 [buyer][signer]. Other paths with vouchers and fund signatures (settle, 6eab61db "bad fund signature") reach the same recovery code. No ERC-1271. Transparent proxy, admin 0x4841eb2b (live, about 60 transactions). Same code as 0xbbe96e35 apart from immutables (token, library, court addresses). Holds nothing on Blockscout; the token is not priced.

### Checks

- eth_getCode at block 26,590,000: 794 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xc999be490f5993a39e443865686951aab172c45a
- EIP-1967 admin slot at block 26,590,000: 0x4841eb2b445e1ee2da4d88756f3a08f24f33376f
- Sourcify/Blockscout for 0xc05fe83f14b319931e36135ec0e79b64c2c1ba96: not verified
- Sourcify/Blockscout for 0xc999be490f5993a39e443865686951aab172c45a: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Code compared byte by byte with its twin: differences only at immutable addresses and the metadata.
- The admin slot holds a 9,121-byte contract that has sent 62 transactions; implementation() and admin() on the proxy revert for anyone else, as a transparent proxy does.
- The recovery runs in the linked library 0x5a95da2d, and the recovered signer keys the payment as a [buyer][signer] record there; who writes that record, and so whose signature the buyer later submits, is not established from this address.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
### Questions

- Who signs the receipt the buyer submits: if the seller (or another party) signed it and the buyer relies on it, a migration voids the buyer's claim (voided by migration); if it is the buyer's own signature, the same migration is a notice. The recovery the claim runs lives in the linked library, and the marketplace that records the payment is not reachable from this address, so this one fact still decides the pattern and the rating.
