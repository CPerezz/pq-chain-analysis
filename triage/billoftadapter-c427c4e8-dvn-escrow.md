---
id: billoftadapter-c427c4e8-dvn-escrow
format: 2
title: 'BILL lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xc427c4e8f3b1787b4ba38754a90f5b1453025031"
  name: "BillOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc427c4e8f3b1787b4ba38754a90f5b1453025031#code
  proxy_of: "0x10ecd636b7360d073984f9781c06c89ff310a8b2"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1260feaa3eccfa74b2ecf5e4016cf05cb66d8dcb"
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
  call: '0xc427c4e8f3b1787b4ba38754a90f5b1453025031'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xc427c4e8f3b1787b4ba38754a90f5b1453025031'
  fn: token()(address)
  is: '0xb1110919016846972056ab995054d65560d5f05e'
  says: the adapter's token is BILL
  for:
  - what
  - evidence-1
- id: held
  call: '0xb1110919016846972056ab995054d65560d5f05e'
  fn: balanceOf(address)(uint256)
  args: ['0xc427c4e8f3b1787b4ba38754a90f5b1453025031']
  is: 276442093564151000000000000
  says: the adapter holds 276,442,094 BILL
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xc427c4e8f3b1787b4ba38754a90f5b1453025031', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000c427c4e8f3b1787b4ba38754a90f5b14530250310000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4'
  says: the ULN config for BNB Chain needs 2 required DVNs plus 1 of 2 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xc427c4e8f3b1787b4ba38754a90f5b1453025031']
  is: '0x9ef842b85f9a1b8ab053e2a6afe34ebc5caf10f9'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related:
- dvn-a59ba433-dvn-ecdsa-signers
- verifiernetwork-d56e4eab-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-58249a2e-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 276,442,094 BILL and releases them on a verified cross-chain transfer. Its BNB Chain pathway needs 2 required DVNs plus 1 of 2 optional DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xc427c4e8f3b1787b4ba38754a90f5b1453025031#readContract) is an OFT adapter for BILL and holds 276,442,094 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs plus 1 of 2 optional DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30102 (BNB Chain), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0xa59ba433, 0xd56e4eab) and 1 of 2 optional DVNs (0x38027580, 0x58249a2e), 20 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x9ef842b8 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x10ecd636b7360d073984f9781c06c89ff310a8b2
- EIP-1967 admin slot at block 26,588,000: 0x1260feaa3eccfa74b2ecf5e4016cf05cb66d8dcb
- Sourcify/Blockscout for 0xc427c4e8f3b1787b4ba38754a90f5b1453025031: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x10ecd636b7360d073984f9781c06c89ff310a8b2: verified, name BillOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called BILL.transfer in 122 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30102 only; owner() is 0x9ef842b85f9a1b8ab053e2a6afe34ebc5caf10f9.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30102 was read.
