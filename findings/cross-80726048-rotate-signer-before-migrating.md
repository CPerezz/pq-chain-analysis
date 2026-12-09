---
id: cross-80726048-rotate-signer-before-migrating
format: 2
title: 'Cross: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80726048ce4ebffd81bd9b6669c8f756b97e69c7'
  name: Cross
  code: verified
  code_url: https://etherscan.io/address/0x80726048ce4ebffd81bd9b6669c8f756b97e69c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2c5c7dacb422d0fef87248cae158210f6830a7c4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x80726048ce4ebffd81bd9b6669c8f756b97e69c7'
  file: Cross.sol
  line: 947
  has: recoverSigner(hash, sig) == _validator,
  says: crossReceive recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x80726048ce4ebffd81bd9b6669c8f756b97e69c7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x80726048ce4ebffd81bd9b6669c8f756b97e69c7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x80726048ce4ebffd81bd9b6669c8f756b97e69c7'
  file: Cross.sol
  line: 721
  has: function setValidator
  says: setValidator changes the signer
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: crossReceive (Cross.sol:947) accepts only an ecrecover result equal to stored _validator, with no ERC-1271 path; owner-only setValidator (line 721) replaces it, and the owner is a live EOA."
  claims: "98550bfbb109ef268605278ec2ae0592a0fb0b6e5f023155790eb58d188a0654"
related: []
---

## What happens

Cross accepts a call to crossReceive only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setValidator changes the signer.

## Evidence

- [crossReceive](https://etherscan.io/address/0x80726048ce4ebffd81bd9b6669c8f756b97e69c7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidator](https://etherscan.io/address/0x80726048ce4ebffd81bd9b6669c8f756b97e69c7#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

crossReceive (Cross.sol, line 933) recovers a signer on line 947 and tests it on line 947 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setValidator (Cross.sol, line 721) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
