---
id: oftadapterupgradeable-4d7e09f7-dvn-escrow
format: 2
title: 'EUL lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x4d7e09f73843bd4735aaf7a74b6d877bac75a531"
  name: "OFTAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4d7e09f73843bd4735aaf7a74b6d877bac75a531#code
  proxy_of: "0x3bf1bd5db4457d22a85d45791b6291b98d0fc5b5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbb19d158f95df5d256ecd677e6fa0498cca01f4f"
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
  call: '0x4d7e09f73843bd4735aaf7a74b6d877bac75a531'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x4d7e09f73843bd4735aaf7a74b6d877bac75a531'
  fn: token()(address)
  is: '0xd9fcd98c322942075a5c3860693e9f4f03aae07b'
  says: the adapter's token is EUL
  for:
  - what
  - evidence-1
- id: held
  call: '0xd9fcd98c322942075a5c3860693e9f4f03aae07b'
  fn: balanceOf(address)(uint256)
  args: ['0x4d7e09f73843bd4735aaf7a74b6d877bac75a531']
  is: 435899332450000000000000
  says: the adapter holds 435,899 EUL
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x4d7e09f73843bd4735aaf7a74b6d877bac75a531', 30320]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Unichain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000004d7e09f73843bd4735aaf7a74b6d877bac75a5310000000000000000000000000000000000000000000000000000000000007670'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Unichain needs 4 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x4d7e09f73843bd4735aaf7a74b6d877bac75a531']
  is: '0xcad001c30e96765ac90307669d578219d4fb1dce'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a1f881, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The adapter holds 435,899 EUL and releases it in _credit via the endpoint's lzReceive. Library 0xc02ab410 requires 4 DVNs for eid 30320. The delegate can reset them, so PQ-5 fits."
  claims: "efe6f56d25c981960d7214b3475f203cba065ee6509163a43307441cc83a7389"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 435,899 EUL and releases them on a verified cross-chain transfer. Its Unichain pathway needs 4 required DVNs; 4 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x4d7e09f73843bd4735aaf7a74b6d877bac75a531#readContract) is an OFT adapter for EUL and holds 435,899 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 4 required DVNs for messages from Unichain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30320 (Unichain), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 4 DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433), 20 confirmations. 4 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xcad001c3 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 1,512 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x3bf1bd5db4457d22a85d45791b6291b98d0fc5b5
- EIP-1967 admin slot at block 26,588,000: 0xbb19d158f95df5d256ecd677e6fa0498cca01f4f
- Sourcify/Blockscout for 0x4d7e09f73843bd4735aaf7a74b6d877bac75a531: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x3bf1bd5db4457d22a85d45791b6291b98d0fc5b5: verified, name OFTAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called EUL.transfer in 47 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30320 only; owner() is 0xcad001c30e96765ac90307669d578219d4fb1dce.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
