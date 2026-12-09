---
id: diamondproxy-324000e0-batch-proof
format: 2
title: Early ZK Stack chain diamond settles on BN254 proofs a quantum computer forges
status: confirmed
severity: LOW
justification: "A direct setVerifier setter exists; its 4-of-7 Gnosis Safe governor can replace the verifier at will."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x324000e0c256b806548b307af600afff3d000324"
  name: "DiamondProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x324000e0c256b806548b307af600afff3d000324#code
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
  call: "0x324000e0c256b806548b307af600afff3d000324"
  fn: "getVerifier()(address)"
  is: "0xccef0daf4727cc36171dc90a7efdef87a88a70ba"
  says: the diamond checks batch proofs with this verifier
  for: [what, evidence-1]
- id: pairing
  bytecode: "0xccef0daf4727cc36171dc90a7efdef87a88a70ba"
  has: "60085afa"
  says: the verifier calls the BN254 pairing precompile
  for: [what]
- id: governor
  call: "0x324000e0c256b806548b307af600afff3d000324"
  fn: "getGovernor()(address)"
  is: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  says: the governor, who can upgrade facets and the verifier
  for: [notes, action, upgradeable]
- id: safe-owners
  call: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  fn: "getOwners()(address[])"
  is: ["0xEE7d66B84175cc423900595d1807A0371D66dE46", "0x3F0009D00cc78979d00Eb635490F23E8d6aCc481", "0xC9A814A4dFE108A4d2b0C01abb4c196Ed7FB3D83", "0x3068415e0F857A5eEd03302A1F7E44f67468d2Bc", "0xFAdb20191Ab38362C50f52909817B74214CA79AE", "0xAf0B2B58289857e9A6Cf91Fd30410dDcad9D9B28", "0x7408A268e5E6e8F08917c5b71015F4B9044970C7"]
  says: the governor is a 7-owner Gnosis Safe
  for: [justification, action]
- id: safe-threshold
  call: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  fn: "getThreshold()(uint256)"
  is: 4
  says: the Safe needs 4 of its 7 owners to act
  for: [justification, action]
- id: setverifier-facet
  call: "0x324000e0c256b806548b307af600afff3d000324"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x5437988d"]
  is: "0x2765Bb092DFD1AEe58c068407e643a380C8eC202"
  says: a facet implements the setVerifier selector
  for: [what, justification, action]
- id: setverifier-src
  source: "0x2765bb092dfd1aee58c068407e643a380c8ec202"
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

- The [diamond](https://etherscan.io/address/0x324000e0c256b806548b307af600afff3d000324) names its [verifier](https://etherscan.io/address/0xccef0daf4727cc36171dc90a7efdef87a88a70ba), which runs the BN254 pairing; its governor can replace it.

## Reviewer notes

### Mechanism

Diamond facets (Executor, Getters, Mailbox, Governance) commit, prove and execute batches; the Executor checks
the proof with the verifier from getVerifier, a BN254 PLONK or Groth16 verifier. A forged proof lets an attacker
execute a batch whose withdrawals pay out funds the batch's real state does not back, taking other users' bridged
funds: funds-loss. The Governance facet's setVerifier (onlyGovernor) swaps the verifier directly, with no
diamondCut needed. zkSync Era's own diamond 0x3240...0324 has cards for its verifiers; this is another deployment.
The governor is a Gnosis Safe with 7 owners and a 4-of-7 threshold, which calls that setter directly.

### Checks

- Block 26,588,000: getVerifier, getGovernor, getOwners, getThreshold, facetAddress for the setVerifier selector,
  the pairing marker in the verifier's code; the scaffold's header facts.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: rated for #666 by CPerezz:01a257f1; the governor is a 4-of-7 Gnosis Safe, several parties must act
  together to replace the verifier: MEDIUM. Holds 0 ETH.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; a facet exposes setVerifier (onlyGovernor) directly, a
  setting rather than an upgrade (AGENTS.md LOW: "one known operator changes a setting"; Scroll precedent: a Safe
  registering a verifier by a setting is LOW regardless of multisig size), re-rated LOW; dropped the value-based
  phrasing (value never sets a rating) and corrected impact to funds-loss.
