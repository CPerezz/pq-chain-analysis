---
id: l1cmethadapter-4afa9620-dvn-escrow
format: 2
title: 'cmETH lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x4afa9620d0b79137383a7a9ab3477837d475e948"
  name: "L1cmETHAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4afa9620d0b79137383a7a9ab3477837d475e948#code
  proxy_of: "0xae96df024b9cb69a39a219d7176df6e7e39fac44"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc26016f1166be7b6c5611aab104122e0f6c2ace2"
value:
  usd:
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
  call: '0x4afa9620d0b79137383a7a9ab3477837d475e948'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x4afa9620d0b79137383a7a9ab3477837d475e948'
  fn: token()(address)
  is: '0xe6829d9a7ee3040e1276fa75293bde931859e8fa'
  says: the adapter's token is cmETH
  for:
  - what
  - evidence-1
- id: held
  call: '0xe6829d9a7ee3040e1276fa75293bde931859e8fa'
  fn: balanceOf(address)(uint256)
  args: ['0x4afa9620d0b79137383a7a9ab3477837d475e948']
  is: 1372114996000000000000
  says: the adapter holds 1,372 cmETH
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x4afa9620d0b79137383a7a9ab3477837d475e948', 30181]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Mantle
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000004afa9620d0b79137383a7a9ab3477837d475e94800000000000000000000000000000000000000000000000000000000000075e5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000554833698ae0fb22ecc90b01222903fd62ca4b47000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Mantle needs 2 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x4afa9620d0b79137383a7a9ab3477837d475e948']
  is: '0x849738999ba1f3d995d28bdb35efa2e47b4c8203'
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
  note: "tools/verify_card.py, another model, from --prepare: _credit (OFTAdapterUpgradeable.sol:126) transfers escrowed cmETH from lzReceive; the dvns read shows 2 required DVNs for Mantle and no other release path; the delegate can swap DVNs."
  claims: "8f8db584696cea0d8d15c6376865660fe07c6c6de240234a53c2caa47437319e"
related:
- dvn-55483369-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

This LayerZero adapter holds 1,372 cmETH and releases them on a verified cross-chain transfer. Its Mantle pathway needs 2 required DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x4afa9620d0b79137383a7a9ab3477837d475e948#readContract) is an OFT adapter for cmETH and holds 1,372 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from Mantle.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30181 (Mantle), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x55483369, 0x589dedbd), 300 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x84973899 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,137 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xae96df024b9cb69a39a219d7176df6e7e39fac44
- EIP-1967 admin slot at block 26,588,000: 0xc26016f1166be7b6c5611aab104122e0f6c2ace2
- Sourcify/Blockscout for 0x4afa9620d0b79137383a7a9ab3477837d475e948: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xae96df024b9cb69a39a219d7176df6e7e39fac44: verified, name L1cmETHAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $1
- Found from XATU traces: the endpoint called lzReceive on it, and it called cmETH.transfer in 64 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30181 only; owner() is 0x849738999ba1f3d995d28bdb35efa2e47b4c8203.
- value.usd counts only the lockbox token, cmETH, which has no on-chain price, so it is not established; the $1 the scaffold read is other tokens sent to the address, which the adapter does not release.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
