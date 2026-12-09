---
id: nrsadapter-721c5cb5-dvn-escrow
format: 2
title: 'CERE lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x721c5cb57f5db41ffa8b276cae5ed9d58e7fa1c2"
  name: "NRSAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x721c5cb57f5db41ffa8b276cae5ed9d58e7fa1c2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x07c641f02e28859a943e25a185d9e47fec213008"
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
  call: '0x721c5cb57f5db41ffa8b276cae5ed9d58e7fa1c2'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x721c5cb57f5db41ffa8b276cae5ed9d58e7fa1c2'
  fn: token()(address)
  is: '0x2da719db753dfa10a62e140f436e1d67f2ddb0d6'
  says: the adapter's token is CERE
  for:
  - what
  - evidence-1
- id: held
  call: '0x2da719db753dfa10a62e140f436e1d67f2ddb0d6'
  fn: balanceOf(address)(uint256)
  args: ['0x721c5cb57f5db41ffa8b276cae5ed9d58e7fa1c2']
  is: 2035528829513590000
  says: the adapter holds 203,552,883 CERE
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x721c5cb57f5db41ffa8b276cae5ed9d58e7fa1c2', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000721c5cb57f5db41ffa8b276cae5ed9d58e7fa1c200000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Base needs 2 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x721c5cb57f5db41ffa8b276cae5ed9d58e7fa1c2']
  is: '0x07c641f02e28859a943e25a185d9e47fec213008'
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
  note: "tools/verify_card.py, another model, from --prepare: NRSAdapter (OFTAdapter.sol:96-102, OFTCore.sol:266) pays CERE from escrow on endpoint lzReceive; Base config needs 2 required DVNs with ECDSA quorums per related cards; delegate can change DVNs."
  claims: "8e322a093149565b447da4fd9d120de1384fd60279f5ff4330b97f3c80c17d1b"
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 203,552,883 CERE and releases them on a verified cross-chain transfer. Its Base pathway needs 2 required DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x721c5cb57f5db41ffa8b276cae5ed9d58e7fa1c2#readContract) is an OFT adapter for CERE and holds 203,552,883 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30184 (Base), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x06559ee3, 0x38027580), 10 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x07c641f0 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,048 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x07c641f02e28859a943e25a185d9e47fec213008
- Sourcify/Blockscout for 0x721c5cb57f5db41ffa8b276cae5ed9d58e7fa1c2: verified, name NRSAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called CERE.transfer in 26 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30184 only; owner() is 0x07c641f02e28859a943e25a185d9e47fec213008.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
