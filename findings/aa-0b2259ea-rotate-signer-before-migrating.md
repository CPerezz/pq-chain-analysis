---
id: aa-0b2259ea-rotate-signer-before-migrating
format: 2
title: 'AA: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  name: AA
  code: verified
  code_url: https://etherscan.io/address/0x0b2259ea460c64c8b192a3d65f2b3304c7822edc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf61577e39151dc72ae2c4581bedb0f394c662a7f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWalletSignature before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  file: contracts/AA.sol
  line: 186
  has: return (__walletSignature == address(ecrecover(senderHash, v, r, s)));
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0b2259ea460c64c8b192a3d65f2b3304c7822edc'
  file: contracts/AA.sol
  line: 222
  has: function setWalletSignature
  says: setWalletSignature changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (AA.sol:186) accepts only the stored __walletSignature via ecrecover, with no 1271 selector in the code; owner-only setWalletSignature (AA.sol:222) rotates it, and the owner is a live key."
  claims: "e7e316a161540e896e1803ead061a5861bd9ccfd83ef301faa761636ba8c2bcc"
related: []
---

## What happens

AA checks an ECDSA signature in verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setWalletSignature changes the signer.

## Evidence

- [verify](https://etherscan.io/address/0x0b2259ea460c64c8b192a3d65f2b3304c7822edc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWalletSignature](https://etherscan.io/address/0x0b2259ea460c64c8b192a3d65f2b3304c7822edc#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

verify (contracts/AA.sol, line 178) recovers a signer on line 186 and tests it on line 186 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWalletSignature (contracts/AA.sol, line 222) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
