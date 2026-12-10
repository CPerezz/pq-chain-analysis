---
id: wdataadapter-88b931ad-dvn-escrow
format: 2
title: 'SPCXon lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x88b931ad2f1d9809f786e396c467b031876ef9bb"
  name: "WDATAAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x88b931ad2f1d9809f786e396c467b031876ef9bb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8893335cb1d4638020c66a88c08726373f119169"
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
  call: '0x88b931ad2f1d9809f786e396c467b031876ef9bb'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x88b931ad2f1d9809f786e396c467b031876ef9bb'
  fn: token()(address)
  is: '0xc9eef266834730340a55b6cc24621b31baf55581'
  says: the adapter's token is SPCXon
  for:
  - what
  - evidence-1
- id: held
  call: '0xc9eef266834730340a55b6cc24621b31baf55581'
  fn: balanceOf(address)(uint256)
  args: ['0x88b931ad2f1d9809f786e396c467b031876ef9bb']
  is: 1317795306000000000000
  says: the adapter holds 1,318 SPCXon
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x88b931ad2f1d9809f786e396c467b031876ef9bb', 30465]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30465
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000088b931ad2f1d9809f786e396c467b031876ef9bb0000000000000000000000000000000000000000000000000000000000007701'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e3000000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4'
  says: the ULN config for endpoint 30465 needs 2 required DVNs plus 1 of 2 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x88b931ad2f1d9809f786e396c467b031876ef9bb']
  is: '0x8893335cb1d4638020c66a88c08726373f119169'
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
  note: "tools/verify_card.py, another model, from --prepare: Source and checks confirm an OFTAdapter whose _credit transfers locked SPCXon; eid 30465 uses a non-default lib with 2 required plus 1-of-2 optional DVNs, and the delegate can change it; PQ-5 fits."
  claims: "d267f5340deb353fdba2a5e89f43a4163149b9663d08d261c07df851e5c26d2d"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-3a4636e9-dvn-ecdsa-signers
- dvn-58249a2e-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 1,318 SPCXon and releases them on a verified cross-chain transfer. Its endpoint 30465 pathway needs 2 required DVNs plus 1 of 2 optional DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x88b931ad2f1d9809f786e396c467b031876ef9bb#readContract) is an OFT adapter for SPCXon and holds 1,318 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs plus 1 of 2 optional DVNs for messages from endpoint 30465.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30465 (endpoint 30465), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 2 DVNs (0x38027580, 0x589dedbd) and 1 of 2 optional DVNs (0x3a4636e9, 0x58249a2e), 5 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x8893335c can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,152 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x8893335cb1d4638020c66a88c08726373f119169
- Sourcify/Blockscout for 0x88b931ad2f1d9809f786e396c467b031876ef9bb: verified, name WDATAAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called SPCXon.transfer in 38 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30465 only; owner() is 0x8893335cb1d4638020c66a88c08726373f119169.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: read again by CPerezz:01a1f881 (Claude, the same family as the finder's agent, by another participant): tools/verify.py passes, and every DVN the quorum needs has a confirmed ECDSA-quorum card, matched by contract address; other pathways are outside this claim, so the question is closed.
