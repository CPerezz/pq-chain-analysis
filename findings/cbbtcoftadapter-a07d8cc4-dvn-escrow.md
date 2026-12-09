---
id: cbbtcoftadapter-a07d8cc4-dvn-escrow
format: 2
title: 'fxUSD lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xa07d8cc424421cc2bce0544a65481376f010a438"
  name: "cbBTCOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa07d8cc424421cc2bce0544a65481376f010a438#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x26b2ec4e02ebe2f54583af25b647b1d619e67bbf"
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
  call: '0xa07d8cc424421cc2bce0544a65481376f010a438'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xa07d8cc424421cc2bce0544a65481376f010a438'
  fn: token()(address)
  is: '0x085780639cc2cacd35e474e71f4d000e2405d8f6'
  says: the adapter's token is fxUSD
  for:
  - what
  - evidence-1
- id: held
  call: '0x085780639cc2cacd35e474e71f4d000e2405d8f6'
  fn: balanceOf(address)(uint256)
  args: ['0xa07d8cc424421cc2bce0544a65481376f010a438']
  is: 39177002204000000000000
  says: the adapter holds 39,177 fxUSD
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xa07d8cc424421cc2bce0544a65481376f010a438', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000a07d8cc424421cc2bce0544a65481376f010a43800000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000008ddf05f9a5c488b4973897e278b58895bf87cb24000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  says: the ULN config for Base needs 3 required DVNs plus 1 of 3 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xa07d8cc424421cc2bce0544a65481376f010a438']
  is: '0x26b2ec4e02ebe2f54583af25b647b1d619e67bbf'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm fxUSD adapter holds 39,177 and Base uses 3 required DVNs plus 1 of 3 optional. _credit pays only via endpoint lzReceive, and the delegate can change DVNs, so PQ-5 fits."
  claims: "d8d483d340b43260a02cbb36184892f0763f17b5f0388b66b37f60431b4c15da"
- who: "CPerezz:01a1f881, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm the adapter holds 39,177 fxUSD and Base needs 3 required DVNs plus 1 of 3 optional; _credit transfers from escrow on endpoint lzReceive; the related cards show the DVNs are ECDSA quorums (PQ-5)."
  claims: "c7e6c570c7e1f3c32d7c583c655cc9b3c6f189e2437290fab03c254d4bf09780"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
- verifiernetwork-d56e4eab-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-a4fe5a5b-dvn-ecdsa-signers
- zkbridgeoraclev2-8ddf05f9-dvn-groth16-receipt
---

## What happens

This LayerZero adapter holds 39,177 fxUSD and releases them on a verified cross-chain transfer. Its Base pathway needs 3 required DVNs plus 1 of 3 optional DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xa07d8cc424421cc2bce0544a65481376f010a438#readContract) is an OFT adapter for fxUSD and holds 39,177 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs plus 1 of 3 optional DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30184 (Base), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x589dedbd, 0xa59ba433, 0xd56e4eab) and 1 of 3 optional DVNs (0x38027580, 0x8ddf05f9, 0xa4fe5a5b), 20 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x26b2ec4e can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,094 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x26b2ec4e02ebe2f54583af25b647b1d619e67bbf
- Sourcify/Blockscout for 0xa07d8cc424421cc2bce0544a65481376f010a438: verified, name cbBTCOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called fxUSD.transfer in 22 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30184 only; owner() is 0x26b2ec4e02ebe2f54583af25b647b1d619e67bbf.
- The optional DVN 0x8ddf05f9 has its own card: zkbridgeoraclev2-8ddf05f9-dvn-groth16-receipt.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes; every required DVN has a confirmed ECDSA-quorum card, and so do two of the three optional ones, so the threshold of 1 is met without 0x8ddf05f9, whose own card (a candidate from #656) is a Groth16 receipt DVN, not an ECDSA quorum; other pathways are outside this claim, so the questions are closed.
