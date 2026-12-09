---
id: elepigcrowdsale-4145492a-rotate-signer-before-migrating
format: 2
title: 'ElepigCrowdsale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  name: ElepigCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0x4145492ad5039b802bd7e58098c8d71706a2cd14#code
  copies: 1
  upgradeable: 'no'
  admin: '0x69328c1987a30e565f33b67b93e8f5fb93f8439c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  file: ElepigCrowdsale.sol
  line: 376
  has: return signer == ecrecover(
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  file: ElepigCrowdsale.sol
  line: 341
  has: function transferSigner
  says: transferSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4145492ad5039b802bd7e58098c8d71706a2cd14'
  fn: signer()(address)
  is: '0x066f71beba634ffcae0580b059480c173e506d71'
  says: The signer it keeps in storage is 0x066f71beba634ffcae0580b059480c173e506d71 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x066f71beba634ffcae0580b059480c173e506d71'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidAccessMessage (line 376) checks ecrecover only against stored signer; owner-only transferSigner (341) rotates it; signer 0x066f\u20266d71 has no code; no 1271 selectors."
  claims: "6c9d28d8759534bde04b9e8c871530dfa301fe344c95278e7a7592a67067b918"
related: []
---

## What happens

ElepigCrowdsale checks an ECDSA signature in isValidAccessMessage and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. transferSigner changes the signer.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x4145492ad5039b802bd7e58098c8d71706a2cd14#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [transferSigner](https://etherscan.io/address/0x4145492ad5039b802bd7e58098c8d71706a2cd14#code) changes the signer; only the owner can call it.
- The signer at the block is [0x066f…6d71](https://etherscan.io/address/0x066f71beba634ffcae0580b059480c173e506d71), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (ElepigCrowdsale.sol, line 368) recovers a signer on line 376 and tests it on line 376 against the signer it keeps in storage (signer() returns 0x066f71beba634ffcae0580b059480c173e506d71). Neither isValidSignature selector is in the code, so that account is never asked. transferSigner (ElepigCrowdsale.sol, line 341) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
