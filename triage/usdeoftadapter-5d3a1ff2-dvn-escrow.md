---
id: usdeoftadapter-5d3a1ff2-dvn-escrow
format: 2
title: 'USDe lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34"
  name: "USDeOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe8dc0fab349ea169283c48ccfd09d797e6db7c94"
value:
  usd: 1792569656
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
  call: '0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34'
  fn: token()(address)
  is: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  says: the adapter's token is USDe
  for:
  - what
  - evidence-1
- id: held
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args: ['0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34']
  is: 1792946945901046471165449406
  says: the adapter holds 1,792,946,946 USDe
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34', 30168]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Solana
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000005d3a1ff2b6bab83b63cd9ad0787074081a52ef3400000000000000000000000000000000000000000000000000000000000075d8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008bd47cbd47980cc6f3f8451fa7586548014b10db0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for Solana needs 2 required DVNs plus 2 of 3 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34']
  is: '0xe8dc0fab349ea169283c48ccfd09d797e6db7c94'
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
  claims: "83fa94b1924dd1aa0453be68b3f1c5321976e402ebd0771f34eb9a3a5a897e32"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-38027580-dvn-ecdsa-signers
- dvn-394fe818-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 1,792,946,946 USDe and releases them on a verified cross-chain transfer. Its Solana pathway needs 2 required DVNs plus 2 of 3 optional DVNs; 1 of the required ones checks ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34#readContract) is an OFT adapter for USDe and holds 1,792,946,946 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs plus 2 of 3 optional DVNs for messages from Solana.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30168 (Solana), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x589dedbd, 0x8bd47cbd) and 2 of 3 optional DVNs (0x38027580, 0x394fe818, 0xa59ba433), 32 confirmations. 1 of them have cards showing ECDSA signer quorums; forging enough signer keys of every required DVN and of enough optional ones verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xe8dc0fab can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 12,470 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xe8dc0fab349ea169283c48ccfd09d797e6db7c94
- Sourcify/Blockscout for 0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34: verified, name USDeOFTAdapter
- value at block 26,588,000: 0.00 ETH + 1 priced token = $1,792,569,656
- Found from XATU traces: the endpoint called lzReceive on it, and it called USDe.transfer in 4735 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30168 only; owner() is 0xe8dc0fab349ea169283c48ccfd09d797e6db7c94.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30168 was read.
- DVNs without a card here: 0x8bd47cbd. Do they verify ECDSA signatures?
