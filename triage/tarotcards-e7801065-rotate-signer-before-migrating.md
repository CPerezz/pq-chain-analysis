---
id: tarotcards-e7801065-rotate-signer-before-migrating
format: 2
title: "TarotCards claims and authorized mints stop when the quote signer takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the quote signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  name: "TarotCards"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe7801065a91aa8e472dffe893dfb29d2c3d4798a#code
  proxy_of:
  copies: 1
  family: "0x34a06b45f585829d2a4665f37a9c4588d93894776947d303d70363a83f2662ab"
  upgradeable: "no"
  admin: "0x710028a55e9c7170f2ba5b95ddcd73f7a1da9f53"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another quote signer with setQuoteSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: claim-signer
  source: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  file: src/TarotCards.sol
  line: 492
  has: "if (ECDSA.recoverCalldata(digest, signature) != quoteSigner) revert InvalidAuthorization();"
  says: claims and authorized mints require a signature that recovers to the stored quoteSigner
  for: [what, evidence-1]
- id: signer-set
  source: "0xe7801065a91aa8e472dffe893dfb29d2c3d4798a"
  file: src/TarotCards.sol
  lines: [285, 288]
  has: "function setQuoteSigner(address signer) external onlyOwner {"
  says: the owner rotates the quote signer
  for: [justification, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This NFT contract issues cards to users who hold a signature from its stored quote signer: a claim of an issued card, or an owner-driven authorized mint. A quote signer whose account takes real code is no longer recovered, so claims and authorized mints stop until the owner sets another signer; the owner's direct mintTo keeps working.

## Evidence

- [_checkSignature](https://etherscan.io/address/0xe7801065a91aa8e472dffe893dfb29d2c3d4798a#code) requires the signature to recover to the stored quoteSigner; [setQuoteSigner](https://etherscan.io/address/0xe7801065a91aa8e472dffe893dfb29d2c3d4798a#code) is the owner's rotation.

## Reviewer notes

### Mechanism

claim and claimTo check a quote-signer signature over the token id and deadline before minting the claimed card; mintToAuthorized checks a MINT_TYPEHASH signature over the recipient, card ids, authorization id and deadline, and marks the authorization used. Both reach _checkSignature, which requires ECDSA.recoverCalldata(digest, signature) to return the stored quoteSigner. setQuoteSigner (onlyOwner) rotates it. Under EIP-8151 a quote signer whose account has real code is not recovered, so those paths revert InvalidAuthorization until rotation; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 337 of the post-snapshot rows (#465 scan, #527 file, task #535), family `34a06b45`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
