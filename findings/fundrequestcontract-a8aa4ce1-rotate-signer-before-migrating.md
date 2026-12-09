---
id: fundrequestcontract-a8aa4ce1-rotate-signer-before-migrating
format: 2
title: 'FundRequestContract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  name: FundRequestContract
  code: verified
  code_url: https://etherscan.io/address/0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1bb0451dffddc80236e9208efb790957740ad32d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setClaimSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  file: FundRequestContract.sol
  line: 1253
  has: address signerAddress = ecrecover(h, v, r, s);
  says: validClaim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  file: FundRequestContract.sol
  line: 1254
  has: return claimSignerAddress == signerAddress;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  file: FundRequestContract.sol
  line: 1287
  has: function setClaimSignerAddress
  says: setClaimSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e'
  fn: claimSignerAddress()(address)
  is: '0x938e84016b062a11380323c079fc8b44ef21c1b7'
  says: The signer it keeps in storage is 0x938e84016b062a11380323c079fc8b44ef21c1b7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x938e84016b062a11380323c079fc8b44ef21c1b7'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validClaim checks ecrecover against stored claimSignerAddress (lines 1253-1254), with no 1271 path; the owner (live account without code) can rotate it via setClaimSignerAddress; the signer has no code"
  claims: "14a21456834a55c5dc7514e4ef3aabb4c72f0ef96bab40ed00ce74bf0516094f"
related: []
---

## What happens

FundRequestContract checks an ECDSA signature in validClaim and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setClaimSignerAddress changes the signer.

## Evidence

- [validClaim](https://etherscan.io/address/0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setClaimSignerAddress](https://etherscan.io/address/0xa8aa4ce1bcd0d78bf19889f389cd030dfc96275e#code) changes the signer; only the owner can call it.
- The signer at the block is [0x938e…c1b7](https://etherscan.io/address/0x938e84016b062a11380323c079fc8b44ef21c1b7), an account without code.

## Reviewer notes

### Mechanism

validClaim (FundRequestContract.sol, line 1251) recovers a signer on line 1253 and tests it on line 1254 against the signer it keeps in storage (claimSignerAddress() returns 0x938e84016b062a11380323c079fc8b44ef21c1b7). Neither isValidSignature selector is in the code, so that account is never asked. setClaimSignerAddress (FundRequestContract.sol, line 1287) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
