---
id: stonelayerzeroadapter-31290e76-dvn-escrow
format: 2
title: 'STONE lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x31290e76c7ad21867e4bdbe67e871de1919e9776"
  name: "StoneLayerZeroAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x31290e76c7ad21867e4bdbe67e871de1919e9776#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist.'
evidence_level: onchain
checks:
- id: adapter
  call: '0x31290e76c7ad21867e4bdbe67e871de1919e9776'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x31290e76c7ad21867e4bdbe67e871de1919e9776'
  fn: token()(address)
  is: '0x7122985656e38bdc0302db86685bb972b145bd3c'
  says: the adapter's token is STONE
  for:
  - what
  - evidence-1
- id: held
  call: '0x7122985656e38bdc0302db86685bb972b145bd3c'
  fn: balanceOf(address)(uint256)
  args: ['0x31290e76c7ad21867e4bdbe67e871de1919e9776']
  is: 23012911000000000000
  says: the adapter holds 23.01 STONE
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x31290e76c7ad21867e4bdbe67e871de1919e9776', 30362]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30362
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000031290e76c7ad21867e4bdbe67e871de1919e9776000000000000000000000000000000000000000000000000000000000000769a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for endpoint 30362 needs 4 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x31290e76c7ad21867e4bdbe67e871de1919e9776']
  is: '0xc1364ad857462e1b60609d9e56b5e24c5c21a312'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a1f881, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm an OFTAdapter holding 23.01 STONE that pays out via lzReceive/_credit, 4 required DVNs for eid 30362, and an EOA delegate that can change them; no other path or duplicate exists."
  claims: "08183baaf405f801c38b414df1bc46e937a63d604db9f9d0c8b358da61cbeda6"
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

This LayerZero adapter holds 23.01 STONE and releases them on a verified cross-chain transfer. Its endpoint 30362 pathway needs 4 required DVNs; 4 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x31290e76c7ad21867e4bdbe67e871de1919e9776#readContract) is an OFT adapter for STONE and holds 23.01 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 4 required DVNs for messages from endpoint 30362.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30362 (endpoint 30362), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 4 DVNs (0x06559ee3, 0x373a6e5c, 0x38027580, 0x589dedbd), 50 confirmations. 4 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xc1364ad8 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 10,507 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xc1364ad857462e1b60609d9e56b5e24c5c21a312
- Sourcify/Blockscout for 0x31290e76c7ad21867e4bdbe67e871de1919e9776: verified, name StoneLayerZeroAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called STONE.transfer in 46 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30362 only; owner() is 0xc1364ad857462e1b60609d9e56b5e24c5c21a312.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
