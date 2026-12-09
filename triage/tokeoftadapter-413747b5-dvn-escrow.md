---
id: tokeoftadapter-413747b5-dvn-escrow
format: 2
title: 'TOKE lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x413747b50c78ffb67783ed7fb9736df5db37aabe"
  name: "TokeOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x413747b50c78ffb67783ed7fb9736df5db37aabe#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4dd38bbde0a5651bb0ffe5d468144d616b84b7b2"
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
  call: '0x413747b50c78ffb67783ed7fb9736df5db37aabe'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x413747b50c78ffb67783ed7fb9736df5db37aabe'
  fn: token()(address)
  is: '0x2e9d63788249371f1dfc918a52f8d799f4a38c94'
  says: the adapter's token is TOKE
  for:
  - what
  - evidence-1
- id: held
  call: '0x2e9d63788249371f1dfc918a52f8d799f4a38c94'
  fn: balanceOf(address)(uint256)
  args: ['0x413747b50c78ffb67783ed7fb9736df5db37aabe']
  is: 1297058167084000000000000
  says: the adapter holds 1,297,058 TOKE
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x413747b50c78ffb67783ed7fb9736df5db37aabe', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000413747b50c78ffb67783ed7fb9736df5db37aabe00000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Base needs 2 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x413747b50c78ffb67783ed7fb9736df5db37aabe']
  is: '0x4dd38bbde0a5651bb0ffe5d468144d616b84b7b2'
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

This LayerZero adapter holds 1,297,058 TOKE on Ethereum and releases them when a transfer from another chain is verified. Its Base pathway needs 2 required DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x413747b50c78ffb67783ed7fb9736df5db37aabe#readContract) is an OFT adapter for TOKE and holds 1,297,058 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it and no optional DVNs are set (ReceiveUlnBase, lines 90-123). For eid 30184 (Base), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x589dedbd, 0xa59ba433), 10 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x4dd38bbd can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,088 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x4dd38bbde0a5651bb0ffe5d468144d616b84b7b2
- Sourcify/Blockscout for 0x413747b50c78ffb67783ed7fb9736df5db37aabe: verified, name TokeOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called TOKE.transfer in 158 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30184 only; owner() is 0x4dd38bbde0a5651bb0ffe5d468144d616b84b7b2.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30184 was read.
