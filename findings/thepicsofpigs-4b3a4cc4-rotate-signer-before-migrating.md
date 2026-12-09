---
id: thepicsofpigs-4b3a4cc4-rotate-signer-before-migrating
format: 2
title: 'ThePicsOfPigs: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  name: ThePicsOfPigs
  code: verified
  code_url: https://etherscan.io/address/0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf58869d5d816adb968a86a17d0cf4cefee64ba28'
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
  source: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  file: contracts/ThePicsOfPigs.sol
  line: 84
  has: require(recoverSignerAddress(_msgSender(), signature) == authorizedSigner, "You have not access to presale");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  file: contracts/ThePicsOfPigs.sol
  line: 47
  has: function configure
  says: configure changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143'
  fn: authorizedSigner()(address)
  is: '0x2d75f4563dec2bda23b50815c0b9779287407b50'
  says: The signer it keeps in storage is 0x2d75f4563dec2bda23b50815c0b9779287407b50 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2d75f4563dec2bda23b50815c0b9779287407b50'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (ThePicsOfPigs.sol:84) checks an ECDSA recovery against stored authorizedSigner with no 1271 path; owner-only configure (line 60) replaces it; signer has no code."
  claims: "4d9d906f8a74ea52eb9f22ed2b9821d4153f710a0fdcf8b5a217d9b65b2993bb"
related: []
---

## What happens

ThePicsOfPigs accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. configure changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [configure](https://etherscan.io/address/0x4b3a4cc4ed48919ff6c5d0fcb099140fd779e143#code) changes the signer; only the owner can call it.
- The signer at the block is [0x2d75…7b50](https://etherscan.io/address/0x2d75f4563dec2bda23b50815c0b9779287407b50), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/ThePicsOfPigs.sol, line 78) recovers a signer on line 84 and tests it on line 84 against the signer it keeps in storage (authorizedSigner() returns 0x2d75f4563dec2bda23b50815c0b9779287407b50). Neither isValidSignature selector is in the code, so that account is never asked. configure (contracts/ThePicsOfPigs.sol, line 47) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
