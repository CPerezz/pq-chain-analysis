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
- id: claim-looks-up-signer
  bytecode: '0xc999be490f5993a39e443865686951aab172c45a'
  has: 614438565b6159ec565b5090936001600160a01b038516915081156110725785926001600160a01b03610e8a613dd0565b168452600360205260408420835f5260205260405f20
  says: after recovering the receipt, claim reads the record kept under the buyer and the recovered signer (slot 3)
  for: [what, evidence-1, notes]
- id: settle-records-caller
  bytecode: '0xc999be490f5993a39e443865686951aab172c45a'
  has: 3389614d91565b905b82855260036020526040852060018060a01b0333165f52
  says: a seller's voucher function (0x38969482) checks the voucher with the caller and records it under the buyer and the caller
  for: [what, notes]
- id: admin-repair
  bytecode: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  has: 5265706169723a20616c726561647920616e6e6f756e636564
  says: 'the admin is a Repair contract that announces a new implementation before it applies it ("Repair: already announced")'
  for: [notes]
- id: repair-key
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: one key, 0x594aa03b, announces the Repair contract's upgrade sets
  for: [notes]
- id: repair-not-ended
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: ended()(bool)
  is: false
  says: that key has not given up its power to announce repairs
  for: [notes]
- id: repair-key-eoa
  code: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: empty
  says: the repair key is an account without code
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

This escrow locks a buyer's deposit for a seller's work. A seller who redeems the buyer's voucher gets a record under the buyer and the seller. A buyer's claim carries the seller's signed receipt, recovered with ECDSA to find that record; if the seller's account has real code, the claim fails.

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

- 2026-12-10: read again for #1040 by skylenet: the Repair admin 0x4841eb2b has one key, 0x594aa03b (an EOA, presumed live), which announces upgrade sets that wait seven days; ended() is false. No upgradeTo or upgradeToAndCall selector appears in its code, so how a set reaches the proxy stays the question.
- 2026-12-10: read for #1040 by skylenet: the receipt is the seller's. The implementation recovers ECDSA in one place, the claim (0x0e5f), which then reads slot 3 [buyer][recovered][id]; settle (0xc7b8f490) and 0x38969482 pass CALLER into the voucher check 0x4d91, and 0x38969482 records under [buyer][CALLER] (0x2d29, 0x2da0), so the recovered signer must be the seller who settled. PQ-15 stands. The proxy admin is a Repair contract (announce, wait, make); who drives it is the one question left, and it decides the rating.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
### Questions

- Does a set the repair key 0x594aa03b announces reach this proxy's implementation, and before the fork? The key is live (an EOA, never given up) and a set waits seven days, but the Repair contract holds no standard upgrade call, and its set paths also read a contest at 0x5ada3475 and a deadline of 2028-01-01. If a set replaces the implementation, the fix is a simple update (LOW); if not, the rating follows what the failed claim leaves locked.
