---
id: salecontract-8f06b959-rotate-signer-before-migrating
format: 2
title: 'SaleContract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f06b95971a26ebfd9920ceb5d9b6ab024616ba0'
  name: SaleContract
  code: verified
  code_url: https://etherscan.io/address/0x8f06b95971a26ebfd9920ceb5d9b6ab024616ba0#code
  copies: 6
  family: c371351b99a61da0a9fdda8f06880d52
  upgradeable: 'no'
  admin: '0xf6c90f68d141b795aec79592a5403d029ca63d42'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with UpdateSaleConfiguration before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8f06b95971a26ebfd9920ceb5d9b6ab024616ba0'
  file: contracts/ssp/sale/SaleContract.sol
  line: 363
  has: address recovered = ecrecover(data, sigV, sigR, sigS);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8f06b95971a26ebfd9920ceb5d9b6ab024616ba0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8f06b95971a26ebfd9920ceb5d9b6ab024616ba0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8f06b95971a26ebfd9920ceb5d9b6ab024616ba0'
  file: contracts/ssp/sale/SaleContract.sol
  line: 364
  has: return recovered == _projectSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8f06b95971a26ebfd9920ceb5d9b6ab024616ba0'
  file: contracts/ssp/sale/SaleContract.sol
  line: 82
  has: function UpdateSaleConfiguration
  says: UpdateSaleConfiguration changes the signer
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (SaleContract.sol:363-364) checks ecrecover against stored _projectSigner with no 1271 path; UpdateSaleConfiguration (line 117) replaces it, callable by live owner EOA"
  claims: "924b3f6ae4783820169319ffeb98bf1364a4ece103cc610520560b6b2e44f429"
related: []
---

## What happens

SaleContract checks an ECDSA signature in verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. UpdateSaleConfiguration changes the signer.

## Evidence

- [verify](https://etherscan.io/address/0x8f06b95971a26ebfd9920ceb5d9b6ab024616ba0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [UpdateSaleConfiguration](https://etherscan.io/address/0x8f06b95971a26ebfd9920ceb5d9b6ab024616ba0#code) changes the signer.

## Reviewer notes

### Mechanism

verify (contracts/ssp/sale/SaleContract.sol, line 333) recovers a signer on line 363 and tests it on line 364 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. UpdateSaleConfiguration (contracts/ssp/sale/SaleContract.sol, line 82) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
