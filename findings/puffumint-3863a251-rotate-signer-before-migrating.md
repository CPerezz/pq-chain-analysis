---
id: puffumint-3863a251-rotate-signer-before-migrating
format: 2
title: 'PuffuMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  name: PuffuMint
  code: verified
  code_url: https://etherscan.io/address/0x3863a251ffc8b744b1a834dda124865afcd9aede#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc945afab256de39df42143262aa9c4b91dc3238a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAllowlistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  file: src/PuffuMint.sol
  line: 87
  has: (address recovered, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest, signature);
  says: _verifyAllowlist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  file: src/PuffuMint.sol
  line: 88
  has: return err == ECDSA.RecoverError.NoError && recovered == allowlistSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  file: src/PuffuMint.sol
  line: 138
  has: function setAllowlistSigner
  says: setAllowlistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  fn: allowlistSigner()(address)
  is: '0xa0a4a05f3511d730632815fe8d7281ad96a5c048'
  says: The signer it keeps in storage is 0xa0a4a05f3511d730632815fe8d7281ad96a5c048 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa0a4a05f3511d730632815fe8d7281ad96a5c048'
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyAllowlist checks ECDSA against the stored allowlistSigner (lines 87-88), with no 1271 path; the owner's setAllowlistSigner (line 138) rotates it; the signer has no code."
  claims: "89008b76fd8b5a78aa831c9e757590b83c857fc46279b071618e90d7d31d1d6f"
related: []
---

## What happens

PuffuMint checks an ECDSA signature in _verifyAllowlist and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAllowlistSigner changes the signer.

## Evidence

- [_verifyAllowlist](https://etherscan.io/address/0x3863a251ffc8b744b1a834dda124865afcd9aede#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAllowlistSigner](https://etherscan.io/address/0x3863a251ffc8b744b1a834dda124865afcd9aede#code) changes the signer; only the owner can call it.
- The signer at the block is [0xa0a4…c048](https://etherscan.io/address/0xa0a4a05f3511d730632815fe8d7281ad96a5c048), an account without code.

## Reviewer notes

### Mechanism

_verifyAllowlist (src/PuffuMint.sol, line 85) recovers a signer on line 87 and tests it on line 88 against the signer it keeps in storage (allowlistSigner() returns 0xa0a4a05f3511d730632815fe8d7281ad96a5c048). Neither isValidSignature selector is in the code, so that account is never asked. setAllowlistSigner (src/PuffuMint.sol, line 138) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
