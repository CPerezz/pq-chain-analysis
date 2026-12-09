---
id: roboraadapter-13dddaf7-dvn-escrow
format: 2
title: 'GAIA lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x13dddaf776b4ed72eafe2b2f7dd540c8b28b14d6"
  name: "RoboraAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x13dddaf776b4ed72eafe2b2f7dd540c8b28b14d6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4fc553d6bb4235cb1419801b2304aaa96238d716"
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
  call: '0x13dddaf776b4ed72eafe2b2f7dd540c8b28b14d6'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x13dddaf776b4ed72eafe2b2f7dd540c8b28b14d6'
  fn: token()(address)
  is: '0x2ee7097bfdd98fce2ac08a1896038a7cd9aaed81'
  says: the adapter's token is GAIA
  for:
  - what
  - evidence-1
- id: held
  call: '0x2ee7097bfdd98fce2ac08a1896038a7cd9aaed81'
  fn: balanceOf(address)(uint256)
  args: ['0x13dddaf776b4ed72eafe2b2f7dd540c8b28b14d6']
  is: 75890509799834000000000000
  says: the adapter holds 75,890,510 GAIA
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x13dddaf776b4ed72eafe2b2f7dd540c8b28b14d6', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000013dddaf776b4ed72eafe2b2f7dd540c8b28b14d60000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for BNB Chain needs 4 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x13dddaf776b4ed72eafe2b2f7dd540c8b28b14d6']
  is: '0x60ade02795648956155badc57cee031ab14c0b22'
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
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 75,890,510 GAIA on Ethereum and releases them when a transfer from another chain is verified. Its BNB Chain pathway needs 4 required DVNs; 4 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x13dddaf776b4ed72eafe2b2f7dd540c8b28b14d6#readContract) is an OFT adapter for GAIA and holds 75,890,510 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 4 required DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it and no optional DVNs are set (ReceiveUlnBase, lines 90-123). For eid 30102 (BNB Chain), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 4 DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433), 20 confirmations. 4 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x60ade027 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 10,805 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x4fc553d6bb4235cb1419801b2304aaa96238d716
- Sourcify/Blockscout for 0x13dddaf776b4ed72eafe2b2f7dd540c8b28b14d6: verified, name RoboraAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called GAIA.transfer in 288 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30102 only; owner() is 0x4fc553d6bb4235cb1419801b2304aaa96238d716.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30102 was read.
