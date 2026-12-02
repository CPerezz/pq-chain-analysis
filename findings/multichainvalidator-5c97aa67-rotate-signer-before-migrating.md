---
id: multichainvalidator-5c97aa67-rotate-signer-before-migrating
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
  address: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  name: MultiChainValidator
  code: verified
  code_url: https://etherscan.io/address/0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f#code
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
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  line: 63
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: validateUserOp accepts a 65-byte signature if ECDSA recovers the owner from the raw hash.
  for:
  - evidence-1
  - what
- id: c2
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  line: 67
  has: address recovered = ECDSA.recover(ethHash, sig);
  says: validateUserOp also accepts the owner recovered from the eth-signed hash.
  for:
  - evidence-1
  - what
- id: c5
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  line: 105
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: isValidSignatureWithSender accepts the owner recovered from the raw hash.
  for:
  - evidence-1
  - what
- id: c6
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  line: 109
  has: address recovered = ECDSA.recover(ethHash, sig);
  says: isValidSignatureWithSender accepts the owner recovered from the eth-signed hash.
  for:
  - evidence-1
  - what
- id: oninstall
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  line: 32
  says: onInstall stores one owner address per installing account.
  for:
  - action
  - justification
  - what
  - whose
- id: uninstall
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  line: 38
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

- [The validator](https://etherscan.io/address/0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f#code) compares the ECDSA-recovered address with the account's stored owner.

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
