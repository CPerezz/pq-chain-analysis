---
id: usdclockreleaseoft-f43a70b2-dvn-escrow
format: 2
title: 'USDC lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf43a70b250a86003a952af7a7986ccc243b89d81"
  name: "USDCLockReleaseOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf43a70b250a86003a952af7a7986ccc243b89d81#code
  proxy_of: "0x2cbe85ff1f200dd204a45048e990f0f1fef33037"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa5b55bcbd44c4e67047cd4600865fb5d4cb110be"
value:
  usd: 7136564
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
  call: '0xf43a70b250a86003a952af7a7986ccc243b89d81'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xf43a70b250a86003a952af7a7986ccc243b89d81'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the adapter's token is USDC
  for:
  - what
  - evidence-1
- id: held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0xf43a70b250a86003a952af7a7986ccc243b89d81']
  is: 7137540860652
  says: the adapter holds 7,137,541 USDC
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xf43a70b250a86003a952af7a7986ccc243b89d81', 30401]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30401
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000f43a70b250a86003a952af7a7986ccc243b89d8100000000000000000000000000000000000000000000000000000000000076c1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for endpoint 30401 requires 1 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xf43a70b250a86003a952af7a7986ccc243b89d81']
  is: '0x43c42e363a5fc9ba71c5633ee455f232c718f084'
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
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

This LayerZero adapter holds 7,137,541 USDC on Ethereum and releases them when a transfer from another chain is verified. Its endpoint 30401 pathway requires 1 DVNs; 1 of them check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xf43a70b250a86003a952af7a7986ccc243b89d81#readContract) is an OFT adapter for USDC and holds 7,137,541 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 1 DVNs for messages from endpoint 30401.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30401 (endpoint 30401), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 1 DVNs (0x589dedbd), 2 optional, 20 confirmations. 1 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x43c42e36 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 752 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x2cbe85ff1f200dd204a45048e990f0f1fef33037
- EIP-1967 admin slot at block 26,588,000: 0xa5b55bcbd44c4e67047cd4600865fb5d4cb110be
- Sourcify/Blockscout for 0xf43a70b250a86003a952af7a7986ccc243b89d81: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x2cbe85ff1f200dd204a45048e990f0f1fef33037: verified, name USDCLockReleaseOFT
- value at block 26,588,000: 0.00 ETH + 1 priced token = $7,136,564
- Found from XATU traces: the endpoint called lzReceive on it, and it called USDC.transfer in 2450 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30401 only; owner() is 0x43c42e363a5fc9ba71c5633ee455f232c718f084.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30401 was read.
