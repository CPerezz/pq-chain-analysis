---
id: skyoftadapter-1e1d4278-dvn-escrow
format: 2
title: 'USDS lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1e1d42781fc170ef9da004fb735f56f0276d01b8"
  name: "SkyOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e1d42781fc170ef9da004fb735f56f0276d01b8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbe8e3e3618f7474f8cb1d074a26affef007e98fb"
value:
  usd: 3952026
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
  call: '0x1e1d42781fc170ef9da004fb735f56f0276d01b8'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x1e1d42781fc170ef9da004fb735f56f0276d01b8'
  fn: token()(address)
  is: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  says: the adapter's token is USDS
  for:
  - what
  - evidence-1
- id: held
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: balanceOf(address)(uint256)
  args: ['0x1e1d42781fc170ef9da004fb735f56f0276d01b8']
  is: 3952101679957877590198533
  says: the adapter holds 3,952,102 USDS
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x1e1d42781fc170ef9da004fb735f56f0276d01b8', 30168]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Solana
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000001e1d42781fc170ef9da004fb735f56f0276d01b800000000000000000000000000000000000000000000000000000000000075d8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Solana requires 2 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x1e1d42781fc170ef9da004fb735f56f0276d01b8']
  is: '0xbe8e3e3618f7474f8cb1d074a26affef007e98fb'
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
---

## What happens

This LayerZero adapter holds 3,952,102 USDS on Ethereum and releases them when a transfer from another chain is verified. Its Solana pathway requires 2 DVNs; 2 of them check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x1e1d42781fc170ef9da004fb735f56f0276d01b8#readContract) is an OFT adapter for USDS and holds 3,952,102 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 2 DVNs for messages from Solana.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30168 (Solana), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x589dedbd, 0xa59ba433), 0 optional, 32 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xbe8e3e36 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 19,366 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xbe8e3e3618f7474f8cb1d074a26affef007e98fb
- Sourcify/Blockscout for 0x1e1d42781fc170ef9da004fb735f56f0276d01b8: verified, name SkyOFTAdapter
- value at block 26,588,000: 0.00 ETH + 1 priced token = $3,952,026
- Found from XATU traces: the endpoint called lzReceive on it, and it called USDS.transfer in 92 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30168 only; owner() is 0xbe8e3e3618f7474f8cb1d074a26affef007e98fb.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30168 was read.
