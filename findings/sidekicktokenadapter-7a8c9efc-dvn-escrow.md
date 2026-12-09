---
id: sidekicktokenadapter-7a8c9efc-dvn-escrow
format: 2
title: 'K lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7a8c9efc8c04989f5d3f24db8124308ce0b51bec"
  name: "SidekickTokenAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7a8c9efc8c04989f5d3f24db8124308ce0b51bec#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7aba8aa1d4d446f3fb465a2c7a0e797459d7823b"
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
  call: '0x7a8c9efc8c04989f5d3f24db8124308ce0b51bec'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x7a8c9efc8c04989f5d3f24db8124308ce0b51bec'
  fn: token()(address)
  is: '0xfb072b42907da2bf7a8e8cb5dcaa790d45fd81a8'
  says: the adapter's token is K
  for:
  - what
  - evidence-1
- id: held
  call: '0xfb072b42907da2bf7a8e8cb5dcaa790d45fd81a8'
  fn: balanceOf(address)(uint256)
  args: ['0x7a8c9efc8c04989f5d3f24db8124308ce0b51bec']
  is: 742504359371406000000000000
  says: the adapter holds 742,504,359 K
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x7a8c9efc8c04989f5d3f24db8124308ce0b51bec', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000007a8c9efc8c04989f5d3f24db8124308ce0b51bec0000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for BNB Chain needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x7a8c9efc8c04989f5d3f24db8124308ce0b51bec']
  is: '0x7aba8aa1d4d446f3fb465a2c7a0e797459d7823b'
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
  note: "tools/verify_card.py, another model, from --prepare: OFTAdapter._credit transfers escrowed K inside endpoint-only lzReceive; node checks show 742.5M K held, 3 required DVNs on eid 30102, and a delegate able to change them, matching PQ-5 and MEDIUM."
  claims: "3a8556623b16f6fc5320563db0af6976c1da3f0d28fb2a34fa66de4a02de3b09"
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 742,504,359 K and releases them on a verified cross-chain transfer. Its BNB Chain pathway needs 3 required DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x7a8c9efc8c04989f5d3f24db8124308ce0b51bec#readContract) is an OFT adapter for K and holds 742,504,359 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30102 (BNB Chain), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x06559ee3, 0x373a6e5c, 0xa4fe5a5b), 20 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x7aba8aa1 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,094 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x7aba8aa1d4d446f3fb465a2c7a0e797459d7823b
- Sourcify/Blockscout for 0x7a8c9efc8c04989f5d3f24db8124308ce0b51bec: verified, name SidekickTokenAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called K.transfer in 28 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30102 only; owner() is 0x7aba8aa1d4d446f3fb465a2c7a0e797459d7823b.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
