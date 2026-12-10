---
id: myoftadapter-801642b6-dvn-escrow
format: 2
title: 'Unwired PEAS adapter would trust forgeable DVN signatures if rewired'
status: confirmed
severity: LOW
justification: 'No peer is set, so nothing can be released today; its owner Safe can set one, and forged DVN keys would then release it.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x801642b6efb861fe624dad704b7a747779d9b433"
  name: "MyOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x801642b6efb861fe624dad704b7a747779d9b433#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc64bc02594ba7f777f26b7a1eec6e6dc4a56362b"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Set no peer on this adapter until its receive config uses DVNs that verify post-quantum signatures, or leave it unwired.'
evidence_level: onchain
checks:
- id: adapter
  call: '0x801642b6efb861fe624dad704b7a747779d9b433'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x801642b6efb861fe624dad704b7a747779d9b433'
  fn: token()(address)
  is: '0x02f92800f57bcd74066f5709f1daa1a4302df875'
  says: the adapter's token is PEAS
  for:
  - what
  - evidence-1
- id: held
  call: '0x02f92800f57bcd74066f5709f1daa1a4302df875'
  fn: balanceOf(address)(uint256)
  args: ['0x801642b6efb861fe624dad704b7a747779d9b433']
  is: 4096000000000000
  says: the adapter holds 0.004 PEAS
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x801642b6efb861fe624dad704b7a747779d9b433', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-3
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000801642b6efb861fe624dad704b7a747779d9b43300000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Base needs 4 required DVNs
  for:
  - what
  - evidence-3
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x801642b6efb861fe624dad704b7a747779d9b433']
  is: '0xc64bc02594ba7f777f26b7a1eec6e6dc4a56362b'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- id: peer-30102
  call: '0x801642b6efb861fe624dad704b7a747779d9b433'
  fn: peers(uint32)(bytes32)
  args: [30102]
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the adapter has no peer for endpoint id 30102
  for:
  - what
  - evidence-2
  - notes
- id: peer-30110
  call: '0x801642b6efb861fe624dad704b7a747779d9b433'
  fn: peers(uint32)(bytes32)
  args: [30110]
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the adapter has no peer for endpoint id 30110
  for:
  - what
  - evidence-2
  - notes
- id: peer-30184
  call: '0x801642b6efb861fe624dad704b7a747779d9b433'
  fn: peers(uint32)(bytes32)
  args: [30184]
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the adapter has no peer for endpoint id 30184 (Base, the route its receive config below is read for)
  for:
  - what
  - evidence-2
  - justification
- id: peer-30260
  call: '0x801642b6efb861fe624dad704b7a747779d9b433'
  fn: peers(uint32)(bytes32)
  args: [30260]
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the adapter has no peer for endpoint id 30260
  for:
  - what
  - evidence-2
  - notes
- id: peer-30332
  call: '0x801642b6efb861fe624dad704b7a747779d9b433'
  fn: peers(uint32)(bytes32)
  args: [30332]
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the adapter has no peer for endpoint id 30332
  for:
  - what
  - evidence-2
  - notes
- id: peer-30362
  call: '0x801642b6efb861fe624dad704b7a747779d9b433'
  fn: peers(uint32)(bytes32)
  args: [30362]
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the adapter has no peer for endpoint id 30362
  for:
  - what
  - evidence-2
  - notes
- id: peers-zeroed
  logs: '0x801642b6efb861fe624dad704b7a747779d9b433'
  topic: '0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b'
  from: 26446934
  to: 26446934
  count: 6
  says: the owner set 6 peers in block 26,446,934, every one to zero (the peers() reads show none is set)
  for:
  - what
  - evidence-2
  - notes
- id: zeroing-tx
  tx: '0xef4a47ed98ea8fc7182955ffc378c937f683fbf5ed29092a4c40063c691f5f89'
  to: '0xc64bc02594ba7f777f26b7a1eec6e6dc4a56362b'
  ok: true
  says: the transaction that zeroed the peers went to the owner Safe and succeeded
  for:
  - evidence-2
  - notes
- id: owner
  call: '0x801642b6efb861fe624dad704b7a747779d9b433'
  fn: owner()(address)
  is: '0xc64bc02594ba7f777f26b7a1eec6e6dc4a56362b'
  says: the adapter's owner, the only address that can set a peer
  for:
  - action
  - justification
  - notes
- id: owner-safe
  call: '0xc64bc02594ba7f777f26b7a1eec6e6dc4a56362b'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures
  for:
  - what
  - evidence-2
  - notes
- id: set-peer
  source: '0x801642b6efb861fe624dad704b7a747779d9b433'
  file: OAppCore.sol
  line: 43
  has: function setPeer(uint32 _eid, bytes32 _peer) public virtual onlyOwner {
  says: setPeer, the only way to set a peer, is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-peer
  source: '0x801642b6efb861fe624dad704b7a747779d9b433'
  file: OAppCore.sol
  line: 56
  has: if (peer == bytes32(0)) revert NoPeer(_eid);
  says: a message from an endpoint with no peer reverts
  for:
  - evidence-2
  - what
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a1f881, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All six peers read zero at the block, setPeer is onlyOwner (OAppCore:43), lzReceive reverts NoPeer (:56), 4 ECDSA DVNs are configured for Base; a dormant PQ-5 LOW finding."
  claims: "35c2caa0341789584616af1e3033d8bd41bc5ec62b39d514d9989b7f6a86299b"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter once released PEAS on transfers from six pathways. Its owner Safe set all six peers to zero in one transaction, so it refuses every message; it holds 0.004 PEAS. If a peer is set again, its Base route needs 4 DVNs that check ECDSA keys, which a quantum computer could forge.

## Evidence

- The [adapter](https://etherscan.io/address/0x801642b6efb861fe624dad704b7a747779d9b433#readContract) is an OFT adapter for PEAS and holds 0.004 of it.
- Its owner, a Safe that needs 3 signatures, [set six peers to zero in one transaction](https://etherscan.io/tx/0xef4a47ed98ea8fc7182955ffc378c937f683fbf5ed29092a4c40063c691f5f89); with no peer, [lzReceive reverts](https://etherscan.io/address/0x801642b6efb861fe624dad704b7a747779d9b433#code), and only the owner can set one.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 4 required DVNs for messages from Base: the config that applies once a peer is set again.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet (OFTAdapter._credit). lzReceive reverts NoPeer when the peer of the source endpoint id is zero (OAppCore._getPeerOrRevert, line 56), and setPeer is onlyOwner (OAppCore line 43). The adapter used six pathways (eids 30102, 30110, 30184, 30260, 30332, 30362, from its OFTSent and OFTReceived events: 5,246 sends and 5,261 receipts, the last in block 26,446,822); its owner Safe, which became owner in block 26,443,333, set all six peers to zero in one transaction in block 26,446,934. If a peer were set again, the library 0xc02ab410 (default: false) would require 4 DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433), 10 confirmations; each has a card showing an ECDSA signer quorum, so forging enough keys of each would verify a packet that transfers the escrow out. The Safe is also the endpoint delegate, so it can switch the DVNs first: the fix is a setting.

### Checks

- No pathway is live: peers(eid) is zero at the block for each of the six endpoint ids the adapter used (a check each), so lzReceive reverts NoPeer for every message it has ever received.
- Rating, by AGENTS.md: nothing can be taken through the check today, and one known operator (a team multisig) changes a setting to reopen it: LOW. A path nothing can reopen would be closed for good; this one can be reopened by setPeer, so the card keeps its finding and says it is dormant (patterns.md, "Choosing between patterns"; the retired Hyperlane ISM card is the same shape).
- The owner Safe is live: it executed the transaction that zeroed the peers (the transaction goes to the Safe and ends in ExecutionSuccess), 23 minutes after the adapter's last transfer.
- Ruled out: a second exit for the escrow. The only function that transfers the token out is OFTAdapter._credit, reached through lzReceive; no owner function moves tokens.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-10: read by CPerezz:01a1f881 (#664) as a dormant notice: every peer is zero at the block, so LOW, not MEDIUM; wording corrected (the sentence counted the DVNs of a route that is not live); the open question on other pathways is answered: none is live (peers(eid) was also read for every endpoint id from 30,000 to 30,699 at the block, one call at a time: none is set).
