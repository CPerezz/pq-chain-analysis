---
id: wprladapter-545a519e-dvn-escrow
format: 2
title: 'WPEARL lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x545a519eeb32babf3ce48935abbc76745aa8358a"
  name: "WprlAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x545a519eeb32babf3ce48935abbc76745aa8358a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x46803ce6b68609caa7dc9c877d44ccb5774d9ec9"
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
  call: '0x545a519eeb32babf3ce48935abbc76745aa8358a'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x545a519eeb32babf3ce48935abbc76745aa8358a'
  fn: token()(address)
  is: '0x07696dcab55e62cfef953666b29fe1970518cb00'
  says: the adapter's token is WPEARL
  for:
  - what
  - evidence-1
- id: held
  call: '0x07696dcab55e62cfef953666b29fe1970518cb00'
  fn: balanceOf(address)(uint256)
  args: ['0x545a519eeb32babf3ce48935abbc76745aa8358a']
  is: 519419698800
  says: the adapter holds 5,194 WPEARL
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x545a519eeb32babf3ce48935abbc76745aa8358a', 30416]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30416
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000545a519eeb32babf3ce48935abbc76745aa8358a00000000000000000000000000000000000000000000000000000000000076d0'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004b000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000b0b2ef168f52f6d1e42f461e11117295ef992daf'
  says: the ULN config for endpoint 30416 needs 2 required DVNs plus 2 of 2 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x545a519eeb32babf3ce48935abbc76745aa8358a']
  is: '0x46803ce6b68609caa7dc9c877d44ccb5774d9ec9'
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
- dvn-a59ba433-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-b0b2ef16-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 5,194 WPEARL and releases them on a verified cross-chain transfer. Its endpoint 30416 pathway needs 2 required DVNs plus 2 of 2 optional DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x545a519eeb32babf3ce48935abbc76745aa8358a#readContract) is an OFT adapter for WPEARL and holds 5,194 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs plus 2 of 2 optional DVNs for messages from endpoint 30416.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30416 (endpoint 30416), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x589dedbd, 0xa59ba433) and 2 of 2 optional DVNs (0x38027580, 0xb0b2ef16), 1200 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough signer keys of every required DVN and of enough optional ones verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x46803ce6 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 17,822 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x46803ce6b68609caa7dc9c877d44ccb5774d9ec9
- Sourcify/Blockscout for 0x545a519eeb32babf3ce48935abbc76745aa8358a: verified, name WprlAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called WPEARL.transfer in 169 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30416 only; owner() is 0x46803ce6b68609caa7dc9c877d44ccb5774d9ec9.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30416 was read.
