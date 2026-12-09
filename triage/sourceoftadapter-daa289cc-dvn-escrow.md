---
id: sourceoftadapter-daa289cc-dvn-escrow
format: 2
title: 'USDC lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xdaa289cc487cf95ba99db62f791c7e2d2a4b868e"
  name: "SourceOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdaa289cc487cf95ba99db62f791c7e2d2a4b868e#code
  proxy_of: "0xbc9bdd439a71418c6a5d4f6c37bae75c8215ec03"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd3d5a5a823c8aa00ee5b86034521b1ba552b099d"
value:
  usd: 72070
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
  call: '0xdaa289cc487cf95ba99db62f791c7e2d2a4b868e'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xdaa289cc487cf95ba99db62f791c7e2d2a4b868e'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the adapter's token is USDC
  for:
  - what
  - evidence-1
- id: held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0xdaa289cc487cf95ba99db62f791c7e2d2a4b868e']
  is: 72079900219
  says: the adapter holds 72,080 USDC
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xdaa289cc487cf95ba99db62f791c7e2d2a4b868e', 30403]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30403
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000daa289cc487cf95ba99db62f791c7e2d2a4b868e00000000000000000000000000000000000000000000000000000000000076c3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003f965b507a3ab2dd945c1796c973b206af4e5fcb000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for endpoint 30403 needs 3 required DVNs plus 2 of 3 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xdaa289cc487cf95ba99db62f791c7e2d2a4b868e']
  is: '0xc85c827133913dda49f642ec9100f5b6b2cd2bb3'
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
- dvn-3f965b50-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 72,080 USDC and releases them on a verified cross-chain transfer. Its endpoint 30403 pathway needs 3 required DVNs plus 2 of 3 optional DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xdaa289cc487cf95ba99db62f791c7e2d2a4b868e#readContract) is an OFT adapter for USDC and holds 72,080 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs plus 2 of 3 optional DVNs for messages from endpoint 30403.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30403 (endpoint 30403), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x3f965b50, 0x589dedbd, 0xa4fe5a5b) and 2 of 3 optional DVNs (0x06559ee3, 0x38027580, 0xa59ba433), 15 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xc85c8271 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 1,528 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xbc9bdd439a71418c6a5d4f6c37bae75c8215ec03
- EIP-1967 admin slot at block 26,588,000: 0xd3d5a5a823c8aa00ee5b86034521b1ba552b099d
- Sourcify/Blockscout for 0xdaa289cc487cf95ba99db62f791c7e2d2a4b868e: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xbc9bdd439a71418c6a5d4f6c37bae75c8215ec03: verified, name SourceOFTAdapter
- value at block 26,588,000: 0.00 ETH + 1 priced token = $72,070
- Found from XATU traces: the endpoint called lzReceive on it, and it called USDC.transfer in 94 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30403 only; owner() is 0xc85c827133913dda49f642ec9100f5b6b2cd2bb3.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30403 was read.
