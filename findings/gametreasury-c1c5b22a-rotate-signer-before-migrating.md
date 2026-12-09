---
id: gametreasury-c1c5b22a-rotate-signer-before-migrating
format: 2
title: 'GameTreasury: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1c5b22a022440961aad355842743803d64d7560'
  name: GameTreasury
  code: verified
  code_url: https://etherscan.io/address/0xc1c5b22a022440961aad355842743803d64d7560#code
  copies: 2
  family: 962710d597edc5e0ba3fae15ac50581d
  upgradeable: 'no'
  admin: '0x8e501b1ca119840d2b8a66fdcebcd7be4aa0cabe'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with rotateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc1c5b22a022440961aad355842743803d64d7560'
  file: src/GameTreasury.sol
  line: 85
  has: if (ECDSA.recover(digest, sig) != signer) revert BadSignature();
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc1c5b22a022440961aad355842743803d64d7560'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc1c5b22a022440961aad355842743803d64d7560'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc1c5b22a022440961aad355842743803d64d7560'
  file: src/GameTreasury.sol
  line: 98
  has: function rotateSigner
  says: rotateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc1c5b22a022440961aad355842743803d64d7560'
  fn: signer()(address)
  is: '0x8bb5b78380d0a79947657f96585edead28f20b0b'
  says: The signer it keeps in storage is 0x8bb5b78380d0a79947657f96585edead28f20b0b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8bb5b78380d0a79947657f96585edead28f20b0b'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw (src/GameTreasury.sol:85) checks ECDSA.recover against the stored signer with no 1271 path; rotateSigner (line 98) replaces it; the signer has no code and the owner is a live key."
  claims: "b8b2c74d4ccdc60a5192d1e1eb14f11a42ca05f6da44d6f5fb2ef2032e41db8d"
related: []
---

## What happens

GameTreasury accepts a call to withdraw only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. rotateSigner changes the signer.

## Evidence

- [withdraw](https://etherscan.io/address/0xc1c5b22a022440961aad355842743803d64d7560#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [rotateSigner](https://etherscan.io/address/0xc1c5b22a022440961aad355842743803d64d7560#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8bb5…0b0b](https://etherscan.io/address/0x8bb5b78380d0a79947657f96585edead28f20b0b), an account without code.

## Reviewer notes

### Mechanism

withdraw (src/GameTreasury.sol, line 77) recovers a signer on line 85 and tests it on line 85 against the signer it keeps in storage (signer() returns 0x8bb5b78380d0a79947657f96585edead28f20b0b). Neither isValidSignature selector is in the code, so that account is never asked. rotateSigner (src/GameTreasury.sol, line 98) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
