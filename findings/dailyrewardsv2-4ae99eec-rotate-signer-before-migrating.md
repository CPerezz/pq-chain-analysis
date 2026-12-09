---
id: dailyrewardsv2-4ae99eec-rotate-signer-before-migrating
format: 2
title: 'DailyRewardsV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ae99eec4c66fb3f5117a657b73ef1ef04ae9960'
  name: DailyRewardsV2
  code: verified
  code_url: https://etherscan.io/address/0x4ae99eec4c66fb3f5117a657b73ef1ef04ae9960#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf68da68c7894b62aaa893d49f3b119177c98de69'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setBackendSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4ae99eec4c66fb3f5117a657b73ef1ef04ae9960'
  file: contracts/DailyRewardsV2.sol
  line: 221
  has: .recover(signature);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4ae99eec4c66fb3f5117a657b73ef1ef04ae9960'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4ae99eec4c66fb3f5117a657b73ef1ef04ae9960'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4ae99eec4c66fb3f5117a657b73ef1ef04ae9960'
  file: contracts/DailyRewardsV2.sol
  line: 223
  has: if (signer != backendSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4ae99eec4c66fb3f5117a657b73ef1ef04ae9960'
  file: contracts/DailyRewardsV2.sol
  line: 454
  has: function setBackendSigner
  says: setBackendSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4ae99eec4c66fb3f5117a657b73ef1ef04ae9960'
  fn: backendSigner()(address)
  is: '0xa9547a63d0b493dc258ce6fb9ce5c408babe8d6d'
  says: The signer it keeps in storage is 0xa9547a63d0b493dc258ce6fb9ce5c408babe8d6d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa9547a63d0b493dc258ce6fb9ce5c408babe8d6d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (line 221-223) checks ECDSA recovery against stored backendSigner with no 1271 path; owner-only setBackendSigner (454) rotates it; signer 0xa954\u20268d6d has no code at the block."
  claims: "74d5b50868f6fc9f0ab5387e618f97f5aae7db1ac61197e89fd784f98cdb0f29"
related: []
---

## What happens

DailyRewardsV2 accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setBackendSigner changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0x4ae99eec4c66fb3f5117a657b73ef1ef04ae9960#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setBackendSigner](https://etherscan.io/address/0x4ae99eec4c66fb3f5117a657b73ef1ef04ae9960#code) changes the signer; only the owner can call it.
- The signer at the block is [0xa954…8d6d](https://etherscan.io/address/0xa9547a63d0b493dc258ce6fb9ce5c408babe8d6d), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/DailyRewardsV2.sol, line 187) recovers a signer on line 221 and tests it on line 223 against the signer it keeps in storage (backendSigner() returns 0xa9547a63d0b493dc258ce6fb9ce5c408babe8d6d). Neither isValidSignature selector is in the code, so that account is never asked. setBackendSigner (contracts/DailyRewardsV2.sol, line 454) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
