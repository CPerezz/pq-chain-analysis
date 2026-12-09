---
id: kingoftl1-4c8a4521-dvn-escrow
format: 2
title: 'KING lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x4c8a4521f2431b0ac003829ac4e6dbc4ed97707d"
  name: "KingOFTL1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4c8a4521f2431b0ac003829ac4e6dbc4ed97707d#code
  proxy_of: "0xaccec895650eb692caac4dbfd7ee7b3ee4fb9d9d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4b70e85217db7ca09843e81604ef88e15c20177f"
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
  call: '0x4c8a4521f2431b0ac003829ac4e6dbc4ed97707d'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x4c8a4521f2431b0ac003829ac4e6dbc4ed97707d'
  fn: token()(address)
  is: '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  says: the adapter's token is KING
  for:
  - what
  - evidence-1
- id: held
  call: '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  fn: balanceOf(address)(uint256)
  args: ['0x4c8a4521f2431b0ac003829ac4e6dbc4ed97707d']
  is: 539768759000000000000
  says: the adapter holds 540 KING
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x4c8a4521f2431b0ac003829ac4e6dbc4ed97707d', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000004c8a4521f2431b0ac003829ac4e6dbc4ed97707d00000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for Base needs 1 required DVN plus 2 of 2 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x4c8a4521f2431b0ac003829ac4e6dbc4ed97707d']
  is: '0x360b82e2ef86289e37b29ecfacaa4b8424796b11'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm the OFT adapter holds 540 KING; Base receive lib 0xc02ab410 needs 1 required plus 2 of 2 optional DVNs, all with signer quorums, and the delegate can change DVNs. PQ-5 fits."
  claims: "feda1cc56880c650e2e6de0fb6950b3b4228f84e6a75d9bd279a0815a1e0dd9f"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-38027580-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 540 KING and releases them on a verified cross-chain transfer. Its Base pathway needs 1 required DVN plus 2 of 2 optional DVNs; 1 of the required ones checks ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x4c8a4521f2431b0ac003829ac4e6dbc4ed97707d#readContract) is an OFT adapter for KING and holds 540 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 1 required DVN plus 2 of 2 optional DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30184 (Base), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 1 DVNs (0x589dedbd) and 2 of 2 optional DVNs (0x38027580, 0xa59ba433), 10 confirmations. 1 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x360b82e2 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 1,159 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xaccec895650eb692caac4dbfd7ee7b3ee4fb9d9d
- EIP-1967 admin slot at block 26,588,000: 0x4b70e85217db7ca09843e81604ef88e15c20177f
- Sourcify/Blockscout for 0x4c8a4521f2431b0ac003829ac4e6dbc4ed97707d: verified, name UUPS
- Sourcify/Blockscout for 0xaccec895650eb692caac4dbfd7ee7b3ee4fb9d9d: verified, name KingOFTL1
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called KING.transfer in 29 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30184 only; owner() is 0x360b82e2ef86289e37b29ecfacaa4b8424796b11.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
