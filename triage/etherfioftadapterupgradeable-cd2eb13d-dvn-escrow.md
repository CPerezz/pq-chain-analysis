---
id: etherfioftadapterupgradeable-cd2eb13d-dvn-escrow
format: 2
title: 'weETH lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xcd2eb13d6831d4602d80e5db9230a57596cdca63"
  name: "EtherfiOFTAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcd2eb13d6831d4602d80e5db9230a57596cdca63#code
  proxy_of: "0xa82cc578927058af14fd84d96a817dc85ac4f946"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa9e9bbf04f95688d7fd82036f83544630e463cac"
value:
  usd: 359697700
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
  call: '0xcd2eb13d6831d4602d80e5db9230a57596cdca63'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xcd2eb13d6831d4602d80e5db9230a57596cdca63'
  fn: token()(address)
  is: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  says: the adapter's token is weETH
  for:
  - what
  - evidence-1
- id: held
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args: ['0xcd2eb13d6831d4602d80e5db9230a57596cdca63']
  is: 226072584602648896598517
  says: the adapter holds 226,073 weETH
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xcd2eb13d6831d4602d80e5db9230a57596cdca63', 30111]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Optimism
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000cd2eb13d6831d4602d80e5db9230a57596cdca63000000000000000000000000000000000000000000000000000000000000759f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002d00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Optimism requires 4 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xcd2eb13d6831d4602d80e5db9230a57596cdca63']
  is: '0xcd425f44758a08baab3c4908f3e3de5776e45d7a'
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
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 226,073 weETH on Ethereum and releases them when a transfer from another chain is verified. Its Optimism pathway requires 4 DVNs; 4 of them check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xcd2eb13d6831d4602d80e5db9230a57596cdca63#readContract) is an OFT adapter for weETH and holds 226,073 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 4 DVNs for messages from Optimism.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30111 (Optimism), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 4 DVNs (0x06559ee3, 0x38027580, 0x589dedbd, 0xa59ba433), 0 optional, 45 confirmations. 4 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xcd425f44 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 1,129 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xa82cc578927058af14fd84d96a817dc85ac4f946
- EIP-1967 admin slot at block 26,588,000: 0xa9e9bbf04f95688d7fd82036f83544630e463cac
- Sourcify/Blockscout for 0xcd2eb13d6831d4602d80e5db9230a57596cdca63: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xa82cc578927058af14fd84d96a817dc85ac4f946: verified, name EtherfiOFTAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 2 priced tokens = $359,697,700
- Found from XATU traces: the endpoint called lzReceive on it, and it called weETH.transfer in 1150 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30111 only; owner() is 0xcd425f44758a08baab3c4908f3e3de5776e45d7a.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30111 was read.
