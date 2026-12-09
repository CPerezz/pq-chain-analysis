---
id: cpooloftadapter-a5ff39ea-dvn-escrow
format: 2
title: 'CPOOL lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xa5ff39ea51c1e2e9152d22b606ddc372ea2b1992"
  name: "CPOOLOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa5ff39ea51c1e2e9152d22b606ddc372ea2b1992#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x70ad50958312814e7370a52bda2b5da797ab64bc"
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
  call: '0xa5ff39ea51c1e2e9152d22b606ddc372ea2b1992'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xa5ff39ea51c1e2e9152d22b606ddc372ea2b1992'
  fn: token()(address)
  is: '0x66761fa41377003622aee3c7675fc7b5c1c2fac5'
  says: the adapter's token is CPOOL
  for:
  - what
  - evidence-1
- id: held
  call: '0x66761fa41377003622aee3c7675fc7b5c1c2fac5'
  fn: balanceOf(address)(uint256)
  args: ['0xa5ff39ea51c1e2e9152d22b606ddc372ea2b1992']
  is: 3811529403411000000000000
  says: the adapter holds 3,811,529 CPOOL
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xa5ff39ea51c1e2e9152d22b606ddc372ea2b1992', 30168]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Solana
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000a5ff39ea51c1e2e9152d22b606ddc372ea2b199200000000000000000000000000000000000000000000000000000000000075d8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Solana needs 2 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xa5ff39ea51c1e2e9152d22b606ddc372ea2b1992']
  is: '0x70ad50958312814e7370a52bda2b5da797ab64bc'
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

This LayerZero adapter holds 3,811,529 CPOOL on Ethereum and releases them when a transfer from another chain is verified. Its Solana pathway needs 2 required DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xa5ff39ea51c1e2e9152d22b606ddc372ea2b1992#readContract) is an OFT adapter for CPOOL and holds 3,811,529 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from Solana.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it and no optional DVNs are set (ReceiveUlnBase, lines 90-123). For eid 30168 (Solana), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x589dedbd, 0xa59ba433), 10 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x70ad5095 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,305 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x70ad50958312814e7370a52bda2b5da797ab64bc
- Sourcify/Blockscout for 0xa5ff39ea51c1e2e9152d22b606ddc372ea2b1992: verified, name CPOOLOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called CPOOL.transfer in 176 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30168 only; owner() is 0x70ad50958312814e7370a52bda2b5da797ab64bc.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30168 was read.
