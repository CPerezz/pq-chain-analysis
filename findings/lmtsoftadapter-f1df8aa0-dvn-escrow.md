---
id: lmtsoftadapter-f1df8aa0-dvn-escrow
format: 2
title: 'TRIA lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf1df8aa0b7955b23b10d80193a412ac5650d4791"
  name: "LMTSOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf1df8aa0b7955b23b10d80193a412ac5650d4791#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8fdb5a7dff1dec06a2efd5778a237b80715515a7"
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
  call: '0xf1df8aa0b7955b23b10d80193a412ac5650d4791'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xf1df8aa0b7955b23b10d80193a412ac5650d4791'
  fn: token()(address)
  is: '0x228bec415ade4b61d7caf0adf8c91eac587ba369'
  says: the adapter's token is TRIA
  for:
  - what
  - evidence-1
- id: held
  call: '0x228bec415ade4b61d7caf0adf8c91eac587ba369'
  fn: balanceOf(address)(uint256)
  args: ['0xf1df8aa0b7955b23b10d80193a412ac5650d4791']
  is: 845522640129812000000000000
  says: the adapter holds 845,522,640 TRIA
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xf1df8aa0b7955b23b10d80193a412ac5650d4791', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000f1df8aa0b7955b23b10d80193a412ac5650d47910000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for BNB Chain needs 2 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xf1df8aa0b7955b23b10d80193a412ac5650d4791']
  is: '0x8fdb5a7dff1dec06a2efd5778a237b80715515a7'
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
  note: "tools/verify_card.py, another model, from --prepare: OFTAdapter._credit safeTransfers the escrow on lzReceive; the node shows the BNB receive library needs 2 required DVNs (ECDSA quorums), and the delegate can change that config."
  claims: "2605c710207fa4de8a5bb96fa60fea790136cea542bd611145f0bbd47b2945be"
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

This LayerZero adapter holds 845,522,640 TRIA and releases them on a verified cross-chain transfer. Its BNB Chain pathway needs 2 required DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xf1df8aa0b7955b23b10d80193a412ac5650d4791#readContract) is an OFT adapter for TRIA and holds 845,522,640 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30102 (BNB Chain), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x06559ee3, 0x589dedbd), 16 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x8fdb5a7d can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,094 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x8fdb5a7dff1dec06a2efd5778a237b80715515a7
- Sourcify/Blockscout for 0xf1df8aa0b7955b23b10d80193a412ac5650d4791: verified, name LMTSOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called TRIA.transfer in 23 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30102 only; owner() is 0x8fdb5a7dff1dec06a2efd5778a237b80715515a7.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
