---
id: nrsadapter-be388e41-dvn-escrow
format: 2
title: 'NEURAL lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xbe388e410136116f7a7c7cedd5b4822547419541"
  name: "NRSAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbe388e410136116f7a7c7cedd5b4822547419541#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1dcb8caa9b34f1e1189613293bcc86edacd0af26"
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
  call: '0xbe388e410136116f7a7c7cedd5b4822547419541'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xbe388e410136116f7a7c7cedd5b4822547419541'
  fn: token()(address)
  is: '0x32b053f2cba79f80ada5078cb6b305da92bde6e1'
  says: the adapter's token is NEURAL
  for:
  - what
  - evidence-1
- id: held
  call: '0x32b053f2cba79f80ada5078cb6b305da92bde6e1'
  fn: balanceOf(address)(uint256)
  args: ['0xbe388e410136116f7a7c7cedd5b4822547419541']
  is: 153680841398000000000000
  says: the adapter holds 153,681 NEURAL
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xbe388e410136116f7a7c7cedd5b4822547419541', 30168]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Solana
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000be388e410136116f7a7c7cedd5b482254741954100000000000000000000000000000000000000000000000000000000000075d8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Solana needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xbe388e410136116f7a7c7cedd5b4822547419541']
  is: '0x1dcb8caa9b34f1e1189613293bcc86edacd0af26'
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
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-58249a2e-dvn-ecdsa-signers
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 153,681 NEURAL on Ethereum and releases them when a transfer from another chain is verified. Its Solana pathway needs 3 required DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xbe388e410136116f7a7c7cedd5b4822547419541#readContract) is an OFT adapter for NEURAL and holds 153,681 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from Solana.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it and no optional DVNs are set (ReceiveUlnBase, lines 90-123). For eid 30168 (Solana), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x373a6e5c, 0x58249a2e, 0xa4fe5a5b), 32 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x1dcb8caa can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,048 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x1dcb8caa9b34f1e1189613293bcc86edacd0af26
- Sourcify/Blockscout for 0xbe388e410136116f7a7c7cedd5b4822547419541: verified, name NRSAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called NEURAL.transfer in 655 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30168 only; owner() is 0x1dcb8caa9b34f1e1189613293bcc86edacd0af26.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30168 was read.
