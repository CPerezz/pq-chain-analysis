---
id: lpnregistryv0-2584665b-groth16-verifier
format: 2
title: Lagrange LPN registry answers queries on BN254 proofs a quantum computer forges
status: confirmed
severity: MEDIUM
justification: "Query results rest on a forgeable BN254 Groth16 proof; the registry's owner can upgrade the proxy to fix it."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x2584665beff871534118aabae781bc267af142f9"
  name: "LPNRegistryV0"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2584665beff871534118aabae781bc267af142f9#code
  proxy_of: "0x76942c2cd2b51757d1beb45eb40053e8ccdfca33"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Upgrade the implementation to a hash-based (STARK/FRI) query proof verifier, or retire the registry."
evidence_level: source
checks:
- id: respond
  source: "0x76942c2cd2b51757d1beb45eb40053e8ccdfca33"
  file: LPNRegistryV0.sol
  line: 185
  has: "function respond("
  says: anyone may respond to a query with a proof
  for: [what, evidence-1]
- id: callback
  source: "0x76942c2cd2b51757d1beb45eb40053e8ccdfca33"
  file: LPNRegistryV0.sol
  line: 200
  has: "ILPNClient(query.clientAddress).lpnCallback(requestId_, results);"
  says: the result is delivered to the client's callback
  for: [what, evidence-1]
- id: verify
  source: "0x76942c2cd2b51757d1beb45eb40053e8ccdfca33"
  file: Groth16VerifierExtensions.sol
  line: 133
  has: "Groth16Verifier.verifyProof(proofs, inputs);"
  says: the response must carry a Groth16 proof that verifies
  for: [what, evidence-1]
- id: pairing
  source: "0x76942c2cd2b51757d1beb45eb40053e8ccdfca33"
  file: Groth16Verifier.sol
  line: 613
  has: "success := staticcall(gas(), PRECOMPILE_VERIFY, f, 0x300, f, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what]
- id: impl-slot
  storage: "0x2584665beff871534118aabae781bc267af142f9"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000076942c2cd2b51757d1beb45eb40053e8ccdfca33"
  says: the EIP-1967 implementation slot names the verified implementation
  for: [notes]
- id: owner
  call: "0x2584665beff871534118aabae781bc267af142f9"
  fn: "owner()(address)"
  is: "0xe7cda508feb53713fb7c69bb891530c924980366"
  says: the registry has no EIP-1967 admin slot set; it is UUPS-style, upgradeable by its owner
  for: [justification, action]
- id: owner-is-proxy
  call: "0xe7cda508feb53713fb7c69bb891530c924980366"
  fn: "masterCopy()(address)"
  is: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  says: the owner is itself a Gnosis Safe proxy (masterCopy points at the shared Safe singleton code)
  for: [justification, action]
- id: safe-nonce
  call: "0xe7cda508feb53713fb7c69bb891530c924980366"
  fn: "nonce()(uint256)"
  is: "27"
  says: the owner Safe has executed 27 transactions, not dead
  for: [justification, action]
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
  note: "tools/verify_card.py, another model, from --prepare: respond (LPNRegistryV0 185-200, no caller gate) needs a Groth16 proof (Extensions 133, pairing 613) and calls lpnCallback; node: Solady ERC1967Factory adminOf(proxy) is the owner Safe"
  claims: "e80ae63dbc921507b5cac3403fbc0c1a8b377e7a3df55ea39586ab60dd26438c"
related: []
---

## What happens

Lagrange's LPN registry (V0) answers client contracts' storage queries once a Groth16 proof over BN254 of the
result verifies, then calls the client back with it. With the setup's trapdoor a quantum computer proves any
result, and clients act on it.

## Evidence

- In the [verified source](https://etherscan.io/address/0x76942c2cd2b51757d1beb45eb40053e8ccdfca33#code), respond checks a Groth16 proof of the query result and passes the result to the client's lpnCallback.

## Reviewer notes

### Mechanism

respond (anyone) loads the pending query, checks the Groth16 proof (pairing precompile 0x08) over the result and
query, and calls the client's lpnCallback. The card lpnregistryv1-f8e0efef (status: confirmed, MEDIUM) covers the
Lagrange V1 proxy with the same mechanism and found no client contract holding value either; this V0 registry has
its own EIP-1967 implementation slot (0x7694...ca33, matches proxy_of) but no admin slot -- it is upgraded by its
owner (0xe7cd...0366), itself a Gnosis Safe proxy (masterCopy 0x4167...461a, the shared Safe singleton code) that
has executed 27 transactions. The owner can
change the whitelist and fees, not the verifier key (in code), but can upgrade the whole implementation. No client
contract holding value was found at the block (own check, matching the sibling card); respond's only purpose,
though, is to let a registered client act on a storage-proof result it could not otherwise obtain -- the kind of
query (a balance, a membership proof) that a client typically gates value on. A forged result lets an attacker
claim whatever such a client releases on it, so impact is rated by that design, not by today's absent client.

### Checks

- Block 26,588,000: the source lines and calls above; the scaffold's header facts; the owner/admin chain above.
- No client contract holding value was found for the sibling V1 registry's confirmed card either (same mechanism).
- Activity from XATU traces, grouped by call type: last respond call block 20,721,195 (2024-09-10).


### History

- 2026-12-09: checked for #666 by CPerezz:01a257f1; closed the question (no client was found, matching the sibling
  V1 card's own finding); rated MEDIUM like that sibling (forgeable, owner/Safe can upgrade), status confirmed.
- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
