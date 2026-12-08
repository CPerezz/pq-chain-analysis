---
id: kernel-0a1c6b78-ecdsa-beside-falcon
format: 2
title: This Kernel account still accepts its owner's ECDSA key beside Falcon
status: candidate
severity: MEDIUM
justification: The owner's ECDSA key alone still approves operations; the account fixes it by switching that scheme off.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0a1c6b7863090bab1b9af0d42a376195eee6aa64"
  name: "Kernel"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a1c6b7863090bab1b9af0d42a376195eee6aa64#code
  proxy_of: "0xd6cedde84be40893d153be9d467cd6ad37875b28"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Switch off the ECDSA scheme from the account (atomicUpgradeToPQ or setSchemeAllowList(0, false)) so only the Falcon scheme validates.
evidence_level: source
checks:
- id: ecdsa-allowed
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: isSchemeAllowed(address,uint256)(bool)
  args:
  - '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  - 0
  is: true
  says: the validator allows the plain ECDSA scheme (0) for this account
  for:
  - what
  - evidence-2
  - justification
- id: hybrid-allowed
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: isSchemeAllowed(address,uint256)(bool)
  args:
  - '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  - 2
  is: true
  says: the validator also allows the Falcon-and-ECDSA scheme (2) for this account
  for:
  - what
  - evidence-2
- id: ecdsa-global
  call: '0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c'
  fn: isSchemeAllowed(uint256)(bool)
  args:
  - 0
  is: true
  says: the shared signature verifier also allows the ECDSA scheme globally
  for:
  - what
  - notes
- id: ecdsa-core
  call: '0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c'
  fn: verifiers(uint256)(address)
  args:
  - 0
  is: '0x5fd3971775bf216c5b9a83ea5d42ec2949477dd4'
  says: scheme 0 is checked by the EcdsaVerifier contract
  for:
  - notes
- id: ecdsa-recover
  source: '0x5fd3971775bf216c5b9a83ea5d42ec2949477dd4'
  file: contracts/verifiers/EcdsaVerifier.sol
  line: 27
  has: address recovered = ECDSA.recover(hash, signature);
  says: the ECDSA scheme recovers the signer with secp256k1 and compares it with the expected owner
  for:
  - what
  - notes
- id: owner
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: getOwner(address)(address)
  args:
  - '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  is: '0x620447bbefbcc6c801428f584f3cb0c1d81f3703'
  says: the validator stores 0x620447bb as this account's owner
  for:
  - what
  - evidence-3
- id: owner-code
  code: '0x620447bbefbcc6c801428f584f3cb0c1d81f3703'
  is: empty
  says: the owner is a plain account with no code, so its key is a secp256k1 key
  for:
  - what
  - evidence-3
- id: root-validator
  call: '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  fn: rootValidator()(bytes21)
  is: '0x0178fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  says: the account's root validator is the Tectonic validator at 0x78fdede8
  for:
  - what
  - notes
- id: ecdsa-branch
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 307
  has: if (schemeId == ECDSA_SCHEME_ID) {
  says: the validator has a plain ECDSA branch, chosen by the scheme id inside the signature
  for:
  - what
  - evidence-1
  - justification
- id: scheme-gate
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 299
  has: if (!isSchemeAllowed(smartAccount, schemeId)) {
  says: the only gate on a scheme is the account's own allow list
  for:
  - evidence-1
  - action
- id: owner-hint
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 146
  has: address owner = getOwner(msg.sender);
  says: validateUserOp checks the ECDSA scheme against the account's stored owner
  for:
  - evidence-1
  - what
- id: upgrade-off
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 275
  has: _setSchemeAllowList(msg.sender, ECDSA_SCHEME_ID, false);
  says: atomicUpgradeToPQ, called by the account, switches the ECDSA scheme off
  for:
  - action
- id: allowlist-setter
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 362
  has: function setSchemeAllowList(uint256 schemeId, bool allowed) external virtual {
  says: the account can also switch a scheme off directly
  for:
  - action
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This smart account approves operations through a validator that takes a Falcon-and-ECDSA signature, but its plain ECDSA scheme is still switched on. The owner's ECDSA key alone still approves any operation, so a quantum attacker with that key controls the account although it looks migrated.

## Evidence

- The [validator](https://etherscan.io/address/0x346cdc35d7d78eb406c98530fe2fb846ab794426#code) checks a plain ECDSA signature against the account's owner whenever the account allows that scheme.
- The validator's [isSchemeAllowed](https://etherscan.io/address/0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5#readProxyContract) is true for this account for the ECDSA scheme and for the Falcon-and-ECDSA scheme.
- The validator's [getOwner](https://etherscan.io/address/0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5#readProxyContract) names a plain address with no code as this account's owner.

## Reviewer notes

### Mechanism

The account is a Kernel v3.3 proxy whose root validator is the TectonicValidator proxy 0x78fdede8. validatorSignatureVerifier (lines 291-360) reads the scheme id from the first 32 bytes of the signature and refuses a scheme only when the account's allow list has it off (line 299). For scheme 0 (line 307) it asks the shared SignatureVerifier 0x1761ed80 to verify against the stored owner (line 146), and that verifier's scheme-0 contract EcdsaVerifier recovers with secp256k1 (line 27). So a user operation signed by the owner's ECDSA key alone validates. Scheme 2 (Falcon with ECDSA) is also allowed and is the one the account used. atomicUpgradeToPQ (line 264) or setSchemeAllowList (line 362), called by the account, turns scheme 0 off, as the sibling account 0x9d814f26 did.

### Checks

- Found from XATU traces: the account is one of two contracts whose validation reached the Falcon verifier 0xe7581500 (five transactions, blocks 24,685,371 to 24,758,438). Scheme state read with eth_call at block 26,588,000.
- Ruled out: no other validator is installed on the account (its own logs show only the root validator being set at block 24,685,984).
- Ruled out: the sibling account 0x9d814f26 has scheme 0 off and only scheme 2, whose verifier runs both ecrecover and Falcon; it is not filed.

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-08: judgment written for issue #207.

### Questions

- Is the owner's public key public? The owner has sent no transaction; a CRQC needs a signature by it, on chain or off.
- MEDIUM or LOW? The fix is one setting the owner changes, with the Falcon key already approved; PQ-12 wallets are rated MEDIUM.
- The validator and the signature verifier are proxies whose ProxyAdmins one ECDSA key owns; an upgrade by it would approve any operation. No pattern covers this.
- Which team runs it (the account sent ETH to the deployer of the Falcon verifiers)? Not established from source.
