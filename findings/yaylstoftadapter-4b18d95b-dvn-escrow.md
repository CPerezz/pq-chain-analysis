---
id: yaylstoftadapter-4b18d95b-dvn-escrow
format: 2
title: 'yaySTONE lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x4b18d95b3ca275adad67f1dc81c0fe0d1fb58d59"
  name: "YayLSTOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4b18d95b3ca275adad67f1dc81c0fe0d1fb58d59#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x692ca6648d653dcb678051931514126494e92e2f"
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
  call: '0x4b18d95b3ca275adad67f1dc81c0fe0d1fb58d59'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x4b18d95b3ca275adad67f1dc81c0fe0d1fb58d59'
  fn: token()(address)
  is: '0xe86142af1321eaac4270422081c1eda31eecff0c'
  says: the adapter's token is yaySTONE
  for:
  - what
  - evidence-1
- id: held
  call: '0xe86142af1321eaac4270422081c1eda31eecff0c'
  fn: balanceOf(address)(uint256)
  args: ['0x4b18d95b3ca275adad67f1dc81c0fe0d1fb58d59']
  is: 56965088000000000000
  says: the adapter holds 56.97 yaySTONE
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x4b18d95b3ca275adad67f1dc81c0fe0d1fb58d59', 30340]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', true]
  says: the receive library for messages from endpoint 30340
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000004b18d95b3ca275adad67f1dc81c0fe0d1fb58d590000000000000000000000000000000000000000000000000000000000007684'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for endpoint 30340 needs 4 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x4b18d95b3ca275adad67f1dc81c0fe0d1fb58d59']
  is: '0x692ca6648d653dcb678051931514126494e92e2f'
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
  note: "tools/verify_card.py, another model, from --prepare: Source and brief checks settle it: OFTAdapter lzReceive credits locked yaySTONE (56.97 held) once the receive lib 0xc02ab410 has 4 required DVNs for eid 30340; PQ-5 fits, and no other release path exists."
  claims: "302d8aa4a304d1c6d6264f1a72f17833fb067fd8cd484fac5b3c7b188c3d0cf3"
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 56.97 yaySTONE and releases them on a verified cross-chain transfer. Its endpoint 30340 pathway needs 4 required DVNs; 4 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x4b18d95b3ca275adad67f1dc81c0fe0d1fb58d59#readContract) is an OFT adapter for yaySTONE and holds 56.97 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 4 required DVNs for messages from endpoint 30340.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30340 (endpoint 30340), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: true) requires 4 DVNs (0x06559ee3, 0x38027580, 0x589dedbd, 0xa4fe5a5b), 20 confirmations. 4 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x692ca664 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,045 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x692ca6648d653dcb678051931514126494e92e2f
- Sourcify/Blockscout for 0x4b18d95b3ca275adad67f1dc81c0fe0d1fb58d59: verified, name YayLSTOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called yaySTONE.transfer in 23 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30340 only; owner() is 0x692ca6648d653dcb678051931514126494e92e2f.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
