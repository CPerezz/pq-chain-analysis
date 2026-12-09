---
id: morphooftadapter-50d3d6fd-dvn-escrow
format: 2
title: 'MORPHO lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x50d3d6fd7518682155e3c1b65fdd50e1b35649d9"
  name: "MorphoOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x50d3d6fd7518682155e3c1b65fdd50e1b35649d9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcba28b38103307ec8da98377fff9816c164f9afa"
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
  call: '0x50d3d6fd7518682155e3c1b65fdd50e1b35649d9'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x50d3d6fd7518682155e3c1b65fdd50e1b35649d9'
  fn: token()(address)
  is: '0x58d97b57bb95320f9a05dc918aef65434969c2b2'
  says: the adapter's token is MORPHO
  for:
  - what
  - evidence-1
- id: held
  call: '0x58d97b57bb95320f9a05dc918aef65434969c2b2'
  fn: balanceOf(address)(uint256)
  args: ['0x50d3d6fd7518682155e3c1b65fdd50e1b35649d9']
  is: 46332420350000000000000
  says: the adapter holds 46,332 MORPHO
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x50d3d6fd7518682155e3c1b65fdd50e1b35649d9', 30110]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Arbitrum
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000050d3d6fd7518682155e3c1b65fdd50e1b35649d9000000000000000000000000000000000000000000000000000000000000759e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000000000000000000000000000000000000000000200000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  says: the ULN config for Arbitrum needs 2 required DVNs plus 1 of 2 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x50d3d6fd7518682155e3c1b65fdd50e1b35649d9']
  is: '0xcba28b38103307ec8da98377fff9816c164f9afa'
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
  note: "tools/verify_card.py, another model, from --prepare: OFTAdapter._credit transfers escrowed MORPHO on endpoint-committed packets; brief checks show the Arbitrum lib needs 2 required + 1 of 2 optional DVNs, and the delegate can change them. PQ-5 fits."
  claims: "0d6a47e494ed91585bb098729a05c405023fec2c289b16f62fed44abb6d53490"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-373a6e5c-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 46,332 MORPHO and releases them on a verified cross-chain transfer. Its Arbitrum pathway needs 2 required DVNs plus 1 of 2 optional DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x50d3d6fd7518682155e3c1b65fdd50e1b35649d9#readContract) is an OFT adapter for MORPHO and holds 46,332 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs plus 1 of 2 optional DVNs for messages from Arbitrum.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30110 (Arbitrum), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x589dedbd, 0xa4fe5a5b) and 1 of 2 optional DVNs (0x06559ee3, 0x373a6e5c), 20 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xcba28b38 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 12,279 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xcba28b38103307ec8da98377fff9816c164f9afa
- Sourcify/Blockscout for 0x50d3d6fd7518682155e3c1b65fdd50e1b35649d9: verified, name MorphoOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called MORPHO.transfer in 30 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30110 only; owner() is 0xcba28b38103307ec8da98377fff9816c164f9afa.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
