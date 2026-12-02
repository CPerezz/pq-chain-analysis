---
id: ecdsavalidator-845adb2c-rotate-signer-before-migrating
format: 2
title: ZeroDev validator refuses accounts whose owner key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an account's owner moves to real code; the account can change owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  name: ECDSAValidator
  code: verified
  code_url: https://etherscan.io/address/0x845adb2c711129d4f3966735ed98a9f09fc4ce57#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Kernel account owners: install a new owner or validator before moving the owner account to real code.'
evidence_level: source
checks:
- id: c1
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 58
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: validateUserOp succeeds when ECDSA recovers the owner from the raw hash
  for:
  - evidence-1
  - what
- id: c2
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 62
  has: address recovered = ECDSA.recover(ethHash, sig);
  says: validateUserOp also tries ECDSA recovery on the eth-signed hash
  for:
  - evidence-1
  - what
- id: c3
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 76
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: isValidSignatureWithSender accepts when ECDSA recovers the owner
  for:
  - evidence-1
  - what
- id: c4
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 80
  has: address recovered = ECDSA.recover(ethHash, sig);
  says: isValidSignatureWithSender also recovers from the eth-signed hash
  for:
  - evidence-1
  - what
- id: s-install
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  line: 29
  says: onInstall sets a per-account owner address
  for:
  - action
  - justification
  - what
  - whose
- id: uninstall
  source: '0x845adb2c711129d4f3966735ed98a9f09fc4ce57'
  file: src/validator/ECDSAValidator.sol
  line: 35
  has: delete ecdsaValidatorStorage[msg.sender];
  says: the account can uninstall the module, deleting its owner, and install it again with a new owner
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZeroDev validator refuses accounts whose owner key takes real code. This module approves a Kernel
    account''s operations and signatures only when ECDSA recovers the owner stored for that account at install.
    If that owner''s account takes real code, the account''s operations through this module fail; an EIP-7702 delegation
    keeps working. ''Kernel account owners: install a new owner or validator before moving the owner account to
    real code.'' INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This module approves a Kernel account's operations and signatures only when ECDSA recovers the owner stored for that account at install. If that owner's account takes real code, the account's operations through this module fail; an EIP-7702 delegation keeps working.

## Evidence

- [The validator](https://etherscan.io/address/0x845adb2c711129d4f3966735ed98a9f09fc4ce57#code) compares the ECDSA-recovered address with the account's stored owner.

## Reviewer notes

### Mechanism

onInstall stores the owner for the calling Kernel account; validateUserOp and isValidSignatureWithSender accept only when ECDSA.recover of the hash (or its eth-signed form) equals it. onUninstall deletes it, so the account can reinstall with a new owner or switch validator while the old owner can still sign.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: none.
- Ruled out: funds held by the module: none; the accounts hold them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
