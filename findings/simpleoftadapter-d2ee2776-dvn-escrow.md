---
id: simpleoftadapter-d2ee2776-dvn-escrow
format: 2
title: 'USR lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd2ee2776f34ef4e7325745b06e6d464b08d4be0e"
  name: "SimpleOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd2ee2776f34ef4e7325745b06e6d464b08d4be0e#code
  proxy_of: "0xc4543073bfaba77781b46dfb4d43b5ae4e30eb28"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9c6a647c5b0172bb639c9a96ed3d354e710b1b6a"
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
  call: '0xd2ee2776f34ef4e7325745b06e6d464b08d4be0e'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xd2ee2776f34ef4e7325745b06e6d464b08d4be0e'
  fn: token()(address)
  is: '0x66a1e37c9b0eaddca17d3662d6c05f4decf3e110'
  says: the adapter's token is USR
  for:
  - what
  - evidence-1
- id: held
  call: '0x66a1e37c9b0eaddca17d3662d6c05f4decf3e110'
  fn: balanceOf(address)(uint256)
  args: ['0xd2ee2776f34ef4e7325745b06e6d464b08d4be0e']
  is: 2007637591585000000000000
  says: the adapter holds 2,007,638 USR
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xd2ee2776f34ef4e7325745b06e6d464b08d4be0e', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000d2ee2776f34ef4e7325745b06e6d464b08d4be0e00000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for Base needs 0 required DVNs plus 2 of 3 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xd2ee2776f34ef4e7325745b06e6d464b08d4be0e']
  is: '0xd6889f307be1b83bb355d5da7d4478fb0d2af547'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm USR OFT adapter holding 2.0M USR (_credit does safeTransfer), Base receive config 0 required plus 2 of 3 optional ECDSA DVNs, and a delegate who can change it; PQ-5 fits."
  claims: "b4ba28d84e962d4b21440573d28b0131d3fd160e1ee829c8f57ed638a8838af7"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 2,007,638 USR and releases them on a verified cross-chain transfer. Its Base pathway needs 0 required DVNs plus 2 of 3 optional DVNs; all 3 optional DVNs check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xd2ee2776f34ef4e7325745b06e6d464b08d4be0e#readContract) is an OFT adapter for USR and holds 2,007,638 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 0 required DVNs plus 2 of 3 optional DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30184 (Base), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires no DVNs and 2 of 3 optional DVNs (0x38027580, 0x589dedbd, 0xa59ba433), 15 confirmations. All 3 optional DVNs have cards showing ECDSA signer quorums; forging enough signer keys of 2 of them verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xd6889f30 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 1,159 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xc4543073bfaba77781b46dfb4d43b5ae4e30eb28
- EIP-1967 admin slot at block 26,588,000: 0x9c6a647c5b0172bb639c9a96ed3d354e710b1b6a
- Sourcify/Blockscout for 0xd2ee2776f34ef4e7325745b06e6d464b08d4be0e: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xc4543073bfaba77781b46dfb4d43b5ae4e30eb28: verified, name SimpleOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called USR.transfer in 35 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30184 only; owner() is 0xd6889f307be1b83bb355d5da7d4478fb0d2af547.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes; no DVN is required, and all three optional DVNs have a confirmed ECDSA-quorum card, matched by contract address, so the threshold of 2 is met. The first model reading rejected this card as unproven because its sentence said that 0 DVNs check ECDSA keys and nowhere that the optional ones do. Corrected the 'what' sentence and the Mechanism, which counted only required DVNs (none here); read again. Other pathways are outside this claim, so the question is closed.
