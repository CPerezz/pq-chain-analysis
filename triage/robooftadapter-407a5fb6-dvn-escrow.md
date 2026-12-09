---
id: robooftadapter-407a5fb6-dvn-escrow
format: 2
title: 'ROBO lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x407a5fb66cb1b3d50004f7091c08a27b42ba6d6f"
  name: "RoboOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x407a5fb66cb1b3d50004f7091c08a27b42ba6d6f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1e63183fb2123f0674582a5a2d251e72de0bd8bf"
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
  call: '0x407a5fb66cb1b3d50004f7091c08a27b42ba6d6f'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x407a5fb66cb1b3d50004f7091c08a27b42ba6d6f'
  fn: token()(address)
  is: '0x32b4d049fe4c888d2b92eecaf729f44df6b1f36e'
  says: the adapter's token is ROBO
  for:
  - what
  - evidence-1
- id: held
  call: '0x32b4d049fe4c888d2b92eecaf729f44df6b1f36e'
  fn: balanceOf(address)(uint256)
  args: ['0x407a5fb66cb1b3d50004f7091c08a27b42ba6d6f']
  is: 273093299272209000000000000
  says: the adapter holds 273,093,299 ROBO
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x407a5fb66cb1b3d50004f7091c08a27b42ba6d6f', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000407a5fb66cb1b3d50004f7091c08a27b42ba6d6f00000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  says: the ULN config for Base needs 1 required DVN plus 2 of 4 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x407a5fb66cb1b3d50004f7091c08a27b42ba6d6f']
  is: '0x1e63183fb2123f0674582a5a2d251e72de0bd8bf'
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
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-58249a2e-dvn-ecdsa-signers
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 273,093,299 ROBO and releases them on a verified cross-chain transfer. Its Base pathway needs 1 required DVN plus 2 of 4 optional DVNs; 1 of the required ones checks ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x407a5fb66cb1b3d50004f7091c08a27b42ba6d6f#readContract) is an OFT adapter for ROBO and holds 273,093,299 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 1 required DVN plus 2 of 4 optional DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30184 (Base), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 1 DVNs (0x589dedbd) and 2 of 4 optional DVNs (0x06559ee3, 0x38027580, 0x58249a2e, 0xa4fe5a5b), 15 confirmations. 1 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x1e63183f can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,351 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x1e63183fb2123f0674582a5a2d251e72de0bd8bf
- Sourcify/Blockscout for 0x407a5fb66cb1b3d50004f7091c08a27b42ba6d6f: verified, name RoboOFTAdapter
- value at block 26,588,000: 0.00 ETH + 1 priced token = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called ROBO.transfer in 76 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30184 only; owner() is 0x1e63183fb2123f0674582a5a2d251e72de0bd8bf.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30184 was read.
