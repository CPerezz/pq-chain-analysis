---
id: oadapterupgradeable-b9c2321b-dvn-escrow
format: 2
title: 'XAUt lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xb9c2321bb7d0db468f570d10a424d1cc8efd696c"
  name: "OAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb9c2321bb7d0db468f570d10a424d1cc8efd696c#code
  proxy_of: "0x77e277ea59a49ee2c9c6d06ef708b4bb8edc4af3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xfc061c6b31a03e84c741e6a41ba07fd7094519ad"
value:
  usd: 117499552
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
  call: '0xb9c2321bb7d0db468f570d10a424d1cc8efd696c'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xb9c2321bb7d0db468f570d10a424d1cc8efd696c'
  fn: token()(address)
  is: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  says: the adapter's token is XAUt
  for:
  - what
  - evidence-1
- id: held
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args: ['0xb9c2321bb7d0db468f570d10a424d1cc8efd696c']
  is: 31165832578
  says: the adapter holds 31,166 XAUt
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xb9c2321bb7d0db468f570d10a424d1cc8efd696c', 30367]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30367
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000b9c2321bb7d0db468f570d10a424d1cc8efd696c000000000000000000000000000000000000000000000000000000000000769f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000a8c000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for endpoint 30367 requires 3 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xb9c2321bb7d0db468f570d10a424d1cc8efd696c']
  is: '0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8'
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
- dvn-3b0531eb-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 31,166 XAUt on Ethereum and releases them when a transfer from another chain is verified. Its endpoint 30367 pathway requires 3 DVNs; 3 of them check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xb9c2321bb7d0db468f570d10a424d1cc8efd696c#readContract) is an OFT adapter for XAUt and holds 31,166 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 3 DVNs for messages from endpoint 30367.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30367 (endpoint 30367), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x3b0531eb, 0x589dedbd, 0xa4fe5a5b), 0 optional, 43200 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x4dff9b5b can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x77e277ea59a49ee2c9c6d06ef708b4bb8edc4af3
- EIP-1967 admin slot at block 26,588,000: 0xfc061c6b31a03e84c741e6a41ba07fd7094519ad
- Sourcify/Blockscout for 0xb9c2321bb7d0db468f570d10a424d1cc8efd696c: verified, name VaultProxy
- Sourcify/Blockscout for 0x77e277ea59a49ee2c9c6d06ef708b4bb8edc4af3: verified, name OAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 1 priced token = $117,499,552
- Found from XATU traces: the endpoint called lzReceive on it, and it called XAUt.transfer in 484 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30367 only; owner() is 0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30367 was read.
