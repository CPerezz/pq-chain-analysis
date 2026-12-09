---
id: rasc-a508b9fe-rotate-signer-before-migrating
format: 2
title: 'RASC: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa508b9fef6601190028e369237106ae5b8aabdc6'
  name: RASC
  code: verified
  code_url: https://etherscan.io/address/0xa508b9fef6601190028e369237106ae5b8aabdc6#code
  copies: 2
  family: 944ccbd0a70c21bfb1f76c7b89f072bd
  upgradeable: 'no'
  admin: '0x531a0dd30906366fa738acc2d48e790de54bd33e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setMintingSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa508b9fef6601190028e369237106ae5b8aabdc6'
  file: src/SignedMinting.sol
  line: 41
  has: address _signer = messageHash.recover(signature);
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa508b9fef6601190028e369237106ae5b8aabdc6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa508b9fef6601190028e369237106ae5b8aabdc6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa508b9fef6601190028e369237106ae5b8aabdc6'
  file: src/SignedMinting.sol
  line: 42
  has: return mintingSigner == _signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa508b9fef6601190028e369237106ae5b8aabdc6'
  file: src/RASC.sol
  line: 111
  has: function setMintingSigner
  says: setMintingSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa508b9fef6601190028e369237106ae5b8aabdc6'
  fn: mintingSigner()(address)
  is: '0xea7fa8e8db1505924e8b87fe96e928b9f253eb0b'
  says: The signer it keeps in storage is 0xea7fa8e8db1505924e8b87fe96e928b9f253eb0b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xea7fa8e8db1505924e8b87fe96e928b9f253eb0b'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSignature compares the recovered address only to stored mintingSigner (SignedMinting.sol:41-42); setMintingSigner (RASC.sol:111) replaces it; the signer 0xea7f\u2026eb0b has no code"
  claims: "39e7947ccd55799e2cb1714b5ddc21d19ba553ce1ace6de5fd74f24a12734cde"
related: []
---

## What happens

RASC checks an ECDSA signature in validateSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMintingSigner changes the signer.

## Evidence

- [validateSignature](https://etherscan.io/address/0xa508b9fef6601190028e369237106ae5b8aabdc6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintingSigner](https://etherscan.io/address/0xa508b9fef6601190028e369237106ae5b8aabdc6#code) changes the signer (through _setMintingSigner).
- The signer at the block is [0xea7f…eb0b](https://etherscan.io/address/0xea7fa8e8db1505924e8b87fe96e928b9f253eb0b), an account without code.

## Reviewer notes

### Mechanism

validateSignature (src/SignedMinting.sol, line 33) recovers a signer on line 41 and tests it on line 42 against the signer it keeps in storage (mintingSigner() returns 0xea7fa8e8db1505924e8b87fe96e928b9f253eb0b). Neither isValidSignature selector is in the code, so that account is never asked. _setMintingSigner (src/SignedMinting.sol, line 21) writes it, called by setMintingSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
