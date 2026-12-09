---
id: contract-c3fb8811-dvn-release
format: 2
title: "Unverified LayerZero app pays tokens out on forgeable DVN signatures"
status: confirmed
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
- id: out-weth
  logs: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26484971
  to: 26484971
  has: "bb652368e1232ebefbec90d0b132d068cf7cafba"
  says: "the cited delivery paid 5,011,492,001,500,000 wei of WETH to 0xbb652368e1232ebefbec90d0b132d068cf7cafba"
  for:
  - what
  - evidence-1
  - notes
- id: in-usdt
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26291091
  to: 26291091
  has: "c3fb881129fce03f350a1e25e2dffae2a709c186"
  says: "684,730,000 USDT was pushed into it from 0x2dda9695cb23d5e9b39a8b9d70efb15063f6deee"
  for:
  - what
  - notes
- id: out-usdt
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26291153
  to: 26291153
  has: "60b1d7826262111b7d0b6f67aab887389d3be9be"
  says: "a delivery two blocks later paid 682,471,007 of it to 0x60b1d7826262111b7d0b6f67aab887389d3be9be"
  for:
  - what
  - notes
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
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Holds at block 26,588,000. The cited delivery at block 26,484,971 paid 5,011,492,001,500,000 wei of WETH to 0xbb652368e1232ebefbec90d0b132d068cf7cafba out of the contract's own balance. The tokens are pushed in before the delivery it pays: 684,730,000 USDT in from 0x2dda9695 at block 26,291,091 and 682,471,007 USDT out to 0x60b1d782 at block 26,291,153, and it holds nothing between deliveries, so the new wording (a forged delivery takes what was just pushed in) is what the logs show. The unverified code makes an allowance pull impossible to exclude, which the card no longer claims; the pathway from eid 30102 needs 4 required DVNs and the delegate 0x8e499a9b can change it. MEDIUM fits a fix that needs a post-quantum DVN and the delegate's change."
  claims: "bba03b1c65e8cf2ce8936abbe5518413ae9ebd983c64492a249fc38c0fd8c7dd"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This unverified contract receives LayerZero messages from BNB Chain and, in its deliveries, pays USDT, WETH or USDC out of its own balance, which other addresses fill a block or two earlier. It held none at the block, so a forged delivery takes whatever was just pushed in.

## Evidence

- In [this delivery](https://etherscan.io/tx/0x309aee60b0ce3f0ecfcc86ea26f85318a4645e931f99d1ff78d9f995ac11c998) it transferred WETH to a recipient.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 4 required DVNs for messages from eid 30102.

## Reviewer notes

### Mechanism

Unverified code behind a delegate-call to 0xca2179a7 and a library 0x484368c2. XATU traces show 53 deliveries from eid 30102 in blocks 25,940,000 to 26,588,000, with USDT transfers to 13 recipients in 50 of them, WETH in 2 and USDC in 1. Its deliveries are executed by its delegate 0x8e499a9b and pay out of its own balance, which other addresses fill one or two blocks earlier (684,730,000 USDT in at block 26,291,091, 682,471,007 out at 26,291,153), so funds pass through rather than sit here. For eid 30102, its busiest source over the 90 days to the block, ReceiveUln302 requires DVNs 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433 and no optional ones; the endpoint delegate 0x8e499a9b can change that config.

### Checks

- eth_getCode at block 26,588,000: 23,908 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,588,000: 0xf47a1332218c3f1a3bda91ae22e9a669f297a22a
- Sourcify/Blockscout for 0xc3fb881129fce03f350a1e25e2dffae2a709c186: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found for issue #404 from XATU traces of lzReceive calls by EndpointV2, blocks 25,940,000 to 26,588,000.
- Its Transfer logs show the paid tokens in its balance at each delivery, pushed in one or two blocks earlier by other addresses (USDT from 0x2dda9695, 0xf3e3b9e3, 0xb07d6a91 and 0x503fcc70 in blocks 26.28M to 26.29M); it holds nothing between deliveries, so a forged delivery takes what was just pushed in. No verified source or registry names an operator: `project` stays empty.
- USDT, USDC, WETH and ETH balances at the block: 0.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.
- 2026-12-09: the pass-through shown by its own Transfer logs, replacing a trace note about a pull from its delegate; operator not established; confirmed.
