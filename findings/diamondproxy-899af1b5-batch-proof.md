---
id: diamondproxy-899af1b5-batch-proof
format: 2
title: Early ZK Stack chain diamond settles on BN254 proofs a quantum computer forges
status: confirmed
severity: MEDIUM
justification: "No setVerifier setter exists; replacing the verifier needs a full diamondCut executeUpgrade."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x899af1b5950506f93e68819ba7318fe44b9e424b"
  name: "DiamondProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x899af1b5950506f93e68819ba7318fe44b9e424b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 810
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Submit a diamondCut executeUpgrade through the governor to point the verifier at a hash-based one."
evidence_level: bytecode
checks:
- id: verifier
  call: "0x899af1b5950506f93e68819ba7318fe44b9e424b"
  fn: "getVerifier()(address)"
  is: "0x3998331852420b4690fd0c999b0c5d215d823946"
  says: the diamond checks batch proofs with this verifier
  for: [what, evidence-1]
- id: pairing
  bytecode: "0x3998331852420b4690fd0c999b0c5d215d823946"
  has: "60085afa"
  says: the verifier calls the BN254 pairing precompile
  for: [what]
- id: governor
  call: "0x899af1b5950506f93e68819ba7318fe44b9e424b"
  fn: "getGovernor()(address)"
  is: "0x7b5bf932dc30e8d5dd92f0223fdf4c679bbaabfa"
  says: the governor, who can upgrade facets and the verifier
  for: [notes, action, upgradeable]
- id: gov-owner
  call: "0x7b5bf932dc30e8d5dd92f0223fdf4c679bbaabfa"
  fn: "owner()(address)"
  is: "0x1094b5812a40f1413a4b7f3bb717798c6305f34c"
  says: the Governance contract's single owner
  for: [justification, action]
- id: gov-council
  call: "0x7b5bf932dc30e8d5dd92f0223fdf4c679bbaabfa"
  fn: "securityCouncil()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: no security council is set
  for: [justification]
- id: gov-delay
  call: "0x7b5bf932dc30e8d5dd92f0223fdf4c679bbaabfa"
  fn: "minDelay()(uint256)"
  is: 0
  says: the governor's own timelock delay is zero
  for: [justification, action]
- id: owner-eoa
  code: "0x1094b5812a40f1413a4b7f3bb717798c6305f34c"
  is: empty
  says: the owner is a plain account, not a contract or multisig
  for: [justification, action]
- id: no-setverifier
  call: "0x899af1b5950506f93e68819ba7318fe44b9e424b"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x5437988d"]
  is: "0x0000000000000000000000000000000000000000"
  says: no facet implements a setVerifier selector
  for: [what, justification, action]
- id: executeupgrade-src
  source: "0xbbcdd2254c69dce5bb694f924cc419c7b6198444"
  file: Admin.sol
  line: 106
  has: "function executeUpgrade(Diamond.DiamondCutData calldata _diamondCut) external onlyGovernor {"
  says: the only way to change the verifier is a full diamondCut upgrade
  for: [what, justification, action]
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
  note: "tools/verify_card.py, another model, from --prepare: getVerifier calls BN254 pairing; facet 0xf81644bc has finalizeEthWithdrawal and the diamond holds 0.56 ETH at 26588000; no setVerifier, only executeUpgrade (Admin.sol 106)"
  claims: "be9594e9ef56954889816668577dccb597aa715f86740fe357ff7e15cd918574"
related: []
---

## What happens

This early zkSync / ZK Stack diamond accepts L2 batches once a SNARK over BN254 verifies, and pays withdrawals
proven against executed batches that other users do not own. With the setup's trapdoor a quantum computer proves
a false batch.

## Evidence

- The [diamond](https://etherscan.io/address/0x899af1b5950506f93e68819ba7318fe44b9e424b) names its [verifier](https://etherscan.io/address/0x3998331852420b4690fd0c999b0c5d215d823946), which runs the BN254 pairing; its governor can replace it.

## Reviewer notes

### Mechanism

Diamond facets (Executor, Getters, Mailbox, Admin) commit, prove and execute batches; the Executor checks the
proof with the verifier from getVerifier, a BN254 PLONK or Groth16 verifier. A forged proof lets an attacker
execute a batch whose withdrawals pay out funds the batch's real state does not back, taking other users' bridged
funds: funds-loss. Unlike the older Governance-facet diamonds, this one's Admin facet has no setVerifier: the
verifier can only change through executeUpgrade, a full diamondCut. The governor is a Matter Labs-style Governance
wrapper with no security council and a zero timelock delay, owned by one plain EOA, but even that one key must
submit a diamondCut (an upgrade), not merely call a setter.

### Checks

- Block 26,588,000: getVerifier, getGovernor, owner, securityCouncil, minDelay, facetAddress for the setVerifier
  selector, the pairing marker in the verifier's code; the scaffold's header facts.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: rated for #666 by CPerezz:01a257f1; the Governance wrapper has no security council and a zero
  timelock, owned by one plain EOA: one known key can replace the verifier instantly: LOW. Holds 0.56 ETH ($810).
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; no facet exposes setVerifier here (facetAddress returns
  empty); only executeUpgrade (a full diamondCut) can change the verifier, which AGENTS.md rates as an upgrade
  (MEDIUM) even when one key performs it; re-rated MEDIUM and corrected impact to funds-loss.
