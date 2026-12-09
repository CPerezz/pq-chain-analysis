---
id: suprasvaluefeedverifier-658408aa-dora-committee-bls
format: 2
title: Supra price reports pass on a BLS committee key a quantum computer can recover
status: candidate
severity: LOW
justification: A recovered committee key forges any price; the owner, one account, can upgrade this verifier or repoint the pull.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x658408aa8ad72c4b553eba82ea74d99c651ea16b"
  name: "SupraSValueFeedVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x658408aa8ad72c4b553eba82ea74d99c651ea16b#code
  proxy_of: "0xb667cb57964ed18a08a301ca4acbdc517e0f76b9"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa0c750cfdfd142c50cdacb9e430173f53b4eb3d5"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the BN254 BLS check with a post-quantum signature or proof, by an upgrade or a new verifier for the pull.
evidence_level: source
primitive: bn254
checks:
- id: pairing
  source: "0xb667cb57964ed18a08a301ca4acbdc517e0f76b9"
  file: src/SupraSValueFeedVerifier.sol
  lines: [323, 335]
  has: "(checkSuccess, callSuccess) = BLS.verifySingle( _signature, committee_public_key[committee_id],"
  says: requireHashVerified_V2 checks the signature against the committee's stored public key
  for: [what, evidence-1]
- id: reverts
  source: "0xb667cb57964ed18a08a301ca4acbdc517e0f76b9"
  file: src/SupraSValueFeedVerifier.sol
  lines: [336, 341]
  has: "if (!checkSuccess) { revert BLSIncorrectInputMessaage(); }"
  says: a signature that does not verify makes the call revert
  for: [what, evidence-1]
- id: precompile
  source: "0xb667cb57964ed18a08a301ca4acbdc517e0f76b9"
  file: src/BLS.sol
  line: 50
  has: "callSuccess := staticcall(precompileGasCost, 8, input, 384, out, 0x20)"
  says: the check is a BN254 pairing (precompile 0x08)
  for: [what, evidence-1]
- id: key-0
  call: "0x658408aa8ad72c4b553eba82ea74d99c651ea16b"
  fn: checkCommitteePublicKey(uint256)(uint256[4])
  args: [0]
  is: [18769719897073803542160842984821337080876324701345678822667783742350638616842, 2914681278079065415298950283468478778613825955913442854791594235989686659775, 3619030677808288104827759159989597304318736229670246566638318937685307611362, 2370079364425263439609224035426971861812486956576021958110986036707009263320]
  says: committee 0's BN254 public key is stored on chain, so a quantum computer can recover its secret
  for: [what]
- id: key-1
  call: "0x658408aa8ad72c4b553eba82ea74d99c651ea16b"
  fn: checkCommitteePublicKey(uint256)(uint256[4])
  args: [1]
  is: [20982769356847847129139684434320757646117886166367193452903155538836038267627, 16830477036931434499162021652676052489863071368119104499721437960169511441141, 13543011747375249836232887852252672200997705160431796125066041058015442076967, 2152694679106683731847750525899669999211345179676526666276289345699187487202]
  says: committee 1 has a stored BN254 public key too
  for: [notes]
- id: push-path
  source: "0xb667cb57964ed18a08a301ca4acbdc517e0f76b9"
  file: src/SupraSValueFeedVerifier.sol
  lines: [237, 238]
  has: "requireVoteVerified(vote, sig);"
  says: processCluster also writes prices after a BLS check, against the single stored key
  for: [notes]
- id: pull-calls
  source: "0xdee317b28dcce292859bd82f517de2037cc46b98"
  file: src/SupraOraclePull_V2.sol
  lines: [470, 475]
  has: "abi.encodeCall(ISupraSValueFeedVerifier.requireHashVerified_V2, (root, sigs, committee_id))"
  says: Supra's pull contract accepts a price root only when this check passes
  for: [what, evidence-2]
- id: pull-points
  call: "0x2fa6dbfe4291136cf272e1a3294362b6651e8517"
  fn: checkSupraSValueVerifier()(address)
  is: "0x658408aa8ad72c4b553eba82ea74d99c651ea16b"
  says: the pull contract uses this verifier
  for: [what, evidence-2]
- id: storage-writer
  call: "0xd02cc7a670047b6b012556a88e275c685d25e0c9"
  fn: supraSValueFeedVerifier()(address)
  is: "0x658408aa8ad72c4b553eba82ea74d99c651ea16b"
  says: Supra's price storage lets this verifier write prices
  for: [notes]
- id: upgrade
  source: "0xb667cb57964ed18a08a301ca4acbdc517e0f76b9"
  file: src/SupraSValueFeedVerifier.sol
  line: 198
  has: "function _authorizeUpgrade(address newImplementation) internal virtual override onlyOwner {}"
  says: the owner can upgrade the verifier
  for: [justification, action, evidence-2]
- id: key-set
  source: "0xb667cb57964ed18a08a301ca4acbdc517e0f76b9"
  file: src/SupraSValueFeedVerifier.sol
  line: 348
  has: "function updatePublicKey(uint256 committee_id, uint256[4] memory _publicKey, bool new_committee) public onlyOwner {"
  says: the owner can replace a committee key, with another BN254 key only
  for: [notes]
- id: repoint
  source: "0xdee317b28dcce292859bd82f517de2037cc46b98"
  file: src/SupraOraclePull_V2.sol
  line: 456
  has: "function updateSupraSValueVerifier(ISupraSValueFeedVerifier supraSvalueVerifier) external onlyOwner {"
  says: the pull's owner can point it at another verifier
  for: [justification, action]
- id: owner
  call: "0x658408aa8ad72c4b553eba82ea74d99c651ea16b"
  fn: owner()(address)
  is: "0xa0c750cfdfd142c50cdacb9e430173f53b4eb3d5"
  says: the verifier's owner
  for: [admin, justification, evidence-2]
- id: pull-owner
  call: "0x2fa6dbfe4291136cf272e1a3294362b6651e8517"
  fn: owner()(address)
  is: "0xa0c750cfdfd142c50cdacb9e430173f53b4eb3d5"
  says: the same account owns the pull contract
  for: [justification, evidence-2]
- id: owner-eoa
  code: "0xa0c750cfdfd142c50cdacb9e430173f53b4eb3d5"
  is: empty
  says: the owner is one account without code
  for: [justification, notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: [supraoraclepull-2fa6dbfe-dora-price-proof]
---

## What happens

Supra's pull oracle accepts a batch of prices only when this verifier finds a BN254 BLS signature, by a stored
committee key, on the batch's Merkle root. A quantum computer recovers that key from its public value and can sign
any prices, which the pull then returns to its caller and stores.

## Evidence

- In the [verified source](https://etherscan.io/address/0xb667cb57964ed18a08a301ca4acbdc517e0f76b9#code),
  requireHashVerified_V2 reverts unless a BN254 pairing with the committee's stored public key passes.
- Supra's [pull contract](https://etherscan.io/address/0x2fa6dbfe4291136cf272e1a3294362b6651e8517#code) uses this
  verifier; one [owner account](https://etherscan.io/address/0xa0c750cfdfd142c50cdacb9e430173f53b4eb3d5) can upgrade both.

## Reviewer notes

### Mechanism

requireHashVerified_V2 (SupraSValueFeedVerifier.sol 315-342) loads committee_public_key[committee_id] and runs
BLS.verifySingle over hashToPoint(domain, root), a pairing at precompile 0x08 (BLS.sol 50). SupraOraclePull 0x2fa6...8517
(implementation 0xdee3...6b98) calls it by staticcall for each new Merkle root (SupraOraclePull_V2.sol 469-476), checks
each price leaf against the root, writes newer rounds to Supra's storage 0xd02c...e0c9 and returns the prices to the
caller. processCluster (237-273) is a second path that writes prices after a BLS check against the single stored key
(checkPublicKey, which equals committee 0's key at the block). Recovering the secret of committee 0 or 1 from the
stored G2 key lets its holder sign any root, so any price for any pair. The owner 0xa0c7...b3d5, one account without
code, owns the verifier and the pull: it can upgrade either (UUPS) or point the pull at another verifier
(updateSupraSValueVerifier); updatePublicKey only takes another BN254 key. One known operator: LOW, as for Supra's
dVRF generator.

### Checks

- Block 26,588,000: implementation, owner, committee keys 0 and 1 (committee 2 is empty), the pull's verifier and the
  storage's writer.
- Supra's docs list the pull 0x2fa6...8517 and the storage 0xd02c...e0c9 as Ethereum mainnet's
  (docs.supra.com/oracles/data-feeds/pull-oracle/networks).
- Blockscout lists only the owner's transactions to this verifier (keys, upgrades) and none to processCluster; the
  pull lists three verifyOracleProof calls, all sent directly by accounts without code. The storage's rounds for
  pairs 0 and 500 are the ones those calls wrote.
- Earlier implementations 0x3e5e89d1 and 0x3849cee8, also flagged by the census, are no longer used by this proxy:
  not affected there.

### Questions

- Does any mainnet contract read Supra's pull or storage? None is known; if one does, rate by what it holds.

### History

- 2026-12-09: filed by CPerezz:01a257fe from the curve-precompile census (BN254 users).
