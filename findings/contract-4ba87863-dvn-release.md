---
id: contract-4ba87863-dvn-release
format: 2
title: "Unverified LayerZero app releases USDT after a single-DVN delivery"
status: confirmed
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
- id: dvn-multisig
  bytecode: "0x42a479f4973c173ef640e729453c630c6388949b"
  has: "5f86e177"
  says: "the DVN's code carries the MultiSig library's MultiSig_QuorumIsZero selector"
  for:
  - what
  - justification
  - notes
- id: dvn-multisig-ref
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "in a DVN built from that library, each signature is recovered with ECDSA"
  for:
  - what
  - justification
  - notes
- id: signer-1
  code: "0x79fe51e97fbb1a73ad54c22c87bdce80bf9a1278"
  is: empty
  says: "the first committee member is a plain account"
  for:
  - what
  - notes
- id: signer-2
  code: "0xf07db4d114751910907846e6b9aca7d2a69d1d36"
  is: empty
  says: "the second committee member is a plain account"
  for:
  - what
  - notes
- id: signer-3
  code: "0xafb01bfbca73f9712063e48e736af8af616f3d82"
  is: empty
  says: "the third committee member is a plain account"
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
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: trace shows the OApp paying USDT in a composed delivery; node confirms its sole required DVN for eid 30285 is a 2-of-3 signer set, exactly PQ-5's LayerZero DVN case"
  claims: "a7ddfd4db77bbaedba1d480631af61a0b052cbee77acaaadf17f6cb90dabc3f4"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,588,000. The contract is unverified bytecode (14,315 bytes), not a proxy, with the endpoint delegate 0xc258e0fc able to change its receive config; its BNB Chain pathway needs one DVN, 0x42a479f4, which needs a quorum of 2 of its 3 signers (quorum() = 2, getSigners() = three addresses), and those three have no code, so it recovers ECDSA signers. Its code carries the MultiSig library's MultiSig_QuorumIsZero selector 0x5f86e177, the library whose verified MultiSig.sol line 91 recovers each signature with ECDSA.tryRecover, so the quorum is forged by a quantum attacker who recovers those keys. It holds 30,566 USDT and the cited delivery paid USDT out of that balance, so the loss is the balance and whatever arrives. The operator is not named by the chain, a verified source or a registry, and project is left empty as the rules allow; the funder is a contract no verified source names. MEDIUM fits: the fix needs a post-quantum DVN and the delegate's config change, several parties acting."
  claims: "242bdff7deeaaa37665f3234ddbcbfd30906d1d054543ac37be15c70657d10c2"
related:
---

## What happens

This unverified contract receives LayerZero messages, queues each as a composed call to itself, and in that call transfers USDT from its balance. It holds 30,566 USDT. Its only DVN takes a 2-of-3 quorum of ECDSA signers, whose signatures a quantum computer could forge to release the USDT.

## Evidence

- In [this composed delivery](https://etherscan.io/tx/0xf4785ec81bd30f2080820780ec8e44cdc5c71c4ad390429211282345bc5cd383) it paid USDT from its balance; it holds 30,566 USDT.
- Its [only DVN](https://etherscan.io/address/0x42a479f4973c173ef640e729453c630c6388949b) needs 2 of 3 signer accounts and recovers their signatures with ECDSA.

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
- The DVN 0x42a479f4 is unverified but its code carries the MultiSig library's error selector 0x5f86e177, the library whose verified MultiSig.sol:91 recovers each signature with ECDSA.tryRecover; its committee is three accounts without code. Its USDT is topped up by 0xbf59f2bc4409ead66c85fb3b20f85ecc8dfe173a, a contract that no verified source names, so no operator is established: `project` stays empty and nothing is claimed about one.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.
- 2026-12-09: the DVN's ECDSA quorum backed by its code and its signers' empty code; operator not established; confirmed.
