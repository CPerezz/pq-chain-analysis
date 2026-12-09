---
id: oftlockboxupgradeable-983aeaaa-dvn-escrow
format: 2
title: 'stcUSD lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x983aeaaa0d0426839158435c43725ea7f45d4137"
  name: "OFTLockboxUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x983aeaaa0d0426839158435c43725ea7f45d4137#code
  proxy_of: "0x168f23cc84e59ad4ff22eb82d4babfffe8689e65"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd8236031d8279d82e615af2bfab5fc0127a329ab"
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
  call: '0x983aeaaa0d0426839158435c43725ea7f45d4137'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x983aeaaa0d0426839158435c43725ea7f45d4137'
  fn: token()(address)
  is: '0x88887be419578051ff9f4eb6c858a951921d8888'
  says: the adapter's token is stcUSD
  for:
  - what
  - evidence-1
- id: held
  call: '0x88887be419578051ff9f4eb6c858a951921d8888'
  fn: balanceOf(address)(uint256)
  args: ['0x983aeaaa0d0426839158435c43725ea7f45d4137']
  is: 1344375212755000000000000
  says: the adapter holds 1,344,375 stcUSD
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x983aeaaa0d0426839158435c43725ea7f45d4137', 30410]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30410
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000983aeaaa0d0426839158435c43725ea7f45d413700000000000000000000000000000000000000000000000000000000000076ca'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for endpoint 30410 needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x983aeaaa0d0426839158435c43725ea7f45d4137']
  is: '0xd8236031d8279d82e615af2bfab5fc0127a329ab'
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
  note: "tools/verify_card.py, another model, from --prepare: Source: _lzReceive/_credit transfers escrow on endpoint delivery; ULN config shows 3 required DVNs for eid 30410 with 0 optional; the delegate can change them; no other release path; pattern PQ-5 fits."
  claims: "23f342511f761eae124053010be641fede58a18c7de3046333d34ef5ad785af3"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 1,344,375 stcUSD and releases them on a verified cross-chain transfer. Its endpoint 30410 pathway needs 3 required DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x983aeaaa0d0426839158435c43725ea7f45d4137#readContract) is an OFT adapter for stcUSD and holds 1,344,375 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from endpoint 30410.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30410 (endpoint 30410), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x589dedbd, 0xa4fe5a5b, 0xa59ba433), 15 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xd8236031 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 163 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x168f23cc84e59ad4ff22eb82d4babfffe8689e65
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: 0xd8236031d8279d82e615af2bfab5fc0127a329ab
- the verified source of 0x168f23cc84e59ad4ff22eb82d4babfffe8689e65 can upgrade: _authorizeUpgrade in OFTLockboxUpgradeable does not always revert
- Sourcify/Blockscout for 0x983aeaaa0d0426839158435c43725ea7f45d4137: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x168f23cc84e59ad4ff22eb82d4babfffe8689e65: verified, name OFTLockboxUpgradeable
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called stcUSD.transfer in 51 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30410 only; owner() is 0xd8236031d8279d82e615af2bfab5fc0127a329ab.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
