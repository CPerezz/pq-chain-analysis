---
id: itrytokenoftadapter-698b7518-dvn-escrow
format: 2
title: 'wiTRY lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x698b7518711bde4832fdc19f5262df705c713006"
  name: "iTRYTokenOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x698b7518711bde4832fdc19f5262df705c713006#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7ac3bb10225a4ef27134bcf54454d545a1738662"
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
  call: '0x698b7518711bde4832fdc19f5262df705c713006'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x698b7518711bde4832fdc19f5262df705c713006'
  fn: token()(address)
  is: '0xe346c29b5b60ef870b9724c57ccfbbc631e47dee'
  says: the adapter's token is wiTRY
  for:
  - what
  - evidence-1
- id: held
  call: '0xe346c29b5b60ef870b9724c57ccfbbc631e47dee'
  fn: balanceOf(address)(uint256)
  args: ['0x698b7518711bde4832fdc19f5262df705c713006']
  is: 60997556793496000000000000
  says: the adapter holds 60,997,557 wiTRY
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x698b7518711bde4832fdc19f5262df705c713006', 30398]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30398
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000698b7518711bde4832fdc19f5262df705c71300600000000000000000000000000000000000000000000000000000000000076be'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for endpoint 30398 needs 0 required DVNs plus 3 of 5 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x698b7518711bde4832fdc19f5262df705c713006']
  is: '0x7ac3bb10225a4ef27134bcf54454d545a1738662'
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
  note: "tools/verify_card.py, another model, from --prepare: Source and node confirm: lzReceive/_credit transfers escrowed wiTRY (60.99M held), library needs 0 required + 3 of 5 optional ECDSA-quorum DVNs, delegate can reconfigure; PQ-5 fits."
  claims: "59cc8e33dfd4aea6e456741dfc0b6b9ff198d43a374793187f0bdf23eeeb9001"
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-3b0531eb-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 60,997,557 wiTRY and releases them on a verified cross-chain transfer. Its endpoint 30398 pathway needs 0 required DVNs plus 3 of 5 optional DVNs; all 5 optional DVNs check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x698b7518711bde4832fdc19f5262df705c713006#readContract) is an OFT adapter for wiTRY and holds 60,997,557 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 0 required DVNs plus 3 of 5 optional DVNs for messages from endpoint 30398.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30398 (endpoint 30398), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires no DVNs and 3 of 5 optional DVNs (0x06559ee3, 0x38027580, 0x3b0531eb, 0x589dedbd, 0xa59ba433), 300 confirmations. All 5 optional DVNs have cards showing ECDSA signer quorums; forging enough signer keys of 3 of them verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x7ac3bb10 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,445 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x7ac3bb10225a4ef27134bcf54454d545a1738662
- Sourcify/Blockscout for 0x698b7518711bde4832fdc19f5262df705c713006: verified, name iTRYTokenOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called wiTRY.transfer in 22 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30398 only; owner() is 0x7ac3bb10225a4ef27134bcf54454d545a1738662.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes; no DVN is required, and all five optional DVNs have a confirmed ECDSA-quorum card, matched by contract address, so the threshold of 3 is met. Corrected the 'what' sentence and the Mechanism, which counted only required DVNs (none here) and so said that 0 DVNs check ECDSA keys. Other pathways are outside this claim, so the question is closed.
