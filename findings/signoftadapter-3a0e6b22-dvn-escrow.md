---
id: signoftadapter-3a0e6b22-dvn-escrow
format: 2
title: 'SIGN lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x3a0e6b220897d3bf7e015c1973510e0f4bb576a9"
  name: "SignOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3a0e6b220897d3bf7e015c1973510e0f4bb576a9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x458741f3ce7a131d6d84c1df9d05450b2239ea7a"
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
  call: '0x3a0e6b220897d3bf7e015c1973510e0f4bb576a9'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x3a0e6b220897d3bf7e015c1973510e0f4bb576a9'
  fn: token()(address)
  is: '0x868fced65edbf0056c4163515dd840e9f287a4c3'
  says: the adapter's token is SIGN
  for:
  - what
  - evidence-1
- id: held
  call: '0x868fced65edbf0056c4163515dd840e9f287a4c3'
  fn: balanceOf(address)(uint256)
  args: ['0x3a0e6b220897d3bf7e015c1973510e0f4bb576a9']
  is: 1793736682177288000000000000
  says: the adapter holds 1,793,736,682 SIGN
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x3a0e6b220897d3bf7e015c1973510e0f4bb576a9', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000003a0e6b220897d3bf7e015c1973510e0f4bb576a900000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8'
  says: the ULN config for Base needs 0 required DVNs plus 4 of 5 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x3a0e6b220897d3bf7e015c1973510e0f4bb576a9']
  is: '0x458741f3ce7a131d6d84c1df9d05450b2239ea7a'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm the adapter holds 1.79B SIGN and the Base ULN config needs 0 required plus 4 of 5 optional DVNs, each with a confirmed ECDSA-quorum PQ-5 card; the delegate can reconfigure."
  claims: "d4b5030dc029190df73520b1c8dd3d39fcfeed872fd8720370eca0ea1b3c9043"
related:
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-c61af570-dvn-ecdsa-signers
- dvn-c9ca319f-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 1,793,736,682 SIGN and releases them on a verified cross-chain transfer. Its Base pathway needs 0 required DVNs plus 4 of 5 optional DVNs; all 5 optional DVNs check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x3a0e6b220897d3bf7e015c1973510e0f4bb576a9#readContract) is an OFT adapter for SIGN and holds 1,793,736,682 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 0 required DVNs plus 4 of 5 optional DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30184 (Base), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires no DVNs and 4 of 5 optional DVNs (0x373a6e5c, 0x38027580, 0x589dedbd, 0xc61af570, 0xc9ca319f), 15 confirmations. All 5 optional DVNs have cards showing ECDSA signer quorums; forging enough signer keys of 4 of them verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x458741f3 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 10,718 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x458741f3ce7a131d6d84c1df9d05450b2239ea7a
- Sourcify/Blockscout for 0x3a0e6b220897d3bf7e015c1973510e0f4bb576a9: verified, name SignOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called SIGN.transfer in 22 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30184 only; owner() is 0x458741f3ce7a131d6d84c1df9d05450b2239ea7a.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes; no DVN is required, and all five optional DVNs have a confirmed ECDSA-quorum card, matched by contract address, so the threshold of 4 is met. Corrected the 'what' sentence and the Mechanism, which counted only required DVNs (none here) and so said that 0 DVNs check ECDSA keys. Other pathways are outside this claim, so the question is closed.
