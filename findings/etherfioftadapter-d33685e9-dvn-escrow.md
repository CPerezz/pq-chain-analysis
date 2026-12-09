---
id: etherfioftadapter-d33685e9-dvn-escrow
format: 2
title: 'wQQQx lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd33685e92f079e05f7e25a5f14e68e44ed53bbc5"
  name: "EtherFiOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd33685e92f079e05f7e25a5f14e68e44ed53bbc5#code
  proxy_of: "0x999c9338bd935c6372731cc63173021e8921e0f5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6d1e7e56f6e15ef22d19d5c073e18df50716e190"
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
  call: '0xd33685e92f079e05f7e25a5f14e68e44ed53bbc5'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xd33685e92f079e05f7e25a5f14e68e44ed53bbc5'
  fn: token()(address)
  is: '0x4c1ae29c159838fc1b224636e28e086eb69101f7'
  says: the adapter's token is wQQQx
  for:
  - what
  - evidence-1
- id: held
  call: '0x4c1ae29c159838fc1b224636e28e086eb69101f7'
  fn: balanceOf(address)(uint256)
  args: ['0xd33685e92f079e05f7e25a5f14e68e44ed53bbc5']
  is: 25612755000000000000
  says: the adapter holds 25.61 wQQQx
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xd33685e92f079e05f7e25a5f14e68e44ed53bbc5', 30111]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Optimism
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000d33685e92f079e05f7e25a5f14e68e44ed53bbc5000000000000000000000000000000000000000000000000000000000000759f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Optimism needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xd33685e92f079e05f7e25a5f14e68e44ed53bbc5']
  is: '0xa6cf33124cb342d1c604cac87986b965f428aac4'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm the adapter holds 25.61 wQQQx and the Optimism receive lib needs 3 DVNs. _credit transfers on lzReceive, the bridge is unpaused, and the delegate can reconfigure DVNs, so PQ-5 MEDIUM holds."
  claims: "30ef48c12e02f572b3b476cf6d7e674da90da0acb92ae25093ea47cf3c1e36ef"
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 25.61 wQQQx and releases them on a verified cross-chain transfer. Its Optimism pathway needs 3 required DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xd33685e92f079e05f7e25a5f14e68e44ed53bbc5#readContract) is an OFT adapter for wQQQx and holds 25.61 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from Optimism.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30111 (Optimism), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x06559ee3, 0x589dedbd, 0xa59ba433), 5 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xa6cf3312 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 242 bytes
- EIP-1967 beacon slot at block 26,588,000: beacon 0x1634d3372545c56de235ab5b430af28e287eced7, implementation() 0x999c9338bd935c6372731cc63173021e8921e0f5
- owner() of the beacon at block 26,588,000: 0x6d1e7e56f6e15ef22d19d5c073e18df50716e190
- Sourcify/Blockscout for 0xd33685e92f079e05f7e25a5f14e68e44ed53bbc5: verified, name BeaconProxy
- Sourcify/Blockscout for 0x999c9338bd935c6372731cc63173021e8921e0f5: verified, name EtherFiOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called wQQQx.transfer in 38 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30111 only; owner() is 0xa6cf33124cb342d1c604cac87986b965f428aac4.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
