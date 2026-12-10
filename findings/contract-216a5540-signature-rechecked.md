---
id: contract-216a5540-signature-rechecked
format: 2
title: Dispute court recovers a seller's signed receipt only when a buyer accuses
status: confirmed
severity: LOW
justification: A receipt the buyer relied on is recovered by ECDSA when it accuses; one live admin upgrades the court, so LOW.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x216a554054c127076a2a3e54b3b9e766a4cae680'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xec5f5abc8c01019a883176b81a9c6098cbcfef72ef951a6904967da0cfa11d8f.sol
  proxy_of: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the receipt check to ask the seller's account code, or settle open disputes, before a seller migrates.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x216a554054c127076a2a3e54b3b9e766a4cae680'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: admin-slot
  storage: '0x216a554054c127076a2a3e54b3b9e766a4cae680'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the EIP-1967 admin slot holds the account that can upgrade the proxy
  for:
  - notes
- id: accuse
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 632d60b07d
  says: the court dispatches the accusation 0x2d60b07d
  for:
  - what
  - evidence-1
- id: buyer
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 436f7572743a206f6e6c79207468652072656365697074277320627579657220
  says: 'the code holds the text "Court: only the receipt''s buyer accuses"'
  for:
  - what
  - evidence-1
- id: recover
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the court recovers signatures with ECDSA
  for:
  - what
  - evidence-1
- id: escrow
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: c05fe83f14b319931e36135ec0e79b64c2c1ba96
  says: the court reads the escrow at 0xc05fe83f
  for:
  - what
- id: admin-nonce
  nonce: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  min: 1
  says: the proxy admin has sent transactions, so it can upgrade the proxy
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: the court recovers the seller's 65-byte receipt signature with ECDSA when the buyer accuses, and the proxy admin is live with nonce 62 so one upgrade fixes it"
  claims: "24b90f9e6ec813f940f99463b9c0218a406c2b3d433a242db80c4bb8b1370994"
related: []
---

## What happens

This court settles disputes for an escrow of a work marketplace. A buyer accuses by presenting a signed receipt, which the court recovers with ECDSA at that later time. If the receipt's signer has moved its account to real code by then, the recovery fails and the accusation may fail with it.

## Evidence

- The [decompiled accusation](code/0xec5f5abc8c01019a883176b81a9c6098cbcfef72ef951a6904967da0cfa11d8f.sol) requires the receipt's buyer as caller and recovers a 65-byte signature over the receipt.

## Reviewer notes

### Mechanism

2d60b07d: require(msg.sender == receipt buyer), staticcalls escrow 0xc05fe83f fc484a8c for the buyer and for party arg16, requires a 65-byte signature with low s, recovers it (ecrecover) and compares with arg16, then reads the escrow again with the receipt fields. Transparent proxy (OpenZeppelin v5 layout) whose admin is 0x4841eb2b, a live account (61 transactions); it can upgrade. No transaction to the court up to the block.

### Checks

- eth_getCode at block 26,590,000: 794 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xb97b13a531caebaa42fc778f156b061eb2c12e5c
- EIP-1967 admin slot at block 26,590,000: 0x4841eb2b445e1ee2da4d88756f3a08f24f33376f
- Sourcify/Blockscout for 0x216a554054c127076a2a3e54b3b9e766a4cae680: not verified
- Sourcify/Blockscout for 0xb97b13a531caebaa42fc778f156b061eb2c12e5c: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Holdings: none on Blockscout; the marketplace token 0x7277e204 is not priced.
- Ruled out an ERC-1271 path: no isValidSignature selector in the implementation.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-09: rated and confirmed at block 26,590,000: the court re-checks the seller's signed receipt when the buyer accuses, so a migrated seller voids it; the proxy admin 0x4841eb2b is live (nonce 62), so one upgrade fixes it — LOW, funds-loss.
