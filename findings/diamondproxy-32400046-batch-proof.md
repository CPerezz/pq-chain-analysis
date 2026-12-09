---
id: diamondproxy-32400046-batch-proof
format: 2
title: Early ZK Stack chain diamond settles on BN254 proofs a quantum computer forges
status: confirmed
severity: LOW
justification: "A direct setVerifier setter exists; its single known EOA governor can replace the verifier at will."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x32400046d061e27823c2a8a77172740a1b000324"
  name: "DiamondProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x32400046d061e27823c2a8a77172740a1b000324#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Call setVerifier to point the diamond at a hash-based proof verifier."
evidence_level: bytecode
checks:
- id: verifier
  call: "0x32400046d061e27823c2a8a77172740a1b000324"
  fn: "getVerifier()(address)"
  is: "0xcf0b94b491ac70c382469bed76e13988e07d977e"
  says: the diamond checks batch proofs with this verifier
  for: [what, evidence-1]
- id: pairing
  bytecode: "0xcf0b94b491ac70c382469bed76e13988e07d977e"
  has: "60085afa"
  says: the verifier calls the BN254 pairing precompile
  for: [what]
- id: governor
  call: "0x32400046d061e27823c2a8a77172740a1b000324"
  fn: "getGovernor()(address)"
  is: "0xc301f8b2a2c08958e6e7a286ab49a986c1f7ef6a"
  says: the governor, who can upgrade facets and the verifier
  for: [notes, action, upgradeable]
- id: governor-eoa
  code: "0xc301f8b2a2c08958e6e7a286ab49a986c1f7ef6a"
  is: empty
  says: the governor is a plain account, not a contract or multisig
  for: [justification, action]
- id: setverifier-facet
  call: "0x32400046d061e27823c2a8a77172740a1b000324"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x5437988d"]
  is: "0xb3C6e114D2824D1E04F255a0FA48540bC6Dc5e71"
  says: a facet implements the setVerifier selector
  for: [what, justification, action]
- id: setverifier-src
  source: "0xb3c6e114d2824d1e04f255a0fa48540bc6dc5e71"
  file: Governance.sol
  line: 96
  has: "function setVerifier(Verifier _newVerifier) external onlyGovernor {"
  says: the governor can swap the verifier directly, with no diamondCut
  for: [what, justification, action]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This early zkSync / ZK Stack diamond accepts L2 batches once a SNARK over BN254 verifies, and pays withdrawals
proven against executed batches that other users do not own. With the setup's trapdoor a quantum computer proves
a false batch.

## Evidence

- The [diamond](https://etherscan.io/address/0x32400046d061e27823c2a8a77172740a1b000324) names its [verifier](https://etherscan.io/address/0xcf0b94b491ac70c382469bed76e13988e07d977e), which runs the BN254 pairing; its governor can replace it.

## Reviewer notes

### Mechanism

Diamond facets (Executor, Getters, Mailbox, Governance) commit, prove and execute batches; the Executor checks
the proof with the verifier from getVerifier, a BN254 PLONK or Groth16 verifier. A forged proof lets an attacker
execute a batch whose withdrawals pay out funds the batch's real state does not back, taking other users' bridged
funds: funds-loss. The Governance facet's setVerifier (onlyGovernor) swaps the verifier directly, with no
diamondCut needed. zkSync Era's own diamond 0x3240...0324 has cards for its verifiers; this is another deployment.
The governor is a plain account (no code), so one known key, not a multisig or timelock, can call that setter.

### Checks

- Block 26,588,000: getVerifier, getGovernor, the governor's own code, facetAddress for the setVerifier selector,
  the pairing marker in the verifier's code; the scaffold's header facts.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: rated for #666 by CPerezz:01a257f1; the governor is a plain EOA (no multisig, no timelock), so one
  known key can replace the verifier: LOW. Holds 0 ETH.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; a facet exposes setVerifier (onlyGovernor) directly, a
  setting rather than an upgrade (AGENTS.md LOW: "one known operator changes a setting"), confirming LOW; dropped
  the value-based phrasing (value never sets a rating) and corrected impact to funds-loss.
