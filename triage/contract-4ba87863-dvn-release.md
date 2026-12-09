---
id: contract-4ba87863-dvn-release
format: 2
title: "Unverified LayerZero app releases USDT after a single-DVN delivery"
status: candidate
severity: MEDIUM
justification: "Its composed deliveries pay out the USDT it holds; its only DVN signs with keys. The delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x4ba87863374ed6d5e2d3a2aa6a2b036c1603180c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4ba87863374ed6d5e2d3a2aa6a2b036c1603180c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc258e0fc3dadacd26c7407677af5ca615b7ae0c4"
value:
  usd: 30548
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
  tx: "0xf4785ec81bd30f2080820780ec8e44cdc5c71c4ad390429211282345bc5cd383"
  to: "0x3c737f4f3e7954fc3a806bc5212b9c1c269f31e1"
  ok: true
  says: "a composed delivery in which it transferred USDT"
  for:
  - what
  - evidence-1
- id: c2
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4ba87863374ed6d5e2d3a2aa6a2b036c1603180c"]
  is: 30566277866
  says: "it holds 30,566 USDT"
  for:
  - what
  - evidence-1
  - whose
- id: c3
  call: "0x42a479f4973c173ef640e729453c630c6388949b"
  fn: "quorum()(uint64)"
  is: 2
  says: "its one required DVN needs 2 signatures"
  for:
  - evidence-2
  - notes
- id: c4
  call: "0x42a479f4973c173ef640e729453c630c6388949b"
  fn: "getSigners()(address[])"
  is: ["0x79fe51e97fbb1a73ad54c22c87bdce80bf9a1278", "0xf07db4d114751910907846e6b9aca7d2a69d1d36", "0xafb01bfbca73f9712063e48e736af8af616f3d82"]
  says: "from 3 signer addresses"
  for:
  - evidence-2
  - notes
- id: c5
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x4ba87863374ed6d5e2d3a2aa6a2b036c1603180c", 30285]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the receive library for eid 30285"
  for:
  - notes
- id: c6
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004ba87863374ed6d5e2d3a2aa6a2b036c1603180c000000000000000000000000000000000000000000000000000000000000764d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000042a479f4973c173ef640e729453c630c6388949b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for eid 30285 needs 1 required DVNs and no optional ones"
  for:
  - what
  - justification
- id: c7
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x4ba87863374ed6d5e2d3a2aa6a2b036c1603180c"]
  is: "0xc258e0fc3dadacd26c7407677af5ca615b7ae0c4"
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
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: trace shows the OApp paying USDT in a composed delivery; node confirms its sole required DVN for eid 30285 is a 2-of-3 signer set, exactly PQ-5's LayerZero DVN case"
  claims: "a7ddfd4db77bbaedba1d480631af61a0b052cbee77acaaadf17f6cb90dabc3f4"
related:
---

## What happens

This unverified contract receives LayerZero messages, queues each as a composed call to itself, and in that call transfers USDT from its balance. It holds 30,566 USDT. Its only DVN is a 2-of-3 signer set; forged signatures would release the USDT.

## Evidence

- In [this composed delivery](https://etherscan.io/tx/0xf4785ec81bd30f2080820780ec8e44cdc5c71c4ad390429211282345bc5cd383) it paid USDT from its balance; it holds 30,566 USDT.
- Its [only DVN](https://etherscan.io/address/0x42a479f4973c173ef640e729453c630c6388949b) needs 2 of 3 signer addresses.

## Reviewer notes

### Mechanism

Unverified code. In lzReceive it calls endpoint.sendCompose to itself (39 deliveries, 37 from eid 30285, blocks 25,940,000 to 26,588,000); in lzCompose it calls USDT.transfer to one of 7 recipients (38 compose calls). The receive config for eid 30285 has one required DVN, 0x42a479f4, an unverified contract with quorum 2 and three signers, which has no card here. For eid 30285, its busiest source over the 90 days to the block, ReceiveUln302 requires DVNs 0x42a479f4 and no optional ones; the endpoint delegate 0xc258e0fc can change that config.

### Checks

- eth_getCode at block 26,588,000: 14,315 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xc258e0fc3dadacd26c7407677af5ca615b7ae0c4
- Sourcify/Blockscout for 0x4ba87863374ed6d5e2d3a2aa6a2b036c1603180c: not verified
- value at block 26,588,000: 0.00 ETH + 2 priced tokens = $30,548
- Found for issue #404 from XATU traces of lzReceive calls by EndpointV2, blocks 25,940,000 to 26,588,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.

### Questions

- Does 0x42a479f4 verify secp256k1 signatures? Its quorum and signer list say so, but it is unverified; it needs its own card.
- Who operates it? contract.project is empty.
