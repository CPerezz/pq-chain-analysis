---
id: oadapterupgradeable-aef027f9-dvn-escrow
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
  address: "0xaef027f94008430bf4fc27ffabb49ea6f1dd3414"
  name: "OAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaef027f94008430bf4fc27ffabb49ea6f1dd3414#code
  proxy_of: "0x1ab288f49e18884b3a5358f4079ca0f40b891d99"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa7d54c767364fff0e31199dd65f0a4243054ae52"
value:
  usd: 1490670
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
  call: '0xaef027f94008430bf4fc27ffabb49ea6f1dd3414'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xaef027f94008430bf4fc27ffabb49ea6f1dd3414'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the adapter's token is USDT
  for:
  - what
  - evidence-1
- id: held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0xaef027f94008430bf4fc27ffabb49ea6f1dd3414']
  is: 1491573381984
  says: the adapter holds 1,491,573 USDT
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xaef027f94008430bf4fc27ffabb49ea6f1dd3414', 30423]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30423
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000aef027f94008430bf4fc27ffabb49ea6f1dd341400000000000000000000000000000000000000000000000000000000000076d7'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000005dc00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for endpoint 30423 requires 3 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xaef027f94008430bf4fc27ffabb49ea6f1dd3414']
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
---

## What happens

This LayerZero adapter holds 1,491,573 USDT on Ethereum and releases them when a transfer from another chain is verified. Its endpoint 30423 pathway requires 3 DVNs; 2 of them check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xaef027f94008430bf4fc27ffabb49ea6f1dd3414#readContract) is an OFT adapter for USDT and holds 1,491,573 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 3 DVNs for messages from endpoint 30423.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30423 (endpoint 30423), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x3b0531eb, 0x589dedbd, 0xf9d2c091), 0 optional, 1500 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x4dff9b5b can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x1ab288f49e18884b3a5358f4079ca0f40b891d99
- EIP-1967 admin slot at block 26,588,000: 0xa7d54c767364fff0e31199dd65f0a4243054ae52
- Sourcify/Blockscout for 0xaef027f94008430bf4fc27ffabb49ea6f1dd3414: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x1ab288f49e18884b3a5358f4079ca0f40b891d99: verified, name OAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 1 priced token = $1,490,670
- Found from XATU traces: the endpoint called lzReceive on it, and it called USDT.transfer in 409 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30423 only; owner() is 0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30423 was read.
- DVNs without a card here: 0xf9d2c091. Do they verify ECDSA signatures?
