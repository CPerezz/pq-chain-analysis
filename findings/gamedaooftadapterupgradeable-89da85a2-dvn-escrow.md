---
id: gamedaooftadapterupgradeable-89da85a2-dvn-escrow
format: 2
title: 'SLAY lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x89da85a27fab76b5acacbeddd21b9b4370f99edb"
  name: "GameDAOOFTAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x89da85a27fab76b5acacbeddd21b9b4370f99edb#code
  proxy_of: "0xd351c120907029c56ec2422796da13ae94c61994"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8c3a776d3a0f836ce08cfd9cb3959f0f9b4289e9"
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
  call: '0x89da85a27fab76b5acacbeddd21b9b4370f99edb'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x89da85a27fab76b5acacbeddd21b9b4370f99edb'
  fn: token()(address)
  is: '0x51477a3002ee04b7542adfe63ccdb50c00ee5147'
  says: the adapter's token is SLAY
  for:
  - what
  - evidence-1
- id: held
  call: '0x51477a3002ee04b7542adfe63ccdb50c00ee5147'
  fn: balanceOf(address)(uint256)
  args: ['0x89da85a27fab76b5acacbeddd21b9b4370f99edb']
  is: 414562507581239
  says: the adapter holds 414,562,508 SLAY
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x89da85a27fab76b5acacbeddd21b9b4370f99edb', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000089da85a27fab76b5acacbeddd21b9b4370f99edb0000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for BNB Chain needs 2 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x89da85a27fab76b5acacbeddd21b9b4370f99edb']
  is: '0xb2bdbc3b67b6f9e4622e215e8adc3d2d366379ec'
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
  note: "tools/verify_card.py, another model, from --prepare: The adapter releases SLAY via innerToken.safeTransfer in _credit; checks show 2 required DVNs (0x589dedbd, 0xd56e4eab) for eid 30102 and delegate 0xb2bdbc3b, matching PQ-5 (committee of DVN signers)."
  claims: "c63dfb36e48c6549598957cef697328f47a382879ae07315e293e6aabb588a73"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- verifiernetwork-d56e4eab-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 414,562,508 SLAY and releases them on a verified cross-chain transfer. Its BNB Chain pathway needs 2 required DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x89da85a27fab76b5acacbeddd21b9b4370f99edb#readContract) is an OFT adapter for SLAY and holds 414,562,508 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30102 (BNB Chain), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x589dedbd, 0xd56e4eab), 20 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xb2bdbc3b can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xd351c120907029c56ec2422796da13ae94c61994
- EIP-1967 admin slot at block 26,588,000: 0x8c3a776d3a0f836ce08cfd9cb3959f0f9b4289e9
- Sourcify/Blockscout for 0x89da85a27fab76b5acacbeddd21b9b4370f99edb: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xd351c120907029c56ec2422796da13ae94c61994: verified, name GameDAOOFTAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called SLAY.transfer in 30 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30102 only; owner() is 0xb2bdbc3b67b6f9e4622e215e8adc3d2d366379ec.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
