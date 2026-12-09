---
id: nodeoftadapter-a516f018-dvn-escrow
format: 2
title: 'NODE lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xa516f018d5ac6d086a04bbb1a8ecb00eb61a970a"
  name: "NodeOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa516f018d5ac6d086a04bbb1a8ecb00eb61a970a#code
  proxy_of: "0x3a36a91a660c3de86fde482dc78629609b6f2056"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa5511013ec470292a8035b7ab25baa6f7a64a122"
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
  call: '0xa516f018d5ac6d086a04bbb1a8ecb00eb61a970a'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xa516f018d5ac6d086a04bbb1a8ecb00eb61a970a'
  fn: token()(address)
  is: '0x2f714d7b9a035d4ce24af8d9b6091c07e37f43fb'
  says: the adapter's token is NODE
  for:
  - what
  - evidence-1
- id: held
  call: '0x2f714d7b9a035d4ce24af8d9b6091c07e37f43fb'
  fn: balanceOf(address)(uint256)
  args: ['0xa516f018d5ac6d086a04bbb1a8ecb00eb61a970a']
  is: 176896856162784000000000000
  says: the adapter holds 176,896,856 NODE
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xa516f018d5ac6d086a04bbb1a8ecb00eb61a970a', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000a516f018d5ac6d086a04bbb1a8ecb00eb61a970a0000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for BNB Chain needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xa516f018d5ac6d086a04bbb1a8ecb00eb61a970a']
  is: '0xd049b83f55f1091e294c9da362025a7913b3f854'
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
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 176,896,856 NODE and releases them on a verified cross-chain transfer. Its BNB Chain pathway needs 3 required DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xa516f018d5ac6d086a04bbb1a8ecb00eb61a970a#readContract) is an OFT adapter for NODE and holds 176,896,856 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30102 (BNB Chain), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x06559ee3, 0x373a6e5c, 0xa4fe5a5b), 20 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xd049b83f can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x3a36a91a660c3de86fde482dc78629609b6f2056
- EIP-1967 admin slot at block 26,588,000: 0xa5511013ec470292a8035b7ab25baa6f7a64a122
- Sourcify/Blockscout for 0xa516f018d5ac6d086a04bbb1a8ecb00eb61a970a: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x3a36a91a660c3de86fde482dc78629609b6f2056: verified, name NodeOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called NODE.transfer in 114 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30102 only; owner() is 0xd049b83f55f1091e294c9da362025a7913b3f854.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30102 was read.
