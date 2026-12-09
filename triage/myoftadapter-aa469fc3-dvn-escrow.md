---
id: myoftadapter-aa469fc3-dvn-escrow
format: 2
title: 'ANYONE lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xaa469fc353c0ccffc8fc192e021afbc4e5303892"
  name: "MyOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaa469fc353c0ccffc8fc192e021afbc4e5303892#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd40ba3400946b312ee087e08de163c8b2a3d825c"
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
  call: '0xaa469fc353c0ccffc8fc192e021afbc4e5303892'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xaa469fc353c0ccffc8fc192e021afbc4e5303892'
  fn: token()(address)
  is: '0xfeac2eae96899709a43e252b6b92971d32f9c0f9'
  says: the adapter's token is ANYONE
  for:
  - what
  - evidence-1
- id: held
  call: '0xfeac2eae96899709a43e252b6b92971d32f9c0f9'
  fn: balanceOf(address)(uint256)
  args: ['0xaa469fc353c0ccffc8fc192e021afbc4e5303892']
  is: 1414623147322000000000000
  says: the adapter holds 1,414,623 ANYONE
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xaa469fc353c0ccffc8fc192e021afbc4e5303892', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000aa469fc353c0ccffc8fc192e021afbc4e530389200000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Base needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xaa469fc353c0ccffc8fc192e021afbc4e5303892']
  is: '0xd40ba3400946b312ee087e08de163c8b2a3d825c'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 1,414,623 ANYONE on Ethereum and releases them when a transfer from another chain is verified. Its Base pathway needs 3 required DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xaa469fc353c0ccffc8fc192e021afbc4e5303892#readContract) is an OFT adapter for ANYONE and holds 1,414,623 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it and no optional DVNs are set (ReceiveUlnBase, lines 90-123). For eid 30184 (Base), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x06559ee3, 0x589dedbd, 0xa4fe5a5b), 10 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xd40ba340 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,048 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xd40ba3400946b312ee087e08de163c8b2a3d825c
- Sourcify/Blockscout for 0xaa469fc353c0ccffc8fc192e021afbc4e5303892: verified, name MyOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called ANYONE.transfer in 375 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30184 only; owner() is 0xd40ba3400946b312ee087e08de163c8b2a3d825c.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30184 was read.
