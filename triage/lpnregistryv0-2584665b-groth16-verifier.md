---
id: lpnregistryv0-2584665b-groth16-verifier
format: 2
title: Lagrange LPN registry answers queries on BN254 proofs a quantum computer forges
status: candidate
severity:
justification:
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
impact:
action:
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
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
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
query, and calls the client's lpnCallback. The card lpnregistryv1-f8e0efef covers the V1 proxy; this is another
address in use. The owner can change the whitelist and fees, not the verifier key (in code).

### Checks

- Block 26,588,000: the source lines and calls above; the scaffold's header facts.
- Activity from XATU traces, grouped by call type.

### Questions

- Which client contracts receive callbacks, and what do they release on a result? Severity waits on that.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
