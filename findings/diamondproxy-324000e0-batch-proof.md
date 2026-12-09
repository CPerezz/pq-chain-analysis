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
- id: no-withdraw-facet
  call: "0x324000e0c256b806548b307af600afff3d000324"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x6c0960f9"]
  is: "0x0000000000000000000000000000000000000000"
  says: no facet pays out a withdrawal directly
  for: [what]
- id: mailbox-facet
  call: "0x324000e0c256b806548b307af600afff3d000324"
  fn: "facetAddress(bytes4)(address)"
  args: ["0xe4948f43"]
  is: "0x4cead04841f444c9df49fbf8120be8a3f7057758"
  says: a Mailbox facet implements proveL2MessageInclusion
  for: [what, evidence-2]
- id: mailbox-src
  source: "0x4cead04841f444c9df49fbf8120be8a3f7057758"
  file: Mailbox.sol
  line: 26
  has: "function proveL2MessageInclusion("
  says: that function only proves an L2 message sat in an executed batch, and pays out nothing itself
  for: [what, evidence-2]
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
  note: "tools/verify_card.py, another model, from --prepare: node: getVerifier 0xccef0daf holds the 0x08 pairing call, an Executor facet is cut in, 0x6c0960f9 has no facet, Mailbox proveL2MessageInclusion (26) is a view; 4-of-7 Safe's setVerifier (96)"
  claims: "fb1cc4973f17cda596baefa938abe9d6ecd893aee7fbdc186e4240b245188720"
related: []
---

## What happens

This early zkSync / ZK Stack diamond accepts L2 batches once a SNARK over BN254 verifies, then lets anyone prove
an L2 message sat in an executed batch. A forged proof makes that answer true for a message never sent; whatever
trusts it, a bridge if one does, acts on it.

## Evidence

- The [diamond](https://etherscan.io/address/0x324000e0c256b806548b307af600afff3d000324) names its [verifier](https://etherscan.io/address/0xccef0daf4727cc36171dc90a7efdef87a88a70ba), which runs the BN254 pairing; its governor can replace it.
- Its [Mailbox facet](https://etherscan.io/address/0x4cead04841f444c9df49fbf8120be8a3f7057758#code) only proves that a message sat in an executed batch, open to anyone; no facet here pays out a withdrawal itself.

## Reviewer notes

### Mechanism

Diamond facets (Executor, Getters, Mailbox, Governance) commit, prove and execute batches; the Executor checks
the proof with the verifier from getVerifier, a BN254 PLONK or Groth16 verifier. This deployment has no
withdrawal-paying facet (facetAddress for finalizeEthWithdrawal's selector is empty): its Mailbox facet's
proveL2MessageInclusion (line 26, external view, open to anyone) only answers whether an L2 message sat in a
given executed batch; it moves no funds. A forged batch proof lets an attacker get a true answer for a message
that was never sent; an L1 bridge that trusts this diamond and pays on that basis would release funds it should
not: funds-loss for that consumer. No such bridge was found reading this diamond. The Governance facet's
setVerifier (onlyGovernor) swaps the verifier directly, with no diamondCut needed. zkSync Era's own diamond
0x3240...0324 has cards for its verifiers; this is another deployment. The governor is a Gnosis Safe with 7
owners and a 4-of-7 threshold, which calls that setter directly.

### Checks

- Block 26,588,000: getVerifier, getGovernor, getOwners, getThreshold, facetAddress for the setVerifier, the
  withdrawal and proveL2MessageInclusion selectors, the Mailbox source line, the pairing marker in the verifier's
  code; the scaffold's header facts.
- Not found: a bridge calling this diamond -- Blockscout lists no transaction to it beyond its own
  commit/prove/execute batches, requestL2Transaction calls and one diamondCut proposal/execution.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: rated for #666 by CPerezz:01a257f1; the governor is a 4-of-7 Gnosis Safe, several parties must act
  together to replace the verifier: MEDIUM. Holds 0 ETH.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; a facet exposes setVerifier (onlyGovernor) directly, a
  setting rather than an upgrade (AGENTS.md LOW: "one known operator changes a setting"; Scroll precedent: a Safe
  registering a verifier by a setting is LOW regardless of multisig size), re-rated LOW; dropped the value-based
  phrasing (value never sets a rating) and corrected impact to funds-loss.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; the model check rejected "pays withdrawals proven against
  executed batches" as false: finalizeEthWithdrawal's selector has no facet, and the only consumer-facing proof
  is Mailbox's proveL2MessageInclusion, which pays nothing itself. Rewrote What happens/Mechanism to say a forged
  batch lets anyone prove a false L2 message, which a bridge trusting this diamond would act on; no such bridge
  was found reading it. LOW stays (the setVerifier setter), impact stays funds-loss (what a trusting consumer
  would lose, were one to exist).
