---
id: theoriqoftadapter-0c8e5131-dvn-escrow
format: 2
title: 'THQ lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0c8e51314cf88b246cbb6a294ebd0ccf54bd3bb5"
  name: "TheoriqOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0c8e51314cf88b246cbb6a294ebd0ccf54bd3bb5#code
  proxy_of: "0xdb7e9dbab88862e1b4ead4237e3ae85227aa4ae7"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbab46532c610b8d793943da7f05ff03799e2c535"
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
  call: '0x0c8e51314cf88b246cbb6a294ebd0ccf54bd3bb5'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x0c8e51314cf88b246cbb6a294ebd0ccf54bd3bb5'
  fn: token()(address)
  is: '0xaffbe9a60f1f45e057fd9b6dc70004bb0ccc8b99'
  says: the adapter's token is THQ
  for:
  - what
  - evidence-1
- id: held
  call: '0xaffbe9a60f1f45e057fd9b6dc70004bb0ccc8b99'
  fn: balanceOf(address)(uint256)
  args: ['0x0c8e51314cf88b246cbb6a294ebd0ccf54bd3bb5']
  is: 46730123124025000000000000
  says: the adapter holds 46,730,123 THQ
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x0c8e51314cf88b246cbb6a294ebd0ccf54bd3bb5', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000000c8e51314cf88b246cbb6a294ebd0ccf54bd3bb500000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Base needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x0c8e51314cf88b246cbb6a294ebd0ccf54bd3bb5']
  is: '0x2f7f4c21d158b76acf5358857d58991ec625b219'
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
- dvn-58249a2e-dvn-ecdsa-signers
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 46,730,123 THQ and releases them on a verified cross-chain transfer. Its Base pathway needs 3 required DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x0c8e51314cf88b246cbb6a294ebd0ccf54bd3bb5#readContract) is an OFT adapter for THQ and holds 46,730,123 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30184 (Base), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x373a6e5c, 0x58249a2e, 0xa4fe5a5b), 10 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x2f7f4c21 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,304 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xdb7e9dbab88862e1b4ead4237e3ae85227aa4ae7
- EIP-1967 admin slot at block 26,588,000: 0xbab46532c610b8d793943da7f05ff03799e2c535
- Sourcify/Blockscout for 0x0c8e51314cf88b246cbb6a294ebd0ccf54bd3bb5: verified, name OptimizedTransparentUpgradeableProxy
- Sourcify/Blockscout for 0xdb7e9dbab88862e1b4ead4237e3ae85227aa4ae7: verified, name TheoriqOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called THQ.transfer in 72 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30184 only; owner() is 0x2f7f4c21d158b76acf5358857d58991ec625b219.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30184 was read.
