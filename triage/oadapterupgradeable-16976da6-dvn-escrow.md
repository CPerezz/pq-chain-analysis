---
id: oadapterupgradeable-16976da6-dvn-escrow
format: 2
title: 'AAVE lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x16976da6f1d0293e81394c05358b4edd16fe164d"
  name: "OAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x16976da6f1d0293e81394c05358b4edd16fe164d#code
  proxy_of: "0x408163cc5ac559d34500745c4ab511591bd1920a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x575afaad71c455cf9c21db900fd9834b5d1acf1d"
value:
  usd: 62792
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
  call: '0x16976da6f1d0293e81394c05358b4edd16fe164d'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x16976da6f1d0293e81394c05358b4edd16fe164d'
  fn: token()(address)
  is: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  says: the adapter's token is AAVE
  for:
  - what
  - evidence-1
- id: held
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args: ['0x16976da6f1d0293e81394c05358b4edd16fe164d']
  is: 692588544000000000000
  says: the adapter holds 693 AAVE
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x16976da6f1d0293e81394c05358b4edd16fe164d', 30367]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30367
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000016976da6f1d0293e81394c05358b4edd16fe164d000000000000000000000000000000000000000000000000000000000000769f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for endpoint 30367 requires 2 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x16976da6f1d0293e81394c05358b4edd16fe164d']
  is: '0xf0a2f002ac1524cc655965c99de225f3a249746f'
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
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

This LayerZero adapter holds 693 AAVE on Ethereum and releases them when a transfer from another chain is verified. Its endpoint 30367 pathway requires 2 DVNs; 2 of them check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x16976da6f1d0293e81394c05358b4edd16fe164d#readContract) is an OFT adapter for AAVE and holds 693 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 2 DVNs for messages from endpoint 30367.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30367 (endpoint 30367), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x38027580, 0x589dedbd), 0 optional, 15 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xf0a2f002 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x408163cc5ac559d34500745c4ab511591bd1920a
- EIP-1967 admin slot at block 26,588,000: 0x575afaad71c455cf9c21db900fd9834b5d1acf1d
- Sourcify/Blockscout for 0x16976da6f1d0293e81394c05358b4edd16fe164d: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x408163cc5ac559d34500745c4ab511591bd1920a: verified, name OAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 1 priced token = $62,792
- Found from XATU traces: the endpoint called lzReceive on it, and it called AAVE.transfer in 72 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30367 only; owner() is 0xf0a2f002ac1524cc655965c99de225f3a249746f.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30367 was read.
