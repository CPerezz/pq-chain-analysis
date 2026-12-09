---
id: contract-3cf10056-dvn-escrow
format: 2
title: 'srUSDat lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x3cf10056e15efd72bb175aa95264bae029f731ba"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3cf10056e15efd72bb175aa95264bae029f731ba#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb2a3cf69c97afd4de7882e5fee120e4efc77b706"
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
  call: '0x3cf10056e15efd72bb175aa95264bae029f731ba'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x3cf10056e15efd72bb175aa95264bae029f731ba'
  fn: token()(address)
  is: '0xfaa9a0e1db9e22ae3a20b2b58a68dc24d053d066'
  says: the adapter's token is srUSDat
  for:
  - what
  - evidence-1
- id: held
  call: '0xfaa9a0e1db9e22ae3a20b2b58a68dc24d053d066'
  fn: balanceOf(address)(uint256)
  args: ['0x3cf10056e15efd72bb175aa95264bae029f731ba']
  is: 402174398140000000000000
  says: the adapter holds 402,174 srUSDat
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x3cf10056e15efd72bb175aa95264bae029f731ba', 30390]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30390
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000003cf10056e15efd72bb175aa95264bae029f731ba00000000000000000000000000000000000000000000000000000000000076b6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for endpoint 30390 needs 4 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x3cf10056e15efd72bb175aa95264bae029f731ba']
  is: '0x99394602661317e9806745477b7da94bdb4f6099'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm an OFT adapter holding 402,174 srUSDat, receive library 0xc02ab410 requiring 4 DVNs for eid 30390, and a delegate that can reset them; this is PQ-5, and no other card or release path exists."
  claims: "cc4c0f822ee33ab52d04cf17df559c58716b6bac30b8dec79ddc4bb5b9b974f1"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 402,174 srUSDat and releases them on a verified cross-chain transfer. Its endpoint 30390 pathway needs 4 required DVNs; 4 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x3cf10056e15efd72bb175aa95264bae029f731ba#readContract) is an OFT adapter for srUSDat and holds 402,174 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 4 required DVNs for messages from endpoint 30390.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30390 (endpoint 30390), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 4 DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433), 15 confirmations. 4 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x99394602 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 12,986 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xb2a3cf69c97afd4de7882e5fee120e4efc77b706
- Sourcify/Blockscout for 0x3cf10056e15efd72bb175aa95264bae029f731ba: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called srUSDat.transfer in 63 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30390 only; owner() is 0xb2a3cf69c97afd4de7882e5fee120e4efc77b706.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
