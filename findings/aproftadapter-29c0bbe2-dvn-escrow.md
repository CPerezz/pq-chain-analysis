---
id: aproftadapter-29c0bbe2-dvn-escrow
format: 2
title: 'SENT lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x29c0bbe248a107dd787d71db1796f55f3923c051"
  name: "AprOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x29c0bbe248a107dd787d71db1796f55f3923c051#code
  proxy_of: "0x41e87b468d46e0a7df9f7fb54d190cd3750e458f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe05349786d7709a14859b22768dbdfa69e85390d"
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
  call: '0x29c0bbe248a107dd787d71db1796f55f3923c051'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x29c0bbe248a107dd787d71db1796f55f3923c051'
  fn: token()(address)
  is: '0x56a3ba04e95d34268a19b2a4474dc979babdaf76'
  says: the adapter's token is SENT
  for:
  - what
  - evidence-1
- id: held
  call: '0x56a3ba04e95d34268a19b2a4474dc979babdaf76'
  fn: balanceOf(address)(uint256)
  args: ['0x29c0bbe248a107dd787d71db1796f55f3923c051']
  is: 451120624892587000000000000
  says: the adapter holds 451,120,625 SENT
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x29c0bbe248a107dd787d71db1796f55f3923c051', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000029c0bbe248a107dd787d71db1796f55f3923c0510000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  says: the ULN config for BNB Chain needs 1 required DVN plus 3 of 4 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x29c0bbe248a107dd787d71db1796f55f3923c051']
  is: '0xb977eea5141558762c27cb9d4deff9b407cecab6'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm an OFT adapter holding 451M SENT whose BNB receive library needs 1 required DVN plus 3 of 4 optional; the related DVN cards cover the ECDSA quorums, matching PQ-5."
  claims: "486b400e90d2f277ce79b6cca80034953b6fb55c8ba87e57f18ccc9f39a1c59e"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-58249a2e-dvn-ecdsa-signers
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 451,120,625 SENT and releases them on a verified cross-chain transfer. Its BNB Chain pathway needs 1 required DVN plus 3 of 4 optional DVNs; 1 of the required ones checks ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x29c0bbe248a107dd787d71db1796f55f3923c051#readContract) is an OFT adapter for SENT and holds 451,120,625 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 1 required DVN plus 3 of 4 optional DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30102 (BNB Chain), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 1 DVNs (0x589dedbd) and 3 of 4 optional DVNs (0x06559ee3, 0x373a6e5c, 0x58249a2e, 0xa4fe5a5b), 50 confirmations. 1 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xb977eea5 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x41e87b468d46e0a7df9f7fb54d190cd3750e458f
- EIP-1967 admin slot at block 26,588,000: 0xe05349786d7709a14859b22768dbdfa69e85390d
- Sourcify/Blockscout for 0x29c0bbe248a107dd787d71db1796f55f3923c051: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x41e87b468d46e0a7df9f7fb54d190cd3750e458f: verified, name AprOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called SENT.transfer in 35 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30102 only; owner() is 0x7c365b975d90023f09892bdc601ad005ddd8fdf9.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
