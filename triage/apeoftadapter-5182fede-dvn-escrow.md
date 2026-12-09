---
id: apeoftadapter-5182fede-dvn-escrow
format: 2
title: 'APE lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x5182fede730b31a9cf7f49c5781214b4a99f2370"
  name: "ApeOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5182fede730b31a9cf7f49c5781214b4a99f2370#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4296ad3ac6af854fab874326f20f981952b06beb"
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
  call: '0x5182fede730b31a9cf7f49c5781214b4a99f2370'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x5182fede730b31a9cf7f49c5781214b4a99f2370'
  fn: token()(address)
  is: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  says: the adapter's token is APE
  for:
  - what
  - evidence-1
- id: held
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args: ['0x5182fede730b31a9cf7f49c5781214b4a99f2370']
  is: 0
  says: the adapter holds 0.00 APE
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x5182fede730b31a9cf7f49c5781214b4a99f2370', 30312]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30312
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000005182fede730b31a9cf7f49c5781214b4a99f23700000000000000000000000000000000000000000000000000000000000007668'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for endpoint 30312 needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x5182fede730b31a9cf7f49c5781214b4a99f2370']
  is: '0x4296ad3ac6af854fab874326f20f981952b06beb'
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
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 0.00 APE on Ethereum and releases them when a transfer from another chain is verified. Its endpoint 30312 pathway needs 3 required DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x5182fede730b31a9cf7f49c5781214b4a99f2370#readContract) is an OFT adapter for APE and holds 0.00 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from endpoint 30312.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it and no optional DVNs are set (ReceiveUlnBase, lines 90-123). For eid 30312 (endpoint 30312), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b), 20 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x4296ad3a can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,957 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x4296ad3ac6af854fab874326f20f981952b06beb
- Sourcify/Blockscout for 0x5182fede730b31a9cf7f49c5781214b4a99f2370: verified, name ApeOFTAdapter
- value at block 26,588,000: 0.02 ETH + 0 priced tokens = $25
- Found from XATU traces: the endpoint called lzReceive on it, and it called APE.transfer in 271 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30312 only; owner() is 0x4296ad3ac6af854fab874326f20f981952b06beb.
- value.usd counts only the lockbox token, APE, of which the adapter held none at the block; the $25 the scaffold read is other tokens sent to the address, which the adapter does not release.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30312 was read.
