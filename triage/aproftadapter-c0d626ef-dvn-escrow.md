---
id: aproftadapter-c0d626ef-dvn-escrow
format: 2
title: 'APR lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xc0d626efba75d74d6c50e3b1dadbb41d32169748"
  name: "AprOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc0d626efba75d74d6c50e3b1dadbb41d32169748#code
  proxy_of: "0xd6fa34478776d3e1391ed5f224b888bab550b8a3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8efd6a47683d54ae639aa69a7fb5b471c504cb48"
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
  call: '0xc0d626efba75d74d6c50e3b1dadbb41d32169748'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xc0d626efba75d74d6c50e3b1dadbb41d32169748'
  fn: token()(address)
  is: '0x5a9610919f5e81183823a2be4bd1beb2b4da2a20'
  says: the adapter's token is APR
  for:
  - what
  - evidence-1
- id: held
  call: '0x5a9610919f5e81183823a2be4bd1beb2b4da2a20'
  fn: balanceOf(address)(uint256)
  args: ['0xc0d626efba75d74d6c50e3b1dadbb41d32169748']
  is: 434890417232796000000000000
  says: the adapter holds 434,890,417 APR
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xc0d626efba75d74d6c50e3b1dadbb41d32169748', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000c0d626efba75d74d6c50e3b1dadbb41d321697480000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for BNB Chain requires 3 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xc0d626efba75d74d6c50e3b1dadbb41d32169748']
  is: '0x1869bfd77d61d5025471b095221e97388f6bb849'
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
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 434,890,417 APR on Ethereum and releases them when a transfer from another chain is verified. Its BNB Chain pathway requires 3 DVNs; 3 of them check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xc0d626efba75d74d6c50e3b1dadbb41d32169748#readContract) is an OFT adapter for APR and holds 434,890,417 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 3 DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30102 (BNB Chain), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x373a6e5c, 0x38027580, 0xa4fe5a5b), 0 optional, 20 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x1869bfd7 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xd6fa34478776d3e1391ed5f224b888bab550b8a3
- EIP-1967 admin slot at block 26,588,000: 0x8efd6a47683d54ae639aa69a7fb5b471c504cb48
- Sourcify/Blockscout for 0xc0d626efba75d74d6c50e3b1dadbb41d32169748: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xd6fa34478776d3e1391ed5f224b888bab550b8a3: verified, name AprOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called APR.transfer in 854 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30102 only; owner() is 0x1869bfd77d61d5025471b095221e97388f6bb849.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30102 was read.
