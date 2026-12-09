---
id: devconmintablestd-7db4de78-attestation-key
format: 2
title: Devcon ticket NFT mints on attestor keys a quantum computer could forge
status: confirmed
severity: LOW
justification: A forged attestation mints a souvenir ticket NFT; nothing is taken, and the owner can replace the keys.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7db4de78e6b9a98752b56959611e4cfda52269d2"
  name: "DevconMintableSTD"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7db4de78e6b9a98752b56959611e4cfda52269d2#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xff3efd475907f5c6dc173fe42c2dd3a58ef740bf"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: liveness
action: "Replace the ECDSA attestation with a post-quantum signature if these NFTs are ever relied on for access or value."
evidence_level: source
checks:
- id: mint
  source: "0x7db4de78e6b9a98752b56959611e4cfda52269d2"
  file: DevconMintableSTD.sol
  line: 69
  has: "function mintUsingAttestation(bytes memory attestation) public returns (uint256 tokenId) {"
  says: anyone may mint a ticket NFT with an attestation
  for: [what, evidence-1]
- id: check
  source: "0x7db4de78e6b9a98752b56959611e4cfda52269d2"
  file: DevconMintableSTD.sol
  line: 78
  has: "require(subject != address(0) && tokenId != 0 && timeStampValid && compareStrings(conferenceBytes, conferenceID), \"Attestation not valid\");"
  says: the attestation must check out for this conference
  for: [what]
- id: keys
  source: "0x7db4de78e6b9a98752b56959611e4cfda52269d2"
  file: DevconMintableSTD.sol
  line: 47
  has: "function updateAttestationKeys(address newattestorKey, address newIssuerKey) public onlyOwner {"
  says: the owner can replace the attestor and issuer keys
  for: [justification, action]
- id: keys-match
  source: "0x7db4de78e6b9a98752b56959611e4cfda52269d2"
  file: VerifyAttestation.sol
  line: 95
  has: "if (recoveredAttestor != attestor || recoveredIssuer != ticketIssuer || !attestationValid)"
  says: the attestor and the ticket issuer are recovered from ECDSA signatures and must match the stored keys
  for: [what, evidence-1]
- id: ecrecover
  source: "0x7db4de78e6b9a98752b56959611e4cfda52269d2"
  file: VerifyAttestation.sol
  line: 408
  has: "return ecrecover(keccak256(prehash), v, r, s);"
  says: recovery is ecrecover
  for: [what]
- id: ecmul
  source: "0x7db4de78e6b9a98752b56959611e4cfda52269d2"
  file: VerifyAttestation.sol
  line: 438
  has: "success := staticcall (not(0), 0x07, i, 0x60, retP, 0x40)"
  says: the equality proof uses BN254 multiplication
  for: [notes]
- id: name
  call: "0x7db4de78e6b9a98752b56959611e4cfda52269d2"
  fn: "name()(string)"
  is: "Devconnect 2022 Co-Work Ticket Stub"
  says: "the token names a conference that already took place in 2022, years before this card's block"
  for: [what, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: mintUsingAttestation (DevconMintableSTD.sol 69-81) mints once ecrecover'd attestor and issuer match the stored keys (VerifyAttestation 95, 408); keys set at slots 17-18"
  claims: "8438bda4558ea4c698ae29403519b248710c3f4ad243f964a453b3da8cd2e62d"
related: []
---

## What happens

This Devcon ticket NFT mints to anyone holding an attestation that the attestor's and the ticket issuer's ECDSA
keys signed, with a Pedersen-style equality proof over BN254. A quantum computer recovers those keys and mints any
ticket; the NFT holds no value of its own.

## Evidence

- In the [verified source](https://etherscan.io/address/0x7db4de78e6b9a98752b56959611e4cfda52269d2#code), mintUsingAttestation mints once the recovered attestor and issuer match the stored keys.

## Reviewer notes

### Mechanism

mintUsingAttestation (DevconMintableSTD.sol 69-81) calls verifyTicketAttestation, which recovers the attestor and
issuer with ecrecover and checks a commitment equality proof with BN254 ecMul and ecAdd, then mints the ticket id to
the subject. The owner can change both keys. The token's own name records a conference held in 2022, years before
this card's block; no other contract was found that reads ownership of this collection to grant access or value.
Rated LOW: an auxiliary feature through which nothing can be taken.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- name() called directly at the block.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: checked for #666 by CPerezz:01a257f1; settled the open question: the token's own name dates the
  conference it represents to 2022; no other on-chain contract reads ownership of this collection to grant access
  or value, so forging the attestation keys mints a collectible with no further consequence. impact: liveness.
  Severity kept at LOW.
