---
id: gizaoftadapter-0b0e004b-dvn-escrow
format: 2
title: 'GIZA lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0b0e004b88a9c37453ad75c450f1147e9dec97c3"
  name: "GizaOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0b0e004b88a9c37453ad75c450f1147e9dec97c3#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xa87dd67893ab39ace5c55501f6f9c1b390f86ae0"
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
  call: '0x0b0e004b88a9c37453ad75c450f1147e9dec97c3'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x0b0e004b88a9c37453ad75c450f1147e9dec97c3'
  fn: token()(address)
  is: '0x590830dfdf9a3f68afcdde2694773debdf267774'
  says: the adapter's token is GIZA
  for:
  - what
  - evidence-1
- id: held
  call: '0x590830dfdf9a3f68afcdde2694773debdf267774'
  fn: balanceOf(address)(uint256)
  args: ['0x0b0e004b88a9c37453ad75c450f1147e9dec97c3']
  is: 882090800192554000000000000
  says: the adapter holds 882,090,800 GIZA
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x0b0e004b88a9c37453ad75c450f1147e9dec97c3', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000000b0e004b88a9c37453ad75c450f1147e9dec97c300000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Base needs 2 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x0b0e004b88a9c37453ad75c450f1147e9dec97c3']
  is: '0xa87dd67893ab39ace5c55501f6f9c1b390f86ae0'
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
- verifiernetwork-d56e4eab-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 882,090,800 GIZA and releases them on a verified cross-chain transfer. Its Base pathway needs 2 required DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x0b0e004b88a9c37453ad75c450f1147e9dec97c3#readContract) is an OFT adapter for GIZA and holds 882,090,800 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30184 (Base), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x589dedbd, 0xd56e4eab), 20 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xa87dd678 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 17,667 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,588,000: 0xa87dd67893ab39ace5c55501f6f9c1b390f86ae0
- Sourcify/Blockscout for 0x0b0e004b88a9c37453ad75c450f1147e9dec97c3: verified, name GizaOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called GIZA.transfer in 91 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30184 only; owner() is 0xa87dd67893ab39ace5c55501f6f9c1b390f86ae0.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30184 was read.
