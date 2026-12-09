---
id: wbtcoftadapter-2c01390e-dvn-escrow
format: 2
title: 'WBTC lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x2c01390e10e44c968b73a7bcff7e4b4f50ba76ed"
  name: "WBTCOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2c01390e10e44c968b73a7bcff7e4b4f50ba76ed#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc85c827133913dda49f642ec9100f5b6b2cd2bb3"
value:
  usd: 92155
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
  call: '0x2c01390e10e44c968b73a7bcff7e4b4f50ba76ed'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x2c01390e10e44c968b73a7bcff7e4b4f50ba76ed'
  fn: token()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: the adapter's token is WBTC
  for:
  - what
  - evidence-1
- id: held
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args: ['0x2c01390e10e44c968b73a7bcff7e4b4f50ba76ed']
  is: 194088218
  says: the adapter holds 1.94 WBTC
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x2c01390e10e44c968b73a7bcff7e4b4f50ba76ed', 30403]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30403
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000002c01390e10e44c968b73a7bcff7e4b4f50ba76ed00000000000000000000000000000000000000000000000000000000000076c3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003f965b507a3ab2dd945c1796c973b206af4e5fcb000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for endpoint 30403 needs 3 required DVNs plus 2 of 3 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x2c01390e10e44c968b73a7bcff7e4b4f50ba76ed']
  is: '0xc85c827133913dda49f642ec9100f5b6b2cd2bb3'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm the 3 required plus 2-of-3 optional DVN config for eid 30403, the delegate, and the 1.94 WBTC held. OFTAdapter._credit (OFTAdapter.sol:102) transfers the escrow once the DVNs verify, so PQ-5 fits."
  claims: "07ffdb0d5eb93789649627fdf635cfdc3560661e2c5865cf877d86a9c219c4f1"
related:
- dvn-3f965b50-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 1.94 WBTC and releases them on a verified cross-chain transfer. Its endpoint 30403 pathway needs 3 required DVNs plus 2 of 3 optional DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x2c01390e10e44c968b73a7bcff7e4b4f50ba76ed#readContract) is an OFT adapter for WBTC and holds 1.94 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs plus 2 of 3 optional DVNs for messages from endpoint 30403.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30403 (endpoint 30403), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x3f965b50, 0x589dedbd, 0xa4fe5a5b) and 2 of 3 optional DVNs (0x06559ee3, 0x38027580, 0xa59ba433), 15 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xc85c8271 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 14,000 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xc85c827133913dda49f642ec9100f5b6b2cd2bb3
- Sourcify/Blockscout for 0x2c01390e10e44c968b73a7bcff7e4b4f50ba76ed: verified, name WBTCOFTAdapter
- value at block 26,588,000: 0.00 ETH + 1 priced token = $92,155
- Found from XATU traces: the endpoint called lzReceive on it, and it called WBTC.transfer in 61 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30403 only; owner() is 0xc85c827133913dda49f642ec9100f5b6b2cd2bb3.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
