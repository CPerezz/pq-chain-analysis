---
id: sp1verifier-b69f2584-groth16-bn254-proof
format: 2
title: SP1 v6.1.0 verifier accepts BN254 proofs a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: "Forged proofs pass this immutable verifier; the gateway's owner and direct callers must reroute."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  name: "SP1Verifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Callers and the gateway owner move to a post-quantum SP1 verifier; this contract cannot change.
evidence_level: source
checks:
- id: v6-selector
  source: "0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  file: SP1VerifierGroth16.sol
  line: 59
  has: "revert WrongVerifierSelector(receivedSelector, expectedSelector);"
  says: the v6.1.0 verifier checks only that the proof starts with its 4-byte selector
  for: [what]
- id: v6-groth16
  source: "0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  file: SP1VerifierGroth16.sol
  line: 80
  has: "this.verifyProof(proof, inputs);"
  says: it then runs the Groth16 check on the program key and public-values digest
  for: [what, evidence-1]
- id: v6-pairing
  source: "0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  file: Groth16Verifier.sol
  line: 557
  has: "success := staticcall(gas(), PRECOMPILE_VERIFY, f, 0x300, f, 0x20)"
  says: the Groth16 check ends in the BN254 pairing precompile
  for: [what, evidence-1]
- id: v6-version
  call: "0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  fn: VERSION()(string)
  is: v6.1.0
  says: the verifier's version
  for: [notes]
- id: v6-no-proxy
  storage: "0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not a proxy
  for: [justification, action]
- id: route-v6
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: routes(bytes4)(address,bool)
  args: ["0x4388a21c"]
  is: ["0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2", false]
  says: Succinct's gateway routes v6.1.0 proofs here, open
  for: [evidence-2]
- id: direct-caller
  call: '0x00000000000a9147ffd8d41d152d730ca5f84e6c'
  fn: VERIFIER()(address)
  is: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  says: TacitBlocks names this verifier as its own, so it calls it directly rather than through the gateway
  for: [justification, action, notes]
- id: routed-tx
  tx: "0xc13513428d2b0f07fe57c048f957416d293505679e178bdb0c4672819256cb1a"
  to: "0xff53125b3ca2bb2879c26248d28c8ea8c05b0345"
  ok: true
  says: a proof routed here through the gateway passed on the block's day
  for: [evidence-2]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25bf2-fcf0-7683-b6fd-bf216e7c50ec, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Forged-proof claim settled: source shows selector/exit/vk checks then Groth16 pairing precompile 0x08 (Groth16Verifier.sol:557), no proxy/owner; node confirms v6.1.0, gateway route and routed tx."
  claims: "c54e108dddcf9ecb425a1f6049954e761170f56f48202ca16a549875d0198931"
related: []
---

## What happens

This immutable SP1 v6.1.0 verifier accepts a program's output when a Groth16 proof over BN254 verifies. A quantum
computer can recover the setup's secret and forge a proof for any output. Contracts that call it, directly or through
Succinct's gateway, then accept the false output.

## Evidence

- [verifyProof](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) checks the selector, exit code and vk root, then a Groth16 proof ending in the BN254 pairing precompile.
- Succinct's [gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code) routes v6.1.0 proofs here, and [proofs](https://etherscan.io/tx/0xc13513428d2b0f07fe57c048f957416d293505679e178bdb0c4672819256cb1a) pass through it.

## Reviewer notes

### Mechanism

verifyProof (SP1VerifierGroth16.sol 51-81) checks proof[:4] against VERIFIER_HASH (56-60), exit code 0 and VK_ROOT
(74-79), then calls this.verifyProof (80), the gnark Groth16 verifier, which ends in pairing precompile 0x08
(Groth16Verifier.sol 557) on constant setup points. With the setup trapdoor any (vkey, public values) verifies. No
proxy, owner or storage. Besides the gateway, contracts call it directly: TacitBlocks 0x0000…6e4c names it as its
VERIFIER. Each direct caller or the gateway's owner must reroute. Rated MEDIUM, as the v5.0.0 verifier's card is.

### Checks

- Block 26,588,000: VERSION, implementation slot empty, the gateway's v6.1.0 route, TacitBlocks' VERIFIER().
- Value: nothing held; basis escrow, as what a forged proof releases sits with the callers.

### History

- 2026-12-09: filed from issue #339 (SP1 verifier gateway) by parithosh:01a257ba-645f.
- 2026-12-09: activity counts and the per-caller breakdown removed; they had no check that could be re-run.

### Questions

- How many transactions called it in the 90 days to the block, and which direct callers besides TacitBlocks? The
  finder reports 39,365 from XATU traces; public data covers only part of that window.
