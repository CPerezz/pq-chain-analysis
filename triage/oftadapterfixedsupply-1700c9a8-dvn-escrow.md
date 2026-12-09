---
id: oftadapterfixedsupply-1700c9a8-dvn-escrow
format: 2
title: 'PORTAL lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1700c9a8b7761da105966efc6b02900b6a62bb33"
  name: "OFTAdapterFixedSupply"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1700c9a8b7761da105966efc6b02900b6a62bb33#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x057f2a872fccd5e28873bdecd293ae82062ae355"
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
  call: '0x1700c9a8b7761da105966efc6b02900b6a62bb33'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x1700c9a8b7761da105966efc6b02900b6a62bb33'
  fn: token()(address)
  is: '0x1bbe973bef3a977fc51cbed703e8ffdefe001fed'
  says: the adapter's token is PORTAL
  for:
  - what
  - evidence-1
- id: held
  call: '0x1bbe973bef3a977fc51cbed703e8ffdefe001fed'
  fn: balanceOf(address)(uint256)
  args: ['0x1700c9a8b7761da105966efc6b02900b6a62bb33']
  is: 5393440127293000000000000
  says: the adapter holds 5,393,440 PORTAL
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x1700c9a8b7761da105966efc6b02900b6a62bb33', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000001700c9a8b7761da105966efc6b02900b6a62bb3300000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000864b42dddc43a610e7506c163048c087f0b406ef000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc'
  says: the ULN config for Base needs 1 required DVN plus 1 of 2 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x1700c9a8b7761da105966efc6b02900b6a62bb33']
  is: '0x057f2a872fccd5e28873bdecd293ae82062ae355'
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
- dvn-864b42dd-dvn-ecdsa-signers
- verifiernetwork-d56e4eab-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 5,393,440 PORTAL and releases them on a verified cross-chain transfer. Its Base pathway needs 1 required DVN plus 1 of 2 optional DVNs; 1 of the required ones checks ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x1700c9a8b7761da105966efc6b02900b6a62bb33#readContract) is an OFT adapter for PORTAL and holds 5,393,440 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 1 required DVN plus 1 of 2 optional DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30184 (Base), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 1 DVNs (0x589dedbd) and 1 of 2 optional DVNs (0x864b42dd, 0xd56e4eab), 5 confirmations. 1 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x057f2a87 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 12,800 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x057f2a872fccd5e28873bdecd293ae82062ae355
- Sourcify/Blockscout for 0x1700c9a8b7761da105966efc6b02900b6a62bb33: verified, name OFTAdapterFixedSupply
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called PORTAL.transfer in 106 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30184 only; owner() is 0x057f2a872fccd5e28873bdecd293ae82062ae355.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30184 was read.
