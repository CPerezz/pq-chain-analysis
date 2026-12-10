---
id: myoftadapter-8a8c71a7-dvn-escrow
format: 2
title: 'Mog lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8a8c71a76c388d31e38b29254ca5bce0df7748ca"
  name: "MyOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8a8c71a76c388d31e38b29254ca5bce0df7748ca#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe3df22b04f1f788ff025adc2466638f5aae588e0"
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
  call: '0x8a8c71a76c388d31e38b29254ca5bce0df7748ca'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x8a8c71a76c388d31e38b29254ca5bce0df7748ca'
  fn: token()(address)
  is: '0xaaee1a9723aadb7afa2810263653a34ba2c21c7a'
  says: the adapter's token is Mog
  for:
  - what
  - evidence-1
- id: held
  call: '0xaaee1a9723aadb7afa2810263653a34ba2c21c7a'
  fn: balanceOf(address)(uint256)
  args: ['0x8a8c71a76c388d31e38b29254ca5bce0df7748ca']
  is: 78872291248867824000000000000
  says: the adapter holds 78,872,291,249 Mog
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x8a8c71a76c388d31e38b29254ca5bce0df7748ca', 30106]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', true]
  says: the receive library for messages from Avalanche
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000008a8c71a76c388d31e38b29254ca5bce0df7748ca000000000000000000000000000000000000000000000000000000000000759a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Avalanche needs 4 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x8a8c71a76c388d31e38b29254ca5bce0df7748ca']
  is: '0xe3df22b04f1f788ff025adc2466638f5aae588e0'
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
  note: "tools/verify_card.py, another model, from --prepare: Node reads confirm the adapter holds the escrowed Mog and its Avalanche receive config needs 4 required DVNs; _credit uses safeTransfer; delegate 0xe3df22b0 can change DVNs. PQ-5 fits, MEDIUM."
  claims: "2df375c55de8a6f0bf9122589295d06119b82684a0e56ad2ef401021843aa4ec"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 78,872,291,249 Mog and releases them on a verified cross-chain transfer. Its Avalanche pathway needs 4 required DVNs; 4 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x8a8c71a76c388d31e38b29254ca5bce0df7748ca#readContract) is an OFT adapter for Mog and holds 78,872,291,249 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 4 required DVNs for messages from Avalanche.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30106 (Avalanche), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: true) requires 4 DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433), 12 confirmations. 4 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xe3df22b0 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,048 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xe3df22b04f1f788ff025adc2466638f5aae588e0
- Sourcify/Blockscout for 0x8a8c71a76c388d31e38b29254ca5bce0df7748ca: verified, name MyOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called Mog.transfer in 21 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30106 only; owner() is 0xe3df22b04f1f788ff025adc2466638f5aae588e0.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
