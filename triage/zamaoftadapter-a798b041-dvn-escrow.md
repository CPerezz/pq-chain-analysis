---
id: zamaoftadapter-a798b041-dvn-escrow
format: 2
title: 'ZAMA lockbox adapter releases its escrow on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xa798b04149e7a61cc95b7d114ad420e8969ea268"
  name: "ZamaOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa798b04149e7a61cc95b7d114ad420e8969ea268#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3"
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
  call: '0xa798b04149e7a61cc95b7d114ad420e8969ea268'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xa798b04149e7a61cc95b7d114ad420e8969ea268'
  fn: token()(address)
  is: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  says: the adapter's token is ZAMA
  for:
  - what
  - evidence-1
- id: held
  call: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  fn: balanceOf(address)(uint256)
  args: ['0xa798b04149e7a61cc95b7d114ad420e8969ea268']
  is: 239411922166247000000000000
  says: the adapter holds 239,411,922 ZAMA
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xa798b04149e7a61cc95b7d114ad420e8969ea268', 30367]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30367
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000a798b04149e7a61cc95b7d114ad420e8969ea268000000000000000000000000000000000000000000000000000000000000769f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b6700000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for endpoint 30367 needs 1 required DVN plus 2 of 3 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xa798b04149e7a61cc95b7d114ad420e8969ea268']
  is: '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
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
  claims: "31d5dde3a93a9222135383a9e1db59488668b64ec1f0f073a924196d470f0a19"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-58249a2e-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 239,411,922 ZAMA and releases them on a verified cross-chain transfer. Its endpoint 30367 pathway needs 1 required DVN plus 2 of 3 optional DVNs; 1 of the required ones checks ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xa798b04149e7a61cc95b7d114ad420e8969ea268#readContract) is an OFT adapter for ZAMA and holds 239,411,922 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 1 required DVN plus 2 of 3 optional DVNs for messages from endpoint 30367.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30367 (endpoint 30367), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 1 DVNs (0x589dedbd) and 2 of 3 optional DVNs (0x06559ee3, 0x58249a2e, 0xa59ba433), 1 confirmations. 1 of them have cards showing ECDSA signer quorums; forging enough signer keys of every required DVN and of enough optional ones verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xb6d69d5f can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,191 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3
- Sourcify/Blockscout for 0xa798b04149e7a61cc95b7d114ad420e8969ea268: verified, name ZamaOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called ZAMA.transfer in 224 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30367 only; owner() is 0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30367 was read.
