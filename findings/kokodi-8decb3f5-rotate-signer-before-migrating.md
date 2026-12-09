---
id: kokodi-8decb3f5-rotate-signer-before-migrating
format: 2
title: 'KOKODI: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8decb3f5ae2317021623d91ede7892080db5ba38'
  name: KOKODI
  code: verified
  code_url: https://etherscan.io/address/0x8decb3f5ae2317021623d91ede7892080db5ba38#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf65c380446e45d11322593d85bead948be81e82'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with configure before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8decb3f5ae2317021623d91ede7892080db5ba38'
  file: contracts/KOKODI.sol
  line: 87
  has: require(recoverSignerAddress(_msgSender(), signature) == authorizedSigner, "Not allowed for presale");
  says: presale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8decb3f5ae2317021623d91ede7892080db5ba38'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8decb3f5ae2317021623d91ede7892080db5ba38'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8decb3f5ae2317021623d91ede7892080db5ba38'
  file: contracts/KOKODI.sol
  line: 51
  has: function configure
  says: configure changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8decb3f5ae2317021623d91ede7892080db5ba38'
  fn: authorizedSigner()(address)
  is: '0xb5c64b6bda4d6f71bc5d167f1356e4e50ef9c21c'
  says: The signer it keeps in storage is 0xb5c64b6bda4d6f71bc5d167f1356e4e50ef9c21c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb5c64b6bda4d6f71bc5d167f1356e4e50ef9c21c'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presale (KOKODI.sol:87) needs an ECDSA signature from the stored authorizedSigner and has no 1271 path; the owner (a live account) can replace it via configure; the signer has no code at the block."
  claims: "d858bc46a37bfe7cb3bd4b20d265d39ca997b9a7f7b06ac6d97bf775c7cb10e2"
related: []
---

## What happens

KOKODI accepts a call to presale only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. configure changes the signer.

## Evidence

- [presale](https://etherscan.io/address/0x8decb3f5ae2317021623d91ede7892080db5ba38#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [configure](https://etherscan.io/address/0x8decb3f5ae2317021623d91ede7892080db5ba38#code) changes the signer; only the owner can call it.
- The signer at the block is [0xb5c6…c21c](https://etherscan.io/address/0xb5c64b6bda4d6f71bc5d167f1356e4e50ef9c21c), an account without code.

## Reviewer notes

### Mechanism

presale (contracts/KOKODI.sol, line 85) recovers a signer on line 87 and tests it on line 87 against the signer it keeps in storage (authorizedSigner() returns 0xb5c64b6bda4d6f71bc5d167f1356e4e50ef9c21c). Neither isValidSignature selector is in the code, so that account is never asked. configure (contracts/KOKODI.sol, line 51) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
