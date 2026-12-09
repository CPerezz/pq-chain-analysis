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
- id: no-withdraw-facet
  call: "0x32400046d061e27823c2a8a77172740a1b000324"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x6c0960f9"]
  is: "0x0000000000000000000000000000000000000000"
  says: no facet pays out a withdrawal directly
  for: [what]
- id: mailbox-facet
  call: "0x32400046d061e27823c2a8a77172740a1b000324"
  fn: "facetAddress(bytes4)(address)"
  args: ["0xe4948f43"]
  is: "0x83d32bd44db2cc039e1b3b15a0eb9ec0b2687000"
  says: a Mailbox facet implements proveL2MessageInclusion
  for: [what, evidence-2]
- id: mailbox-src
  source: "0x83d32bd44db2cc039e1b3b15a0eb9ec0b2687000"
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
  note: "tools/verify_card.py, another model, from --prepare: node: getVerifier 0xcf0b94b4 holds the 0x08 pairing call, an Executor facet is cut in, 0x6c0960f9 has no facet, Mailbox proveL2MessageInclusion (26) is a view; EOA governor's setVerifier (96)"
  claims: "c25ebcbf7842f51dbcbf50728f1b9ed3cfcab20ea1d6a6e45764f2764c0cdedc"
related: []
---

## What happens

This early zkSync / ZK Stack diamond accepts L2 batches once a SNARK over BN254 verifies, then lets anyone prove
an L2 message sat in an executed batch. A forged proof makes that answer true for a message never sent; whatever
trusts it, a bridge if one does, acts on it.

## Evidence

- The [diamond](https://etherscan.io/address/0x32400046d061e27823c2a8a77172740a1b000324) names its [verifier](https://etherscan.io/address/0xcf0b94b491ac70c382469bed76e13988e07d977e), which runs the BN254 pairing; its governor can replace it.
- Its [Mailbox facet](https://etherscan.io/address/0x83d32bD44Db2Cc039e1b3B15A0EB9ec0B2687000#code) only proves that a message sat in an executed batch, open to anyone; no facet here pays out a withdrawal itself.

## Reviewer notes

### Mechanism

Diamond facets (Executor, Getters, Mailbox, Governance) commit, prove and execute batches; the Executor checks
the proof with the verifier from getVerifier, a BN254 PLONK or Groth16 verifier. This deployment carries no
withdrawal-paying facet of its own (facetAddress for finalizeEthWithdrawal's selector returns empty): its Mailbox
facet's proveL2MessageInclusion (line 29, external view, open to anyone) only answers whether an L2 message sat in
a given executed batch; it moves no funds. A forged batch proof lets an attacker get a true answer for a message
that was never actually sent; whatever external contract calls proveL2MessageInclusion and then pays out on that
basis (an L1 bridge, if one trusts this diamond) would release funds it should not: funds-loss for that consumer.
No such bridge was found reading this diamond (no internal or external call to it beyond its own
commit/prove/execute/governance history). The Governance facet's setVerifier (onlyGovernor) swaps the verifier
directly, with no diamondCut needed. zkSync Era's own diamond 0x3240...0324 has cards for its verifiers; this is
another deployment. The governor is a plain account (no code), so one known key, not a multisig or timelock, can
call that setter.

### Checks

- Block 26,588,000: getVerifier, getGovernor, the governor's own code, facetAddress for the setVerifier, the
  withdrawal and proveL2MessageInclusion selectors, the Mailbox source line, the pairing marker in the verifier's
  code; the scaffold's header facts.
- Not found: a bridge calling this diamond -- Blockscout lists no transaction to it beyond its own
  commit/prove/execute batches, a requestL2Transaction and one diamondCut proposal/execution.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: rated for #666 by CPerezz:01a257f1; the governor is a plain EOA (no multisig, no timelock), so one
  known key can replace the verifier: LOW. Holds 0 ETH.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; a facet exposes setVerifier (onlyGovernor) directly, a
  setting rather than an upgrade (AGENTS.md LOW: "one known operator changes a setting"), confirming LOW; dropped
  the value-based phrasing (value never sets a rating) and corrected impact to funds-loss.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1; the model check rejected "pays withdrawals proven against
  executed batches" as false: facetAddress for finalizeEthWithdrawal's selector is empty, and the only consumer-
  facing proof is Mailbox's proveL2MessageInclusion, which pays out nothing by itself. Rewrote What happens and
  Mechanism to say a forged batch lets anyone prove a false L2 message, which a bridge trusting this diamond would
  act on; no such bridge was found reading it. LOW stays (the setVerifier setter), impact stays funds-loss (what a
  trusting consumer would lose, were one to exist).
