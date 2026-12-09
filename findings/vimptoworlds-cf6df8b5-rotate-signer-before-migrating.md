---
id: vimptoworlds-cf6df8b5-rotate-signer-before-migrating
format: 2
title: 'VimptoWorlds: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  name: VimptoWorlds
  code: verified
  code_url: https://etherscan.io/address/0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d5ce51d0446b223459159fb8bda7d8b28cbc866'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerificationAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  file: contracts/VimptoWorldsWithoutAuction.sol
  line: 136
  has: return recoverSigner(ethSignedHash, _signature) == verificationAdmin;
  says: verifyOwnerSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f'
  file: contracts/VimptoWorldsWithoutAuction.sol
  line: 116
  has: function setVerificationAdmin
  says: setVerificationAdmin changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 136 compares the ecrecover result with the stored verificationAdmin. Neither ERC-1271 selector is in the code, and the onlyOwner setVerificationAdmin (line 116) can replace the signer; the owner is a live EOA."
  claims: "ae7526ef54eb152e310c809f7704598c8c1e64575a28507621e40bdc9c2b9213"
related: []
---

## What happens

VimptoWorlds checks an ECDSA signature in verifyOwnerSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setVerificationAdmin changes the signer.

## Evidence

- [verifyOwnerSignature](https://etherscan.io/address/0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerificationAdmin](https://etherscan.io/address/0xcf6df8b55c4b543e8726ab46150f1d5b257e8a1f#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

verifyOwnerSignature (contracts/VimptoWorldsWithoutAuction.sol, line 134) recovers a signer on line 136 and tests it on line 136 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setVerificationAdmin (contracts/VimptoWorldsWithoutAuction.sol, line 116) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
