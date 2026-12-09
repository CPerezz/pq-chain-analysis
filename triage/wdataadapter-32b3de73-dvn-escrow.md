---
id: wdataadapter-32b3de73-dvn-escrow
format: 2
title: 'WECAN lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x32b3de7372d867bfb031d70cb00994fa03413625"
  name: "WDATAAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x32b3de7372d867bfb031d70cb00994fa03413625#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2becf6555a96f59f1e188cb48d66cd275d9f496a"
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
  call: '0x32b3de7372d867bfb031d70cb00994fa03413625'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x32b3de7372d867bfb031d70cb00994fa03413625'
  fn: token()(address)
  is: '0xea60cd69f2b9fd6eb067bddbbf86a5bdeffbbc55'
  says: the adapter's token is WECAN
  for:
  - what
  - evidence-1
- id: held
  call: '0xea60cd69f2b9fd6eb067bddbbf86a5bdeffbbc55'
  fn: balanceOf(address)(uint256)
  args: ['0x32b3de7372d867bfb031d70cb00994fa03413625']
  is: 251536246348768000000000000
  says: the adapter holds 251,536,246 WECAN
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x32b3de7372d867bfb031d70cb00994fa03413625', 30168]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Solana
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000032b3de7372d867bfb031d70cb00994fa0341362500000000000000000000000000000000000000000000000000000000000075d8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b6700000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Solana needs 4 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x32b3de7372d867bfb031d70cb00994fa03413625']
  is: '0x2becf6555a96f59f1e188cb48d66cd275d9f496a'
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
- dvn-58249a2e-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 251,536,246 WECAN and releases them on a verified cross-chain transfer. Its Solana pathway needs 4 required DVNs; 4 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x32b3de7372d867bfb031d70cb00994fa03413625#readContract) is an OFT adapter for WECAN and holds 251,536,246 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 4 required DVNs for messages from Solana.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30168 (Solana), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 4 DVNs (0x06559ee3, 0x58249a2e, 0x589dedbd, 0xa4fe5a5b), 32 confirmations. 4 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x2becf655 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,152 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x2becf6555a96f59f1e188cb48d66cd275d9f496a
- Sourcify/Blockscout for 0x32b3de7372d867bfb031d70cb00994fa03413625: verified, name WDATAAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called WECAN.transfer in 94 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30168 only; owner() is 0x2becf6555a96f59f1e188cb48d66cd275d9f496a.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30168 was read.
