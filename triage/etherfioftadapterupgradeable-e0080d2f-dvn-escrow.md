---
id: etherfioftadapterupgradeable-e0080d2f-dvn-escrow
format: 2
title: 'ETHFI lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xe0080d2f853ecddbd81a643dc10da075df26fd3f"
  name: "EtherfiOFTAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe0080d2f853ecddbd81a643dc10da075df26fd3f#code
  proxy_of: "0xcc2b11a4ff737f4a23f55d49eca7d9b03e502b9d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2aca71020de61bb532008049e1bd41e451ae8adc"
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
  call: '0xe0080d2f853ecddbd81a643dc10da075df26fd3f'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xe0080d2f853ecddbd81a643dc10da075df26fd3f'
  fn: token()(address)
  is: '0xfe0c30065b384f05761f15d0cc899d4f9f9cc0eb'
  says: the adapter's token is ETHFI
  for:
  - what
  - evidence-1
- id: held
  call: '0xfe0c30065b384f05761f15d0cc899d4f9f9cc0eb'
  fn: balanceOf(address)(uint256)
  args: ['0xe0080d2f853ecddbd81a643dc10da075df26fd3f']
  is: 38241628214418050000000000
  says: the adapter holds 38,241,628 ETHFI
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xe0080d2f853ecddbd81a643dc10da075df26fd3f', 30111]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Optimism
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000e0080d2f853ecddbd81a643dc10da075df26fd3f000000000000000000000000000000000000000000000000000000000000759f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002d00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Optimism requires 4 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xe0080d2f853ecddbd81a643dc10da075df26fd3f']
  is: '0x2aca71020de61bb532008049e1bd41e451ae8adc'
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

This LayerZero adapter holds 38,241,628 ETHFI on Ethereum and releases them when a transfer from another chain is verified. Its Optimism pathway requires 4 DVNs; 4 of them check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xe0080d2f853ecddbd81a643dc10da075df26fd3f#readContract) is an OFT adapter for ETHFI and holds 38,241,628 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 4 DVNs for messages from Optimism.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30111 (Optimism), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 4 DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433), 0 optional, 45 confirmations. 4 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x2aca7102 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 170 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xcc2b11a4ff737f4a23f55d49eca7d9b03e502b9d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: 0x2aca71020de61bb532008049e1bd41e451ae8adc
- Sourcify/Blockscout for 0xe0080d2f853ecddbd81a643dc10da075df26fd3f: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xcc2b11a4ff737f4a23f55d49eca7d9b03e502b9d: verified, name EtherfiOFTAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called ETHFI.transfer in 4080 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30111 only; owner() is 0x2aca71020de61bb532008049e1bd41e451ae8adc.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30111 was read.
