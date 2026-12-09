---
id: minter-b8d621f7-rotate-signer-before-migrating
format: 2
title: 'Minter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8d621f7800b926b8ec314e9dc34d7e9cc7e601e'
  name: Minter
  code: verified
  code_url: https://etherscan.io/address/0xb8d621f7800b926b8ec314e9dc34d7e9cc7e601e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6f6b8eeef7ef7f3bb1e35d83feef0d41476ac0d'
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
  source: '0xb8d621f7800b926b8ec314e9dc34d7e9cc7e601e'
  file: contracts/Minter.sol
  line: 276
  has: return (_recover(_hash(salt, _panda, sender, category), token) ==
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb8d621f7800b926b8ec314e9dc34d7e9cc7e601e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb8d621f7800b926b8ec314e9dc34d7e9cc7e601e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb8d621f7800b926b8ec314e9dc34d7e9cc7e601e'
  file: contracts/Minter.sol
  line: 230
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb8d621f7800b926b8ec314e9dc34d7e9cc7e601e'
  fn: getSigner()(address)
  is: '0xa6f6b8eeef7ef7f3bb1e35d83feef0d41476ac0d'
  says: The signer it keeps in storage is 0xa6f6b8eeef7ef7f3bb1e35d83feef0d41476ac0d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa6f6b8eeef7ef7f3bb1e35d83feef0d41476ac0d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (Minter.sol:276) checks ECDSA recovery against stored _signer, no 1271 selector; owner-only setSigner (line 230); signer 0xa6f6\u2026ac0d has no code and is the live owner."
  claims: "a2f4662924d12bfc25b89f9a8d3aa33feba804eb74f01220b5b736258f6b3b27"
related: []
---

## What happens

Minter checks an ECDSA signature in _verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0xb8d621f7800b926b8ec314e9dc34d7e9cc7e601e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xb8d621f7800b926b8ec314e9dc34d7e9cc7e601e#code) changes the signer; only the owner can call it.
- The signer at the block is [0xa6f6…ac0d](https://etherscan.io/address/0xa6f6b8eeef7ef7f3bb1e35d83feef0d41476ac0d), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/Minter.sol, line 270) recovers a signer on line 276 and tests it on line 276 against the signer it keeps in storage (getSigner() returns 0xa6f6b8eeef7ef7f3bb1e35d83feef0d41476ac0d). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Minter.sol, line 230) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
