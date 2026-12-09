---
id: syrup-oftadapter-688aee02-dvn-escrow
format: 2
title: 'SYRUP lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x688aee022aa544f150678b8e5720b6b96a9e9a2f"
  name: "SYRUP_OFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x688aee022aa544f150678b8e5720b6b96a9e9a2f#code
  proxy_of: "0x08881c46f82325ce2e403097be40066fa8c326b2"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x47d23cfa96ce1ddee517266122e2602cb595679c"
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
  call: '0x688aee022aa544f150678b8e5720b6b96a9e9a2f'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x688aee022aa544f150678b8e5720b6b96a9e9a2f'
  fn: token()(address)
  is: '0x643c4e15d7d62ad0abec4a9bd4b001aa3ef52d66'
  says: the adapter's token is SYRUP
  for:
  - what
  - evidence-1
- id: held
  call: '0x643c4e15d7d62ad0abec4a9bd4b001aa3ef52d66'
  fn: balanceOf(address)(uint256)
  args: ['0x688aee022aa544f150678b8e5720b6b96a9e9a2f']
  is: 4506205060244096856623300
  says: the adapter holds 4,506,205 SYRUP
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x688aee022aa544f150678b8e5720b6b96a9e9a2f', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000688aee022aa544f150678b8e5720b6b96a9e9a2f00000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Base needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x688aee022aa544f150678b8e5720b6b96a9e9a2f']
  is: '0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8'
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
  note: "tools/verify_card.py, another model, from --prepare: The node checks show the adapter holds 4.5M SYRUP, _lzReceive/_credit transfers it out, and Base's receive library requires 3 DVNs (PQ-5 names LayerZero DVNs); the delegate can reconfigure."
  claims: "6463b6eae258aca159b87680157fa8589c526a12b89f8059a052bee0ace03633"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
- verifiernetwork-d56e4eab-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 4,506,205 SYRUP and releases them on a verified cross-chain transfer. Its Base pathway needs 3 required DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x688aee022aa544f150678b8e5720b6b96a9e9a2f#readContract) is an OFT adapter for SYRUP and holds 4,506,205 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30184 (Base), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x589dedbd, 0xa59ba433, 0xd56e4eab), 10 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xce1ce7c7 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x08881c46f82325ce2e403097be40066fa8c326b2
- EIP-1967 admin slot at block 26,588,000: 0x47d23cfa96ce1ddee517266122e2602cb595679c
- Sourcify/Blockscout for 0x688aee022aa544f150678b8e5720b6b96a9e9a2f: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x08881c46f82325ce2e403097be40066fa8c326b2: verified, name SYRUP_OFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called SYRUP.transfer in 23 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30184 only; owner() is 0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
