---
id: transaction-4b77fee6-rotate-signer-before-migrating
format: 2
title: 'Transaction: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b77fee6e945f625143d80867394ab2fdbfda024'
  name: Transaction
  code: verified
  code_url: https://etherscan.io/address/0x4b77fee6e945f625143d80867394ab2fdbfda024#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4b77fee6e945f625143d80867394ab2fdbfda024'
  file: Transaction.sol
  line: 221
  has: return ecrecover(getEthSignedMessageHash(getMessageHash(id, amount)), v, r, s) == signer;
  says: permit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4b77fee6e945f625143d80867394ab2fdbfda024'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4b77fee6e945f625143d80867394ab2fdbfda024'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4b77fee6e945f625143d80867394ab2fdbfda024'
  file: Transaction.sol
  line: 223
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4b77fee6e945f625143d80867394ab2fdbfda024'
  fn: signer()(address)
  is: '0x2d20da66ed59040bb39bf9a122c89eef8cf2b839'
  says: The signer it keeps in storage is 0x2d20da66ed59040bb39bf9a122c89eef8cf2b839 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2d20da66ed59040bb39bf9a122c89eef8cf2b839'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit (Transaction.sol:221) compares ecrecover only to stored signer, no 1271 selector; changeSigner (223) replaces it; signer 0x2d20\u2026b839 has no code and can rotate itself."
  claims: "dcbc9fec44a287509e4da3299514aa16d3c3097a944b0bfecca8d3b66be2ac0b"
related: []
---

## What happens

Transaction checks an ECDSA signature in permit and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [permit](https://etherscan.io/address/0x4b77fee6e945f625143d80867394ab2fdbfda024#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x4b77fee6e945f625143d80867394ab2fdbfda024#code) changes the signer.
- The signer at the block is [0x2d20…b839](https://etherscan.io/address/0x2d20da66ed59040bb39bf9a122c89eef8cf2b839), an account without code.

## Reviewer notes

### Mechanism

permit (Transaction.sol, line 220) recovers a signer on line 221 and tests it on line 221 against the signer it keeps in storage (signer() returns 0x2d20da66ed59040bb39bf9a122c89eef8cf2b839). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (Transaction.sol, line 223) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
