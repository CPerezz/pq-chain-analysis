---
id: icosale-fb5b7bdb-rotate-signer-before-migrating
format: 2
title: 'ICOSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  name: ICOSale
  code: verified
  code_url: https://etherscan.io/address/0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f#code
  copies: 10
  family: 31e6857ceb2bbcd3626a8a2eb2f6d1b9
  upgradeable: 'no'
  admin: '0x0a5e6bc849d8ae040bb56feeaf954a24c855f588'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  file: src/ICOSale.sol
  line: 331
  has: address recoveredAddress = ECDSA.recover(digest, _signature);
  says: _verifyReferralSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  file: src/ICOSale.sol
  line: 333
  has: require(recoveredAddress == owner(), Errors.InvalidSignature());
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  fn: owner()(address)
  is: '0x0a5e6bc849d8ae040bb56feeaf954a24c855f588'
  says: Its owner is 0x0a5e6bc849d8ae040bb56feeaf954a24c855f588 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0a5e6bc849d8ae040bb56feeaf954a24c855f588'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: ICOSale.sol:331-333 recovers with ECDSA and requires owner(); there is no 1271 path; transferOwnership is present; owner 0x0a5e\u2026f588 has no code; the sale is not finalized."
  claims: "d36fb81526783e30b995a4dafe7a72095c3735306feb5a00ae66f07287d9a71e"
related: []
---

## What happens

ICOSale checks an ECDSA signature in _verifyReferralSignature and accepts only its owner. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. transferOwnership changes the signer.

## Evidence

- [_verifyReferralSignature](https://etherscan.io/address/0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f#code) changes the signer; only the owner can call it.
- The signer at the block is [0x0a5e…f588](https://etherscan.io/address/0x0a5e6bc849d8ae040bb56feeaf954a24c855f588), an account without code.

## Reviewer notes

### Mechanism

_verifyReferralSignature (src/ICOSale.sol, line 310) recovers a signer on line 331 and tests it on line 333 against its owner (owner() returns 0x0a5e6bc849d8ae040bb56feeaf954a24c855f588). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
