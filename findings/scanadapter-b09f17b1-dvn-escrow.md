---
id: scanadapter-b09f17b1-dvn-escrow
format: 2
title: 'SOPH lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xb09f17b1c52dcc6870070047e1d84e3aab1c4dd1"
  name: "ScanAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb09f17b1c52dcc6870070047e1d84e3aab1c4dd1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3b181838ae9db831c17237fabd7c10801dd49fcd"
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
  call: '0xb09f17b1c52dcc6870070047e1d84e3aab1c4dd1'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xb09f17b1c52dcc6870070047e1d84e3aab1c4dd1'
  fn: token()(address)
  is: '0x6b7774cb12ed7573a7586e7d0e62a2a563ddd3f0'
  says: the adapter's token is SOPH
  for:
  - what
  - evidence-1
- id: held
  call: '0x6b7774cb12ed7573a7586e7d0e62a2a563ddd3f0'
  fn: balanceOf(address)(uint256)
  args: ['0xb09f17b1c52dcc6870070047e1d84e3aab1c4dd1']
  is: 58631543446936000000000000
  says: the adapter holds 58,631,543 SOPH
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xb09f17b1c52dcc6870070047e1d84e3aab1c4dd1', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000b09f17b1c52dcc6870070047e1d84e3aab1c4dd10000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for BNB Chain needs 2 required DVNs plus 1 of 2 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xb09f17b1c52dcc6870070047e1d84e3aab1c4dd1']
  is: '0x3b181838ae9db831c17237fabd7c10801dd49fcd'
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
  note: "tools/verify_card.py, another model, from --prepare: Source shows lzReceive credits via safeTransfer from escrow; brief checks confirm 58.6M SOPH held, library 0xc02ab410 with 2 required + 1-of-2 optional DVNs for eid 30102, and delegate 0x3b181838."
  claims: "80e0fc0a07144c86bb62c444dad49d3ac4d4a67c8bbcb0ee95863bbe5a943354"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 58,631,543 SOPH and releases them on a verified cross-chain transfer. Its BNB Chain pathway needs 2 required DVNs plus 1 of 2 optional DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xb09f17b1c52dcc6870070047e1d84e3aab1c4dd1#readContract) is an OFT adapter for SOPH and holds 58,631,543 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs plus 1 of 2 optional DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30102 (BNB Chain), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x589dedbd, 0xa4fe5a5b) and 1 of 2 optional DVNs (0x38027580, 0xa59ba433), 20 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x3b181838 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,338 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x3b181838ae9db831c17237fabd7c10801dd49fcd
- Sourcify/Blockscout for 0xb09f17b1c52dcc6870070047e1d84e3aab1c4dd1: verified, name ScanAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called SOPH.transfer in 43 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30102 only; owner() is 0x3b181838ae9db831c17237fabd7c10801dd49fcd.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
