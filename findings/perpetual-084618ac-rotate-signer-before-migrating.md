---
id: perpetual-084618ac-rotate-signer-before-migrating
format: 2
title: 'Perpetual: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  name: Perpetual
  code: verified
  code_url: https://etherscan.io/address/0x084618ac15ded404c850f2e6625f98df3b5bc172#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe1e01dc3e6527d2fef00164f4e938a39e6628b39'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuth before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  file: contracts/Perpetual.sol
  line: 251
  has: ECDSA.recover(
  says: _auth recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  file: contracts/Perpetual.sol
  line: 259
  has: ) == auth,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x084618ac15ded404c850f2e6625f98df3b5bc172'
  file: contracts/Perpetual.sol
  line: 240
  has: function setAuth
  says: setAuth changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _auth (Perpetual.sol:251-259) compares ECDSA.recover with stored auth (slot 0x14 = 0xfd1f\u2026623b, set); no 1271 selector; setAuth (line 240) lets the live EOA admin rotate it."
  claims: "69631259830ade89f998ada9ac09e0e1fe163b8027e2c3b5882f8d4945832a44"
related: []
---

## What happens

Perpetual checks an ECDSA signature in _auth and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuth changes the signer.

## Evidence

- [_auth](https://etherscan.io/address/0x084618ac15ded404c850f2e6625f98df3b5bc172#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuth](https://etherscan.io/address/0x084618ac15ded404c850f2e6625f98df3b5bc172#code) changes the signer.

## Reviewer notes

### Mechanism

_auth (contracts/Perpetual.sol, line 245) recovers a signer on line 251 and tests it on line 259 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAuth (contracts/Perpetual.sol, line 240) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
