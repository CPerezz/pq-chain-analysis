---
id: contract-a0c4f6c8-dvn-release
format: 2
title: "Unverified LayerZero app pays USDC to recipients on forgeable DVN signatures"
status: confirmed
severity: MEDIUM
justification: "Its deliveries pay out the USDC it holds; forged DVN signatures would too. The delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xa0c4f6c84d97423d2c07c6d06b1088c007b2c7a7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa0c4f6c84d97423d2c07c6d06b1088c007b2c7a7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44ea6144eddefe937ad9b10533b671faa7ff5f82"
value:
  usd: 1261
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
  tx: "0x448134ad8b56e09bd92d973de4b7d13a8c2109fa5aaffebcd85e8f75112e96fb"
  to: "0x1a44076050125825900e736c501f859c50fe728c"
  ok: true
  says: "a delivery in which it transferred USDC to a recipient"
  for:
  - what
  - evidence-1
- id: c2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa0c4f6c84d97423d2c07c6d06b1088c007b2c7a7"]
  is: 1261025982
  says: "it holds 1,261 USDC"
  for:
  - what
  - evidence-1
  - whose
- id: c3
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xa0c4f6c84d97423d2c07c6d06b1088c007b2c7a7", 30373]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the receive library for eid 30373"
  for:
  - evidence-2
  - notes
- id: c4
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a0c4f6c84d97423d2c07c6d06b1088c007b2c7a700000000000000000000000000000000000000000000000000000000000076a5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for eid 30373 needs 2 required DVNs and no optional ones"
  for:
  - what
  - justification
- id: c5
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xa0c4f6c84d97423d2c07c6d06b1088c007b2c7a7"]
  is: "0x44ea6144eddefe937ad9b10533b671faa7ff5f82"
  says: "the endpoint delegate that can change the OApp's config"
  for:
  - justification
  - action
- id: out-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26585754
  to: 26585754
  has: "cb3396ee80f304f979d7305731ff9264d60298b3"
  says: "the delivery paid USDC to 0xcb3396ee80f304f979d7305731ff9264d60298b3"
  for:
  - what
  - evidence-1
  - notes
- id: out-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26594477
  to: 26594477
  has: "0921e157b690c4f89f7c2a210cfd8bf3964f6776"
  says: "a later delivery paid a different recipient, 839,480,245 USDC"
  for:
  - what
  - notes
- id: out-3
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26570630
  to: 26570630
  has: "8485f3ba5751862f80d400e873f392b71d3ddc46"
  says: "an earlier delivery paid 1,057,797 USDC to a third recipient"
  for:
  - what
  - notes
- id: funding
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26594765
  to: 26594765
  has: "e54a81aa07cebfb825c7c83365e4fa434ef018a3"
  says: "an account tops its USDC up between deliveries"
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
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: c1's trace shows the endpoint's lzReceive followed by USDC.transfer from its own balance; c2-c5 confirm 1,261 USDC held, 2 required DVNs for eid 30373 and a delegate who can switch them"
  claims: "221f9b8d9c80484a2e7508cc3f4240b275dbc8522bae5edb9c79eb5fd7adaccb"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Holds at block 26,588,000. The contract is unverified bytecode, not a proxy, and its USDC moves straight out of its own balance: the cited delivery at block 26,585,754 paid USDC to 0xcb3396ee80f304f979d7305731ff9264d60298b3, and three other deliveries at blocks 26,570,630, 26,577,318 and 26,594,477 paid 1,057,797, 20,711,333 and 839,480,245 USDC to three other recipients, so the message alone sets both recipient and amount and no allowlist applies. Account 0xe54a81aa07, which has no code, refills it between deliveries, so no operator is named and project stays correctly empty. Its pathway from eid 30373 needs 2 required DVNs (the receive library 0xc02ab410 config with no optional ones) and the endpoint delegate 0x44ea6144 can change it, so the fix is a post-quantum DVN plus that config change: MEDIUM."
  claims: "620aed8b597459183c5f66043cff647c5d6f379f0d192fd33f10e4cb5b3000e0"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This unverified contract receives LayerZero messages and, in its deliveries, transfers USDC from its own balance to recipients. It holds 1,261 USDC. A forged delivery from DVNs that check ECDSA keys could pay that out.

## Evidence

- In [this delivery](https://etherscan.io/tx/0x448134ad8b56e09bd92d973de4b7d13a8c2109fa5aaffebcd85e8f75112e96fb) it paid USDC from its balance; it holds 1,261 USDC.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from eid 30373.

## Reviewer notes

### Mechanism

Unverified code. XATU traces show the endpoint calling lzReceive on it 18 times from eid 30373 in blocks 25,940,000 to 26,588,000, and it calling USDC.transfer to 15 different recipients in 16 of those deliveries. The payout amount and recipient come from the message: four deliveries paid 1,057,797, 20,711,333, 847,735,535 and 839,480,245 USDC to four different recipients, each from its own balance, and 0xe54a81aa07, an account, refills it in between. For eid 30373, its busiest source over the 90 days to the block, ReceiveUln302 requires DVNs 0x589dedbd, 0xa59ba433 and no optional ones; the endpoint delegate 0x44ea6144 can change that config.

### Checks

- eth_getCode at block 26,588,000: 13,217 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x44ea6144eddefe937ad9b10533b671faa7ff5f82
- Sourcify/Blockscout for 0xa0c4f6c84d97423d2c07c6d06b1088c007b2c7a7: not verified
- value at block 26,588,000: 0.00 ETH + 1 priced token = $1,261
- Found for issue #404 from XATU traces of lzReceive calls by EndpointV2, blocks 25,940,000 to 26,588,000.
- Four deliveries at blocks 26,570,630, 26,577,318, 26,585,754 and 26,594,477 paid four different recipients different amounts, all from its own balance, and 0xe54a81aa07 (an account, no code) refills it between them: the message sets both the recipient and the amount, and no operator is named by the chain or a verified source, so `project` stays empty.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.
- 2026-12-09: the message shown to set recipient and amount on four deliveries; operator not established; confirmed.
