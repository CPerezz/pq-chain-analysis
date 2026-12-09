---
id: superverseoftadapter-7217711a-dvn-escrow
format: 2
title: 'SUPER lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7217711a84b12d95c5bab6ab981d266456fbef56"
  name: "SuperVerseOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7217711a84b12d95c5bab6ab981d266456fbef56#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5ab3dc65a9c5a3c478912da08b5f89a2f3f98dc6"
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
  call: '0x7217711a84b12d95c5bab6ab981d266456fbef56'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x7217711a84b12d95c5bab6ab981d266456fbef56'
  fn: token()(address)
  is: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  says: the adapter's token is SUPER
  for:
  - what
  - evidence-1
- id: held
  call: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  fn: balanceOf(address)(uint256)
  args: ['0x7217711a84b12d95c5bab6ab981d266456fbef56']
  is: 4987316298056000000000000
  says: the adapter holds 4,987,316 SUPER
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x7217711a84b12d95c5bab6ab981d266456fbef56', 30106]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Avalanche
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000007217711a84b12d95c5bab6ab981d266456fbef56000000000000000000000000000000000000000000000000000000000000759a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Avalanche needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x7217711a84b12d95c5bab6ab981d266456fbef56']
  is: '0x5ab3dc65a9c5a3c478912da08b5f89a2f3f98dc6'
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
- ccipdvnadapter-771d10d0-dvn-ccip-offramp
---

## What happens

This LayerZero adapter holds 4,987,316 SUPER and releases them on a verified cross-chain transfer. Its Avalanche pathway needs 3 required DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x7217711a84b12d95c5bab6ab981d266456fbef56#readContract) is an OFT adapter for SUPER and holds 4,987,316 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from Avalanche.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30106 (Avalanche), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x589dedbd, 0x771d10d0, 0xd56e4eab), 15 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x5ab3dc65 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 17,743 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x5ab3dc65a9c5a3c478912da08b5f89a2f3f98dc6
- Sourcify/Blockscout for 0x7217711a84b12d95c5bab6ab981d266456fbef56: verified, name SuperVerseOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called SUPER.transfer in 113 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30106 only; owner() is 0x5ab3dc65a9c5a3c478912da08b5f89a2f3f98dc6.
- The required DVN 0x771d10d0 has its own card: ccipdvnadapter-771d10d0-dvn-ccip-offramp.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30106 was read.
