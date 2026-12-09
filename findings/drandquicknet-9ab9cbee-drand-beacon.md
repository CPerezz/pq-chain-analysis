---
id: drandquicknet-9ab9cbee-drand-beacon
format: 2
title: DrandQuicknet checks drand rounds with a BLS key a quantum computer can recover
status: confirmed
severity: MEDIUM
justification: "The verifier is public to any consumer and its key cannot change (no owner, no proxy): consumers must move."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3"
  name: "DrandQuicknet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2033
  last:
impact: funds-loss
action: "Contracts that read rounds from it move to a post-quantum randomness source; this code cannot change."
evidence_level: source
checks:
- id: verify
  source: "0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3"
  file: DrandQuicknet.sol
  line: 39
  has: "(bool pairingOk, bool callOk) = BLS2.verifySingle("
  says: a round passes only if its BLS12-381 signature verifies against the fixed drand key
  for: [what, evidence-1]
- id: key
  source: "0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3"
  file: DrandQuicknet.sol
  line: 49
  has: "function _publicKey() private pure returns (BLS2.PointG2 memory) {"
  says: the drand public key is fixed in code
  for: [justification, action]
- id: no-proxy
  storage: "0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
- id: tassale-closed
  call: "0x840524ae9a15e52499c9b79c18996c9e1b6a9515"
  fn: "remaining()(uint256)"
  is: 0
  says: "TASSale, one known past consumer, has no remaining sale supply to mint: its queue cannot ever reopen"
  for: [notes]
- id: tassale-settled
  call: "0x840524ae9a15e52499c9b79c18996c9e1b6a9515"
  fn: "head()(uint256)"
  is: 1436
  says: "every entry TASSale queued has already been drawn and minted (head equals the queue's final length)"
  for: [notes]
- id: tassale-pool-empty
  call: "0x840524ae9a15e52499c9b79c18996c9e1b6a9515"
  fn: "poolLength()(uint256)"
  is: 0
  says: "TASSale's pool of unassigned token ids is empty: nothing is left there to draw"
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (DrandQuicknet.sol 34-47) runs BLS2.verifySingle, an EIP-2537 BLS12-381 pairing, against a key fixed in _publicKey (49); no owner, no proxy slot"
  claims: "433161f8c3fb6c1e4c6040cb2ae9274516089cd90fd5060a0421067b9ba91782"
related: []
---

## What happens

DrandQuicknet checks drand quicknet rounds with a BLS12-381 pairing against drand's key, fixed in code. A quantum computer recovers drand's secret key and computes every round in
advance; BLS signatures are unique, so it learns rounds early but cannot choose them.

## Evidence

- In the [verified source](https://etherscan.io/address/0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3#code), verify runs BLS2.verifySingle against a public key fixed in code.

## Reviewer notes

### Mechanism

verify (DrandQuicknet.sol 34-47) hashes sha256(round) to G1 and runs the pairing (EIP-2537) against the constant key;
it is a public view function any contract can call, so any consumer, known or not, can rely on it. No owner, no
proxy: nothing can change the key or the verification. One known past consumer, TASSale (0x840524ae), queued
buyers against a future drand round at mint time and drew each queued entry's NFT id in strict queue order once
that round's beacon was verified; a quantum computer that recovered drand's key during that live sale could have
timed its own purchases around predicted draws. TASSale's own sale is now permanently closed (its queue is capped
at saleSupply with no reset, every entry is already drawn and its id pool is empty), so that particular window is
shut for good, but the verifier itself remains open to any other consumer that draws value from a round.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- TASSale's own remaining(), head() and poolLength() views, called directly at the block.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: checked for #666 by CPerezz:01a257f1; re-rated MEDIUM -> LOW (step: the impact a CRQC holder would
  have, AGENTS.md "Severity" step 1). Settled the open question: TASSale's queue is permanently full (saleSupply
  cap, no reset), every entry is already drawn (head == queue length) and its id pool is empty, so nothing remains
  for a forged or early-known round to affect; the window when timing a purchase around a predicted draw could
  have mattered is closed for good.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; restored LOW -> MEDIUM (step 2: who can fix it). verify is a
  public view function any contract can consume, so one past consumer's closure does not show nothing can be
  taken through the check; the fix is consumers moving to a post-quantum randomness source, since the key and the
  verifier cannot change (no owner, no proxy). impact: funds-loss. The TASSale facts stay in the Mechanism as
  background on its one known past consumer.

