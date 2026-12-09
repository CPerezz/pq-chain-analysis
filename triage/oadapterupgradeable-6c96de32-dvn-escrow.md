---
id: oadapterupgradeable-6c96de32-dvn-escrow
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
  address: "0x6c96de32cea08842dcc4058c14d3aaad7fa41dee"
  name: "OAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6c96de32cea08842dcc4058c14d3aaad7fa41dee#code
  proxy_of: "0xcd979b10a55fcdac23ec785ce3066c6ef8a479a4"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4de7096b2131e84fd6b2042ad8cd9b4e43f728fc"
value:
  usd: 3384292501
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
  call: '0x6c96de32cea08842dcc4058c14d3aaad7fa41dee'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x6c96de32cea08842dcc4058c14d3aaad7fa41dee'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the adapter's token is USDT
  for:
  - what
  - evidence-1
- id: held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x6c96de32cea08842dcc4058c14d3aaad7fa41dee']
  is: 3386344524612915
  says: the adapter holds 3,386,344,525 USDT
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x6c96de32cea08842dcc4058c14d3aaad7fa41dee', 30110]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Arbitrum
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000006c96de32cea08842dcc4058c14d3aaad7fa41dee000000000000000000000000000000000000000000000000000000000000759e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Arbitrum requires 3 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x6c96de32cea08842dcc4058c14d3aaad7fa41dee']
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
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after the #401 second-reading follow-ups (lockbox-token value, optional-DVN threshold, operator gate): every check re-read passes and each changed claim is backed."
  claims: "5a8f8d1d43a71cbbf3da3666ebe5ddceba57b5e342e62c910c9ed470f12b0cf4"
related:
- dvn-3b0531eb-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

This LayerZero adapter holds 3,386,344,525 USDT on Ethereum and releases them when a transfer from another chain is verified. Its Arbitrum pathway requires 3 DVNs; 2 of them check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x6c96de32cea08842dcc4058c14d3aaad7fa41dee#readContract) is an OFT adapter for USDT and holds 3,386,344,525 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 3 DVNs for messages from Arbitrum.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30110 (Arbitrum), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x3b0531eb, 0x589dedbd, 0xf9d2c091), 0 optional, 60 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x4dff9b5b can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xcd979b10a55fcdac23ec785ce3066c6ef8a479a4
- EIP-1967 admin slot at block 26,588,000: 0x4de7096b2131e84fd6b2042ad8cd9b4e43f728fc
- Sourcify/Blockscout for 0x6c96de32cea08842dcc4058c14d3aaad7fa41dee: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xcd979b10a55fcdac23ec785ce3066c6ef8a479a4: verified, name OAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 3 priced tokens = $3,384,292,502
- Found from XATU traces: the endpoint called lzReceive on it, and it called USDT.transfer in 29275 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30110 only; owner() is 0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8.
- value.usd counts only the lockbox token, USDT; the small SHIB and TUSD balances at the address are left out.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30110 was read.
- DVNs without a card here: 0xf9d2c091. Do they verify ECDSA signatures?
