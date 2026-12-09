---
id: fraxoftadapterupgradeable-bbc424e5-dvn-escrow
format: 2
title: 'sfrxETH lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xbbc424e58ed38dd911309611ae2d7a23014bd960"
  name: "FraxOFTAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbbc424e58ed38dd911309611ae2d7a23014bd960#code
  proxy_of: "0x2a959a46fbd2b16b8c82e28c9cce13b764a71d4f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x223a681fc5c5522c85c96157c0efa18cd6c5405c"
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
  call: '0xbbc424e58ed38dd911309611ae2d7a23014bd960'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xbbc424e58ed38dd911309611ae2d7a23014bd960'
  fn: token()(address)
  is: '0xac3e018457b222d93114458476f3e3416abbe38f'
  says: the adapter's token is sfrxETH
  for:
  - what
  - evidence-1
- id: held
  call: '0xac3e018457b222d93114458476f3e3416abbe38f'
  fn: balanceOf(address)(uint256)
  args: ['0xbbc424e58ed38dd911309611ae2d7a23014bd960']
  is: 2225000000000000
  says: the adapter holds 0.00 sfrxETH
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xbbc424e58ed38dd911309611ae2d7a23014bd960', 30255]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Fraxtal
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000bbc424e58ed38dd911309611ae2d7a23014bd960000000000000000000000000000000000000000000000000000000000000762f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Fraxtal needs 5 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xbbc424e58ed38dd911309611ae2d7a23014bd960']
  is: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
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
  note: "tools/verify_card.py, another model, from --prepare: _credit transfers sfrxETH out on inbound messages; checks show library 0xc02ab410 requires 5 DVNs for eid 30255 and the delegate can reset config; no duplicate card exists."
  claims: "6ea36b5409c97267253ffaaca9569f001e8e4262cfd7c1b0fbd08b456e34ea64"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-38654142-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 0.00 sfrxETH and releases them on a verified cross-chain transfer. Its Fraxtal pathway needs 5 required DVNs; 5 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xbbc424e58ed38dd911309611ae2d7a23014bd960#readContract) is an OFT adapter for sfrxETH and holds 0.00 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 5 required DVNs for messages from Fraxtal.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30255 (Fraxtal), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 5 DVNs (0x38027580, 0x38654142, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433), 5 confirmations. 5 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xb1748c79 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 1,945 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x2a959a46fbd2b16b8c82e28c9cce13b764a71d4f
- EIP-1967 admin slot at block 26,588,000: 0x223a681fc5c5522c85c96157c0efa18cd6c5405c
- Sourcify/Blockscout for 0xbbc424e58ed38dd911309611ae2d7a23014bd960: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x2a959a46fbd2b16b8c82e28c9cce13b764a71d4f: verified, name FraxOFTAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called sfrxETH.transfer in 63 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30255 only; owner() is 0xb1748c79709f4ba2dd82834b8c82d4a505003f27.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
