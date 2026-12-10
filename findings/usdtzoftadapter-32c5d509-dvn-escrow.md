---
id: usdtzoftadapter-32c5d509-dvn-escrow
format: 2
title: 'PROVE lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x32c5d5099a684a781864a2cdc53db2f8a6b1dca0"
  name: "USDtzOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x32c5d5099a684a781864a2cdc53db2f8a6b1dca0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbd74e9b0dcb0317e26505ca93757c29d564b533b"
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
  call: '0x32c5d5099a684a781864a2cdc53db2f8a6b1dca0'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x32c5d5099a684a781864a2cdc53db2f8a6b1dca0'
  fn: token()(address)
  is: '0x6bef15d938d4e72056ac92ea4bdd0d76b1c4ad29'
  says: the adapter's token is PROVE
  for:
  - what
  - evidence-1
- id: held
  call: '0x6bef15d938d4e72056ac92ea4bdd0d76b1c4ad29'
  fn: balanceOf(address)(uint256)
  args: ['0x32c5d5099a684a781864a2cdc53db2f8a6b1dca0']
  is: 6054155521459000000000000
  says: the adapter holds 6,054,156 PROVE
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x32c5d5099a684a781864a2cdc53db2f8a6b1dca0', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000032c5d5099a684a781864a2cdc53db2f8a6b1dca00000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for BNB Chain needs 2 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x32c5d5099a684a781864a2cdc53db2f8a6b1dca0']
  is: '0x5160dd063f2823585d62a0b3cbe9252d2400f1eb'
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
  note: "tools/verify_card.py, another model, from --prepare: The checks show an OFT adapter holding 6.05M PROVE that releases it via lzReceive (safeTransfer), and its BNB receive library requires 2 DVNs; the delegate can change them. PQ-5 fits."
  claims: "3b1bf47eca03e7ff3874c689b88c11894e8ba53bc0973f849a8170607c8a6f40"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 6,054,156 PROVE and releases them on a verified cross-chain transfer. Its BNB Chain pathway needs 2 required DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x32c5d5099a684a781864a2cdc53db2f8a6b1dca0#readContract) is an OFT adapter for PROVE and holds 6,054,156 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30102 (BNB Chain), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x589dedbd, 0xa59ba433), 20 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x5160dd06 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,094 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xbd74e9b0dcb0317e26505ca93757c29d564b533b
- Sourcify/Blockscout for 0x32c5d5099a684a781864a2cdc53db2f8a6b1dca0: verified, name USDtzOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called PROVE.transfer in 27 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30102 only; owner() is 0xbd74e9b0dcb0317e26505ca93757c29d564b533b.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
