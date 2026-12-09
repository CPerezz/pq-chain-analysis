---
id: supraoraclepull-2fa6dbfe-dora-price-proof
format: 2
title: Supra's pull oracle delivers a price batch once a BN254 BLS signature verifies
status: candidate
severity: LOW
justification: A recovered committee key forges any batch the pull returns; its owner, one account, can repoint or upgrade it.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x2fa6dbfe4291136cf272e1a3294362b6651e8517"
  name: "SupraOraclePull"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2fa6dbfe4291136cf272e1a3294362b6651e8517#code
  proxy_of: "0xdee317b28dcce292859bd82f517de2037cc46b98"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa0c750cfdfd142c50cdacb9e430173f53b4eb3d5"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last: 2025-12-04
impact: funds-loss
action: Point the pull at a post-quantum verifier, or upgrade it, before a mainnet contract relies on its prices.
evidence_level: source
primitive: bn254
checks:
- id: root-check
  source: "0xdee317b28dcce292859bd82f517de2037cc46b98"
  file: src/SupraOraclePull_V2.sol
  lines: [126, 126]
  has: "requireRootVerified(oracle.data[i].root, oracle.data[i].sigs, oracle.data[i].committee_id);"
  says: verifyOracleProof checks each batch's Merkle root before trusting any price in it
  for: [what, evidence-1]
- id: require-root
  source: "0xdee317b28dcce292859bd82f517de2037cc46b98"
  file: src/SupraOraclePull_V2.sol
  lines: [469, 476]
  has: "abi.encodeCall(ISupraSValueFeedVerifier.requireHashVerified_V2, (root, sigs, committee_id))"
  says: the root check is a staticcall into the verifier, reverting the whole call if it fails
  for: [what, evidence-1]
- id: write
  source: "0xdee317b28dcce292859bd82f517de2037cc46b98"
  file: src/SupraOraclePull_V2.sol
  lines: [381, 386]
  has: "supraSValueFeedStorage.restrictedSetSupraStorage(_pair, bytes32(r));"
  says: a verified batch's prices are written to Supra's storage and returned to the caller
  for: [what, evidence-1]
- id: verifier
  call: "0x2fa6dbfe4291136cf272e1a3294362b6651e8517"
  fn: checkSupraSValueVerifier()(address)
  is: "0x658408aa8ad72c4b553eba82ea74d99c651ea16b"
  says: the pull's verifier, a BN254 BLS check (see the verifier's own finding)
  for: [what, evidence-1]
- id: upgrade
  source: "0xdee317b28dcce292859bd82f517de2037cc46b98"
  file: src/SupraOraclePull_V2.sol
  line: 106
  has: "function _authorizeUpgrade(address newImplementation) internal virtual override onlyOwner {}"
  says: the owner can upgrade the pull
  for: [justification, action]
- id: repoint
  source: "0xdee317b28dcce292859bd82f517de2037cc46b98"
  file: src/SupraOraclePull_V2.sol
  line: 456
  has: "function updateSupraSValueVerifier(ISupraSValueFeedVerifier supraSvalueVerifier) external onlyOwner {"
  says: the owner can point the pull at a new verifier without an upgrade
  for: [justification, action, evidence-2]
- id: owner
  call: "0x2fa6dbfe4291136cf272e1a3294362b6651e8517"
  fn: owner()(address)
  is: "0xa0c750cfdfd142c50cdacb9e430173f53b4eb3d5"
  says: the pull's owner
  for: [admin, justification, evidence-2]
- id: owner-eoa
  code: "0xa0c750cfdfd142c50cdacb9e430173f53b4eb3d5"
  is: empty
  says: the owner is one account without code
  for: [justification, notes]
- id: last-call
  tx: "0xa34a967afed8a6a3f7801ebbf515a79f6abd8f2024b27109e83d6b538231f6dd"
  to: "0x2fa6dbfe4291136cf272e1a3294362b6651e8517"
  ok: true
  says: the pull's most recent call, verifyOracleProof, succeeded
  for: [notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: [suprasvaluefeedverifier-658408aa-dora-committee-bls]
---

## What happens

Anyone can push a Supra price batch here; it stores the prices only after a BN254 BLS signature over the batch's
root verifies against a stored committee key. A quantum computer recovers that key and signs any prices, which this
contract then stores and hands to its caller as verified.

## Evidence

- In the [verified source](https://etherscan.io/address/0xdee317b28dcce292859bd82f517de2037cc46b98#code),
  verifyOracleProof calls requireRootVerified, which reverts the whole call if the
  [verifier](https://etherscan.io/address/0x658408aa8ad72c4b553eba82ea74d99c651ea16b#code)'s BN254 check fails.
- The [owner](https://etherscan.io/address/0xa0c750cfdfd142c50cdacb9e430173f53b4eb3d5) can point this contract at a
  new verifier (updateSupraSValueVerifier) without an upgrade.

## Reviewer notes

### Mechanism

verifyOracleProof and verifyOracleProofV2 (SupraOraclePull_V2.sol 118-370) loop over each submitted root, skip a root
already in merkleSet, and otherwise call requireRootVerified (469), a staticcall into the verifier's
requireHashVerified_V2; a failing call reverts (DataNotVerified, 474). Each cluster's leaves are then checked against
the root (verifyMultileafMerkleProof, 390) and each pair's price is written through packData (151, 381-386,
restrictedSetSupraStorage) into Supra's storage and returned in the function's result. The verifier's own finding
(suprasvaluefeedverifier-658408aa) covers the BLS check itself; a forged root here is accepted the same way a genuine
one is, for any pair and price the attacker chooses. The owner 0xa0c7...b3d5, the same account that owns the
verifier, can repoint it (updateSupraSValueVerifier, 456) or upgrade this contract (UUPS, 106): one known operator,
LOW, matching the verifier's and Supra's dVRF generator's rating.

### Checks

- Block 26,588,000: implementation, owner, the verifier it uses.
- Supra's docs list this address as Ethereum mainnet's pull contract
  (docs.supra.com/oracles/data-feeds/pull-oracle/networks).
- Blockscout: three verifyOracleProof(V2) calls total (2024-08-22, 2025-08-09, 2025-12-04), all sent directly by
  accounts without code and all succeeded; no call in the 90 days to the block.

### Questions

- No mainnet contract calling this pull or reading Supra's storage is known; if one is found, this card's value and
  impact should move to the consumer.

### History

- 2026-12-09: filed by CPerezz:01a257fe from the curve-precompile census (BN254 users).
