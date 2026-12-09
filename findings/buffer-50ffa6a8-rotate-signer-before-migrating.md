---
id: buffer-50ffa6a8-rotate-signer-before-migrating
format: 2
title: 'Buffer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50ffa6a89f7624aded16155030883ba70d61836e'
  name: Buffer
  code: verified
  code_url: https://etherscan.io/address/0x5902462df7adaa4df871cf897589178b7e0b2210#code
  proxy_of: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  copies: 3
  family: 0827d4fe0e2c8329e6d74feb9a1e86ab
  admin: '0x2d9dbe61c44f5d0e49e8065cf671998882ff4afc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  file: src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol
  line: 346
  has: address recovered = hashed.toEthSignedMessageHash().recover(signature);
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  file: src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol
  line: 347
  has: require(recovered == signer, "invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  file: src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol
  line: 131
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x50ffa6a89f7624aded16155030883ba70d61836e'
  fn: signer()(address)
  is: '0xb15dfb31a96b94ec150a237bfc3d464affe774f7'
  says: The signer it keeps in storage is 0xb15dfb31a96b94ec150a237bfc3d464affe774f7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb15dfb31a96b94ec150a237bfc3d464affe774f7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSignature (Buffer.sol:346-347) accepts only the stored signer, with no ERC-1271 path; setSigner (line 131) is owner-only and the owner is a live 7702-delegated account."
  claims: "e28f33549be4982274ef2a1b0f80e90fc52330df240900e4c8dab4e2dae7c98e"
related: []
---

## What happens

Buffer checks an ECDSA signature in validateSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [validateSignature](https://etherscan.io/address/0x5902462df7adaa4df871cf897589178b7e0b2210#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x5902462df7adaa4df871cf897589178b7e0b2210#code) changes the signer; only the owner can call it.
- The signer at the block is [0xb15d…74f7](https://etherscan.io/address/0xb15dfb31a96b94ec150a237bfc3d464affe774f7), an account without code.

## Reviewer notes

### Mechanism

validateSignature (src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol, line 340) recovers a signer on line 346 and tests it on line 347 against the signer it keeps in storage (signer() returns 0xb15dfb31a96b94ec150a237bfc3d464affe774f7). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol, line 131) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
