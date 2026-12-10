---
id: lpnregistryv1-2a1d2032-groth16-verifier
format: 2
title: Lagrange LPN registry answers queries on BN254 proofs a quantum computer forges
status: confirmed
severity: MEDIUM
justification: "Query results rest on a forgeable BN254 Groth16 proof; no proxy exists, so a fix needs a new deployment."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x2a1d203251c494e64bfcd6a97f4d093fa6669501"
  name: "LPNRegistryV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2a1d203251c494e64bfcd6a97f4d093fa6669501#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
  last:
impact: funds-loss
action: "Deploy a hash-based query verifier and have any future client use that instead of this one."
evidence_level: source
checks:
- id: respond
  source: "0x2a1d203251c494e64bfcd6a97f4d093fa6669501"
  file: QueryManager.sol
  line: 169
  has: "function respond("
  says: anyone may respond to a query with a proof
  for: [what, evidence-1]
- id: callback
  source: "0x2a1d203251c494e64bfcd6a97f4d093fa6669501"
  file: QueryManager.sol
  line: 179
  has: "ILPNClientV1(query.client).lpnCallback(requestId_, result);"
  says: the result is delivered to the client's callback
  for: [what, evidence-1]
- id: verify
  source: "0x2a1d203251c494e64bfcd6a97f4d093fa6669501"
  file: Groth16VerifierExtension.sol
  line: 143
  has: "this.verifyProof(proofs, inputs);"
  says: the response must carry a Groth16 proof that verifies
  for: [what, evidence-1]
- id: pairing
  source: "0x2a1d203251c494e64bfcd6a97f4d093fa6669501"
  file: Verifier.sol
  line: 606
  has: "success := staticcall(gas(), PRECOMPILE_VERIFY, f, 0x300, f, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what]
- id: owner-live
  call: "0x2a1d203251c494e64bfcd6a97f4d093fa6669501"
  fn: "owner()(address)"
  is: "0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c"
  says: the owner matches the header's admin, a plain key with no code
  for: [justification, notes, action]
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
  note: "tools/verify_card.py, another model, from --prepare: respond (QueryManager 169-179, no caller gate) needs a Groth16 proof (Extension 143, Verifier 606) and calls lpnCallback; no upgrade path in source; node: owner 0x06cd2a24 is an EOA, nonce 225"
  claims: "2bf638aab97cf97eac2cfc4e1c45aa9c632c1be7eb76cb75627ec4390279d821"
related: []
---

## What happens

Lagrange's LPN registry (V1) answers client contracts' storage queries once a Groth16 proof over BN254 of the
result verifies, then calls the client back with it. With the setup's trapdoor a quantum computer proves any
result, and clients act on it.

## Evidence

- In the [verified source](https://etherscan.io/address/0x2a1d203251c494e64bfcd6a97f4d093fa6669501#code), respond checks a Groth16 proof of the query result and passes the result to the client's lpnCallback.

## Reviewer notes

### Mechanism

respond (anyone) loads the pending query, checks the Groth16 proof (pairing precompile 0x08) over the result and
query, and calls the client's lpnCallback. The card lpnregistryv1-f8e0efef (status: confirmed, MEDIUM) covers a
different Lagrange V1 registry with the same mechanism, also found no client holding value. This address was
created at block 22,239,662 (2025-04-10) but sat uninitialized for over a year: its only two transactions ever are
that creation and an `initialize` call at block 26,222,275 (2026-10-18), with zero `respond` calls ever (full
transaction history, 2 items). It is not a proxy; its owner (0x06cd...a0c, nonce 225, a plain key) is live but has
no upgrade path to call, only a fresh deployment replaces it. Respond's only purpose, though, is to let a
registered client act on a storage-proof result it could not otherwise obtain -- the kind of query (a balance, a
membership proof) that a client typically gates value on. A forged result lets an attacker claim whatever such a
client releases on it, so impact is rated by that design, not by today's absent client.

### Checks

- Block 26,588,000: the source lines and calls above; the scaffold's header facts; owner() on the registry.
- No client contract holding value was found for the sibling V1 registry's confirmed card either (same mechanism).
- The registry's complete transaction history (Blockscout, 2 items): creation, then `initialize`; no `respond` ever.

### History

- 2026-12-09: checked for #666 by CPerezz:01a257f1; closed the question (freshly initialized, zero respond calls
  ever, no client found); rated MEDIUM like the sibling card (forgeable, owner can only replace it), confirmed.
- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
