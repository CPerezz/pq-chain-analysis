---
id: castersminterl1-b0959f6b-rotate-signer-before-migrating
format: 2
title: 'CastersMinterL1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0959f6beab362d46b5103eac69fc74b74af0c13'
  name: CastersMinterL1
  code: verified
  code_url: https://etherscan.io/address/0xb0959f6beab362d46b5103eac69fc74b74af0c13#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfff73dbf378c8fbf53f630a963c03fb8a00c64f8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb0959f6beab362d46b5103eac69fc74b74af0c13'
  file: src/mainnet/CastersMinterL1.sol
  line: 228
  has: if (ECDSA.recover(hashUpdateVoucher(v), sig) != signer) revert BadSignature();
  says: updateWithVoucher recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb0959f6beab362d46b5103eac69fc74b74af0c13'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb0959f6beab362d46b5103eac69fc74b74af0c13'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb0959f6beab362d46b5103eac69fc74b74af0c13'
  file: src/mainnet/CastersMinterL1.sol
  line: 349
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb0959f6beab362d46b5103eac69fc74b74af0c13'
  fn: signer()(address)
  is: '0xd91d28f7ea507fb95bf19fca75f3239f7aea1396'
  says: The signer it keeps in storage is 0xd91d28f7ea507fb95bf19fca75f3239f7aea1396 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd91d28f7ea507fb95bf19fca75f3239f7aea1396'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: updateWithVoucher (CastersMinterL1.sol:228) checks ECDSA.recover against stored signer, no 1271 selector; onlyOwner setSigner (349) rotates it; signer 0xd91d\u20261396 has no code."
  claims: "b67021a941af148116b969800ed5b83acacc2afcc991fa4ab453d79589a4d05f"
related: []
---

## What happens

CastersMinterL1 accepts a call to updateWithVoucher only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [updateWithVoucher](https://etherscan.io/address/0xb0959f6beab362d46b5103eac69fc74b74af0c13#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xb0959f6beab362d46b5103eac69fc74b74af0c13#code) changes the signer; only the owner can call it.
- The signer at the block is [0xd91d…1396](https://etherscan.io/address/0xd91d28f7ea507fb95bf19fca75f3239f7aea1396), an account without code.

## Reviewer notes

### Mechanism

updateWithVoucher (src/mainnet/CastersMinterL1.sol, line 219) recovers a signer on line 228 and tests it on line 228 against the signer it keeps in storage (signer() returns 0xd91d28f7ea507fb95bf19fca75f3239f7aea1396). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/mainnet/CastersMinterL1.sol, line 349) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
