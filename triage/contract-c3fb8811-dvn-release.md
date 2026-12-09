---
id: contract-c3fb8811-dvn-release
format: 2
title: "Unverified LayerZero app pays tokens out on forgeable DVN signatures"
status: candidate
severity: MEDIUM
justification: "Its deliveries pay out USDT, USDC and WETH; forged DVN signatures would too. The delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xc3fb881129fce03f350a1e25e2dffae2a709c186"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc3fb881129fce03f350a1e25e2dffae2a709c186#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xf47a1332218c3f1a3bda91ae22e9a669f297a22a"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist."
evidence_level: onchain
checks:
- id: c1
  tx: "0x309aee60b0ce3f0ecfcc86ea26f85318a4645e931f99d1ff78d9f995ac11c998"
  to: "0x1a44076050125825900e736c501f859c50fe728c"
  ok: true
  says: "a delivery in which it transferred WETH to a recipient"
  for:
  - what
  - evidence-1
- id: c2
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc3fb881129fce03f350a1e25e2dffae2a709c186", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the receive library for eid 30102"
  for:
  - evidence-2
  - notes
- id: c3
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c3fb881129fce03f350a1e25e2dffae2a709c1860000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for eid 30102 needs 4 required DVNs and no optional ones"
  for:
  - what
  - justification
- id: c4
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xc3fb881129fce03f350a1e25e2dffae2a709c186"]
  is: "0x8e499a9b7d6367d4e45a1182c5865ce3071bf619"
  says: "the endpoint delegate that can change the OApp's config"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25bf3-060b-7013-b9c9-10341d57cc08, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Node checks c1\u2013c4 settle every claim: the traced WETH delivery, ReceiveUln302 for eid 30102 with 4 required DVNs and none optional, delegate 0x8e499a9b; PQ-5 names LayerZero DVNs."
  claims: "72f2bdcd511fcdf0d5ec4a231f318a058a35bd6f20133c15b7f4ba2752ff7047"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This unverified contract receives LayerZero messages from BNB Chain and, in its deliveries, transfers USDT, WETH or USDC to recipients. It held none at the block, so what a forged delivery could take depends on where it draws those tokens from.

## Evidence

- In [this delivery](https://etherscan.io/tx/0x309aee60b0ce3f0ecfcc86ea26f85318a4645e931f99d1ff78d9f995ac11c998) it transferred WETH to a recipient.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 4 required DVNs for messages from eid 30102.

## Reviewer notes

### Mechanism

Unverified code behind a delegate-call to 0xca2179a7 and a library 0x484368c2. XATU traces show 53 deliveries from eid 30102 in blocks 25,940,000 to 26,588,000, with USDT transfers to 13 recipients in 50 of them, WETH in 2 and USDC in 1. Its other transactions pull a token 0x5c8bd960 from its delegate 0x8e499a9b and pay out of it, so funds pass through rather than sit here. For eid 30102, its busiest source over the 90 days to the block, ReceiveUln302 requires DVNs 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433 and no optional ones; the endpoint delegate 0x8e499a9b can change that config.

### Checks

- eth_getCode at block 26,588,000: 23,908 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,588,000: 0xf47a1332218c3f1a3bda91ae22e9a669f297a22a
- Sourcify/Blockscout for 0xc3fb881129fce03f350a1e25e2dffae2a709c186: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found for issue #404 from XATU traces of lzReceive calls by EndpointV2, blocks 25,940,000 to 26,588,000.
- USDT, USDC, WETH and ETH balances at the block: 0.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.

### Questions

- Where do the paid-out tokens come from during a delivery? If from 0x5c8bd960 or another pool, that pool is what a forged delivery drains.
- Who operates it? contract.project is empty.
