---
id: contract-ac027c90-ecdsa-only-signed-order
format: 2
title: Floor's order book takes signed orders only through ecrecover
status: candidate
severity: MEDIUM
justification: A forged order fills a maker's token at the forger's price; the proxy's admin can upgrade the book.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xac027c90c045d5b1d918b7ae99cd25bd2d5e9edd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xac027c90c045d5b1d918b7ae99cd25bd2d5e9edd#code
  proxy_of: "0x06ab0e5c05144e0695204891bbffdf87bebaf4da"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the order book to check a signer's code and ask accounts through ERC-1271, or move makers to a new book.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xac027c90c045d5b1d918b7ae99cd25bd2d5e9edd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000006ab0e5c05144e0695204891bbffdf87bebaf4da'
  says: the proxy's EIP-1967 slot names the order book 0x06ab0e5c
  for: [what]
- id: recover
  bytecode: '0x06ab0e5c05144e0695204891bbffdf87bebaf4da'
  has: '7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a08411614da0579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa15'
  says: the book recovers the order signer with ecrecover, s bound checked, full gas
  for: [what, evidence-1]
- id: order-sel
  bytecode: '0x06ab0e5c05144e0695204891bbffdf87bebaf4da'
  has: '63a28ff5a7'
  says: the dispatcher carries the signed order entry 0xa28ff5a7
  for: [what, evidence-2]
- id: take-sel
  bytecode: '0x06ab0e5c05144e0695204891bbffdf87bebaf4da'
  has: '63978b7c02'
  says: and the take entry 0x978b7c02 that fills it
  for: [what, evidence-2]
- id: domain
  call: '0xac027c90c045d5b1d918b7ae99cd25bd2d5e9edd'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ac027c90c045d5b1d918b7ae99cd25bd2d5e9edd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000944696e65466c6f6f720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the code behind the proxy answers eip712Domain with chain 1 and the proxy as verifying contract
  for: [what]
- id: no-1271
  bytecode: '0x06ab0e5c05144e0695204891bbffdf87bebaf4da'
  has: '1626ba7e'
  absent: true
  says: no ERC-1271 selector appears
  for: [what, justification]
- id: no-1271-shift
  bytecode: '0x06ab0e5c05144e0695204891bbffdf87bebaf4da'
  has: '630b135d3f60e11b'
  absent: true
  says: nor is that selector built by a shift
  for: [what]
- id: admin
  storage: '0xac027c90c045d5b1d918b7ae99cd25bd2d5e9edd'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the proxy's admin slot names 0x4841eb2b, which can upgrade it
  for: [justification, action]
sources:
- who: "skylenet:T-01a26175-b6fd-7519-8dd3-1d0c1687ffc0"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Floor's order book takes a maker's EIP-712 order: it recovers the signer with ecrecover (pc 0x4d79) and treats it as the order's maker, with a per-maker nonce and a deadline. No path asks that account for code or an ERC-1271 signature, so a forged order fills a maker's token at the forger's price.

## Evidence

- [The order book](https://etherscan.io/address/0xac027c90c045d5b1d918b7ae99cd25bd2d5e9edd#code) recovers the order signer with ecrecover at pc 0x4d79 and never calls ERC-1271.
- [take](https://etherscan.io/address/0xac027c90c045d5b1d918b7ae99cd25bd2d5e9edd#writeContract) fills a signed order; a maker lists only by signing.

## Reviewer notes

### Mechanism

The proxy 0xac027c90 delegatecalls 0x06ab0e5c (EIP-1967 slot). The signed entry 0xa28ff5a7 decodes an EIP-712 order, checks the deadline and the maker's nonce, builds the digest from the contract's own domain (eip712Domain reports the name DineFloor, chain 1 and the proxy as verifying contract) and recovers v, r, s with the s-bound-checked ecrecover at 0x4d79. The recovered address becomes the order's maker and is stored at 0x4dd4 to 0x4df4. take (0x978b7c02) fills it. No branch reads the signer's code size or calls ERC-1271.

### Checks

- Header facts at block 26,590,000; row 498 of the post-snapshot proxy rows (#524), family 0xc3b2b4f0.
- The proxy is upgradeable by the admin contract 0x4841eb2b; the implementation 0x06ab0e5c is unverified.
- eth_getCode at block 26,590,000: proxy 794 bytes, implementation 20,241 bytes
- Sourcify/Blockscout for 0xac027c90 and 0x06ab0e5c: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

Whether a maker can also list through a direct call: the book's other selectors are unresolved, and this card rests on the signed entry being the only listing path. If a direct listing exists, the card is a signed-shortcut notice instead.

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).
