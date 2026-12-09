---
id: myoftadapter-2699e194-dvn-escrow
format: 2
title: 'OVR lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x2699e194dfdb0d560928d6a41ed229ee0ac0b0cf"
  name: "MyOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2699e194dfdb0d560928d6a41ed229ee0ac0b0cf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x50e8160fb41f097910369491cd22877e5ff6698b"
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
  call: '0x2699e194dfdb0d560928d6a41ed229ee0ac0b0cf'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x2699e194dfdb0d560928d6a41ed229ee0ac0b0cf'
  fn: token()(address)
  is: '0x21bfbda47a0b4b5b1248c767ee49f7caa9b23697'
  says: the adapter's token is OVR
  for:
  - what
  - evidence-1
- id: held
  call: '0x21bfbda47a0b4b5b1248c767ee49f7caa9b23697'
  fn: balanceOf(address)(uint256)
  args: ['0x2699e194dfdb0d560928d6a41ed229ee0ac0b0cf']
  is: 945432935069000000000000
  says: the adapter holds 945,433 OVR
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x2699e194dfdb0d560928d6a41ed229ee0ac0b0cf', 30302]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30302
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000002699e194dfdb0d560928d6a41ed229ee0ac0b0cf000000000000000000000000000000000000000000000000000000000000765e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e300000000000000000000000009f45834f0c8042e36935781b944443e906886a87000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  says: the ULN config for endpoint 30302 needs 2 required DVNs plus 2 of 4 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x2699e194dfdb0d560928d6a41ed229ee0ac0b0cf']
  is: '0x50e8160fb41f097910369491cd22877e5ff6698b'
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
  note: "tools/verify_card.py, another model, from --prepare: Source and node checks settle it: OFT adapter holds 945,433 OVR, releases it in _credit on lzReceive, and eid 30302 uses 2 required + 2-of-4 optional DVNs; delegate 0x50e8160f can change them."
  claims: "1306216211e80cdc695b6466cd7df8e7e877ebd86bdfd477c6894596933c5c41"
- who: "CPerezz:01a1f881, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OFTAdapter._credit safeTransfers escrow on lzReceive; checks confirm 945,433 OVR, lib 0xc02ab410, 2 required + 2-of-4 optional DVNs for eid 30302, delegate can change; PQ-5 fits."
  claims: "0fbb7cfd1ccc0e793fc86e51fd52b79a04d2fcb320485fdf9b032206fe66b1c0"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-3a4636e9-dvn-ecdsa-signers
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-9f45834f-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 945,433 OVR and releases them on a verified cross-chain transfer. Its endpoint 30302 pathway needs 2 required DVNs plus 2 of 4 optional DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x2699e194dfdb0d560928d6a41ed229ee0ac0b0cf#readContract) is an OFT adapter for OVR and holds 945,433 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs plus 2 of 4 optional DVNs for messages from endpoint 30302.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30302 (endpoint 30302), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x589dedbd, 0xa59ba433) and 2 of 4 optional DVNs (0x38027580, 0x3a4636e9, 0x9f45834f, 0xa4fe5a5b), 15 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x50e8160f can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,048 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x50e8160fb41f097910369491cd22877e5ff6698b
- Sourcify/Blockscout for 0x2699e194dfdb0d560928d6a41ed229ee0ac0b0cf: verified, name MyOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called OVR.transfer in 24 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30302 only; owner() is 0x50e8160fb41f097910369491cd22877e5ff6698b.
- The optional DVN 0x9f45834f has its own card: dvn-9f45834f-dvn-ecdsa-signers.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes; every required DVN has a confirmed ECDSA-quorum card, and so do three of the four optional ones, so the threshold of 2 is met without 0x9f45834f, whose own card (a candidate from #656) is a single ECDSA key; other pathways are outside this claim, so the questions are closed.
