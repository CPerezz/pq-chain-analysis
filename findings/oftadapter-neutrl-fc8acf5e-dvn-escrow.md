---
id: oftadapter-neutrl-fc8acf5e-dvn-escrow
format: 2
title: 'VUSD lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xfc8acf5ef1e8839ec94151740cfed95d7e579afb"
  name: "OFTAdapter_Neutrl"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfc8acf5ef1e8839ec94151740cfed95d7e579afb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6649ddb5c7e52348b73c8bbdd2a1cba630b7aaea"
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
  call: '0xfc8acf5ef1e8839ec94151740cfed95d7e579afb'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xfc8acf5ef1e8839ec94151740cfed95d7e579afb'
  fn: token()(address)
  is: '0xca83dde9c22254f58e771be5e157773212acbac3'
  says: the adapter's token is VUSD
  for:
  - what
  - evidence-1
- id: held
  call: '0xca83dde9c22254f58e771be5e157773212acbac3'
  fn: balanceOf(address)(uint256)
  args: ['0xfc8acf5ef1e8839ec94151740cfed95d7e579afb']
  is: 30388002026000000000000
  says: the adapter holds 30,388 VUSD
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xfc8acf5ef1e8839ec94151740cfed95d7e579afb', 30329]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30329
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000fc8acf5ef1e8839ec94151740cfed95d7e579afb0000000000000000000000000000000000000000000000000000000000007679'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for endpoint 30329 needs 1 required DVN plus 2 of 3 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xfc8acf5ef1e8839ec94151740cfed95d7e579afb']
  is: '0x6649ddb5c7e52348b73c8bbdd2a1cba630b7aaea'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm the adapter holds 30,388 VUSD and releases it via _credit; eid 30329 uses a non-default library needing 1 required DVN and 2 of 3 optional; the delegate can reconfigure."
  claims: "ce10acf8b68a0784add7f6722ede7e52bae080b0a0dc5ae544afb2a508f11e3b"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-38027580-dvn-ecdsa-signers
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 30,388 VUSD and releases them on a verified cross-chain transfer. Its endpoint 30329 pathway needs 1 required DVN plus 2 of 3 optional DVNs; 1 of the required ones checks ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xfc8acf5ef1e8839ec94151740cfed95d7e579afb#readContract) is an OFT adapter for VUSD and holds 30,388 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 1 required DVN plus 2 of 3 optional DVNs for messages from endpoint 30329.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30329 (endpoint 30329), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 1 DVNs (0x589dedbd) and 2 of 3 optional DVNs (0x38027580, 0xa4fe5a5b, 0xa59ba433), 15 confirmations. 1 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x6649ddb5 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 18,008 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x6649ddb5c7e52348b73c8bbdd2a1cba630b7aaea
- Sourcify/Blockscout for 0xfc8acf5ef1e8839ec94151740cfed95d7e579afb: verified, name OFTAdapter_Neutrl
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called VUSD.transfer in 33 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30329 only; owner() is 0x6649ddb5c7e52348b73c8bbdd2a1cba630b7aaea.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
