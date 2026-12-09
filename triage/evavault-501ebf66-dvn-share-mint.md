---
id: evavault-501ebf66-dvn-share-mint
format: 2
title: "Eva vault mints shares on forgeable DVN signatures"
status: candidate
severity: MEDIUM
justification: "A forged delivery mints vault shares redeemable for its USDT; the delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x501ebf66d76a96d4fb26ccead42957653e16b8b8"
  name: "EvaVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x501ebf66d76a96d4fb26ccead42957653e16b8b8#code
  proxy_of: "0xdc9f47c2cc5647be812f9ba3e2fc94ae16582e2e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x19d1db3abe8d6eb7ac53a13e39615224c0b84357"
value:
  usd: 119590
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist."
evidence_level: source
checks:
- id: c1
  source: "0xdc9f47c2cc5647be812f9ba3e2fc94ae16582e2e"
  file: "src/EvaOFTUpgradeable.sol"
  line: 52
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints vault shares"
  for:
  - what
  - evidence-1
- id: c2
  source: "0xdc9f47c2cc5647be812f9ba3e2fc94ae16582e2e"
  file: "src/EvaVault.sol"
  line: 180
  has: "function requestRedeem(uint256 _amountOfShares) external nonReentrant {"
  says: "any holder can request a redemption"
  for:
  - what
- id: c3
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x501ebf66d76a96d4fb26ccead42957653e16b8b8"]
  is: 119662303851
  says: "it holds 119,662 USDT"
  for:
  - what
  - evidence-1
  - whose
- id: c4
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x501ebf66d76a96d4fb26ccead42957653e16b8b8", 30332]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the receive library for eid 30332"
  for:
  - evidence-2
  - notes
- id: c5
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000501ebf66d76a96d4fb26ccead42957653e16b8b8000000000000000000000000000000000000000000000000000000000000767c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for eid 30332 needs 4 required DVNs and no optional ones"
  for:
  - what
  - justification
- id: c6
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x501ebf66d76a96d4fb26ccead42957653e16b8b8"]
  is: "0xc672cb223c11c7db2c99ce739629a4366ecab8ff"
  says: "the endpoint delegate that can change the OApp's config"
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
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This Eva vault issues shares for USDT and mints shares when LayerZero delivers a transfer from another chain. It holds 119,662 USDT. A forged delivery from DVNs that check ECDSA keys would mint shares that any holder can queue for redemption.

## Evidence

- [_credit](https://etherscan.io/address/0xdc9f47c2cc5647be812f9ba3e2fc94ae16582e2e#code) mints shares; the vault holds 119,662 USDT.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 4 required DVNs for messages from eid 30332.

## Reviewer notes

### Mechanism

EvaVault (implementation 0xdc9f47c2, shared by 0x741bd193 and 0x501ebf66) is an ERC-4626 with EvaOFTUpgradeable. _credit (EvaOFTUpgradeable.sol lines 40-54) mints shares. Holders redeem through requestRedeem (EvaVault.sol line 180), which burns shares, books the assets as pending debt and settles in batches. For eid 30332, its busiest source over the 90 days to the block, ReceiveUln302 requires DVNs 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433 and no optional ones; the endpoint delegate 0xc672cb22 can change that config.

### Checks

- eth_getCode at block 26,588,000: 793 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xdc9f47c2cc5647be812f9ba3e2fc94ae16582e2e
- EIP-1967 admin slot at block 26,588,000: 0x19d1db3abe8d6eb7ac53a13e39615224c0b84357
- Sourcify/Blockscout for 0x501ebf66d76a96d4fb26ccead42957653e16b8b8: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xdc9f47c2cc5647be812f9ba3e2fc94ae16582e2e: verified, name EvaVault
- value at block 26,588,000: 0.00 ETH + 1 priced token = $119,590
- Found for issue #404 from XATU traces of lzReceive calls by EndpointV2, blocks 25,940,000 to 26,588,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.

### Questions

- _credit mints without updating the virtual share and asset totals that previewRedeem uses. Does that cap or change what forged shares redeem for?
