---
id: wilderworldoftadapter-afde2490-dvn-escrow
format: 2
title: 'WILD lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xafde2490236bc64950def5472296aa0d9758db0d"
  name: "WilderWorldOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xafde2490236bc64950def5472296aa0d9758db0d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf2afa0e4e9b3219600eec4ed8b326540fd9a7db1"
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
  call: '0xafde2490236bc64950def5472296aa0d9758db0d'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xafde2490236bc64950def5472296aa0d9758db0d'
  fn: token()(address)
  is: '0x2a3bff78b79a009976eea096a51a948a3dc00e34'
  says: the adapter's token is WILD
  for:
  - what
  - evidence-1
- id: held
  call: '0x2a3bff78b79a009976eea096a51a948a3dc00e34'
  fn: balanceOf(address)(uint256)
  args: ['0xafde2490236bc64950def5472296aa0d9758db0d']
  is: 34994052952176000000000000
  says: the adapter holds 34,994,053 WILD
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xafde2490236bc64950def5472296aa0d9758db0d', 30168]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Solana
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000afde2490236bc64950def5472296aa0d9758db0d00000000000000000000000000000000000000000000000000000000000075d8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Solana needs 2 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xafde2490236bc64950def5472296aa0d9758db0d']
  is: '0xf2afa0e4e9b3219600eec4ed8b326540fd9a7db1'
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
---

## What happens

This LayerZero adapter holds 34,994,053 WILD on Ethereum and releases them when a transfer from another chain is verified. Its Solana pathway needs 2 required DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xafde2490236bc64950def5472296aa0d9758db0d#readContract) is an OFT adapter for WILD and holds 34,994,053 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from Solana.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it and no optional DVNs are set (ReceiveUlnBase, lines 90-123). For eid 30168 (Solana), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x38027580, 0x589dedbd), 32 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xf2afa0e4 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,048 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xf2afa0e4e9b3219600eec4ed8b326540fd9a7db1
- Sourcify/Blockscout for 0xafde2490236bc64950def5472296aa0d9758db0d: verified, name WilderWorldOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called WILD.transfer in 424 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30168 only; owner() is 0xf2afa0e4e9b3219600eec4ed8b326540fd9a7db1.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30168 was read.
