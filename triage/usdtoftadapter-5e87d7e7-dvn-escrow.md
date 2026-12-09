---
id: usdtoftadapter-5e87d7e7-dvn-escrow
format: 2
title: 'USDT lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x5e87d7e75b272fb7150b4d1a05afb6bd71474950"
  name: "USDTOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e87d7e75b272fb7150b4d1a05afb6bd71474950#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd7e22951de7af453aac5400d6e072e3b63beb7e2"
value:
  usd: 159677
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
  call: '0x5e87d7e75b272fb7150b4d1a05afb6bd71474950'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x5e87d7e75b272fb7150b4d1a05afb6bd71474950'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the adapter's token is USDT
  for:
  - what
  - evidence-1
- id: held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x5e87d7e75b272fb7150b4d1a05afb6bd71474950']
  is: 159773902851
  says: the adapter holds 159,774 USDT
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x5e87d7e75b272fb7150b4d1a05afb6bd71474950', 30325]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30325
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000005e87d7e75b272fb7150b4d1a05afb6bd714749500000000000000000000000000000000000000000000000000000000000007675'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000124f800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for endpoint 30325 needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x5e87d7e75b272fb7150b4d1a05afb6bd71474950']
  is: '0xd7e22951de7af453aac5400d6e072e3b63beb7e2'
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
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

This LayerZero adapter holds 159,774 USDT and releases them on a verified cross-chain transfer. Its endpoint 30325 pathway needs 3 required DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x5e87d7e75b272fb7150b4d1a05afb6bd71474950#readContract) is an OFT adapter for USDT and holds 159,774 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from endpoint 30325.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30325 (endpoint 30325), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x06559ee3, 0x38027580, 0x589dedbd), 75000 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xd7e22951 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 17,469 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xd7e22951de7af453aac5400d6e072e3b63beb7e2
- Sourcify/Blockscout for 0x5e87d7e75b272fb7150b4d1a05afb6bd71474950: verified, name USDTOFTAdapter
- value at block 26,588,000: 0.00 ETH + 2 priced tokens = $159,677
- Found from XATU traces: the endpoint called lzReceive on it, and it called USDT.transfer in 71 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30325 only; owner() is 0xd7e22951de7af453aac5400d6e072e3b63beb7e2.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30325 was read.
