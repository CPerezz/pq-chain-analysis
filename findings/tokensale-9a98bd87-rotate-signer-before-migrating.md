---
id: tokensale-9a98bd87-rotate-signer-before-migrating
format: 2
title: 'TokenSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  name: TokenSale
  code: verified
  code_url: https://etherscan.io/address/0x9a98bd874ec6994f436f0783bf57001d7ecd212f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee2d2655cab0f48009f011da5c2f5ce02ce824e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/Signature.sol
  line: 92
  has: _signatureBuyWithPriceWallet(
  says: checkSignatureBuyWithPrice recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/Signature.sol
  line: 95
  has: _userNonce[user],
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/Signature.sol
  line: 143
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  fn: getSigner()(address)
  is: '0xda406e77d34286e5bd1a1a6226e6a88da34fef3d'
  says: The signer it keeps in storage is 0xda406e77d34286e5bd1a1a6226e6a88da34fef3d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xda406e77d34286e5bd1a1a6226e6a88da34fef3d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkSignatureBuyWithPrice (Signature.sol:83) checks ECDSA.recover against stored _signer with no 1271 path; onlyOwner setSigner (l.143) replaces it, owner is a live EOA; signer has no code"
  claims: "79271dc99496f823127c913c511ce3e6095a379b8dad4765b6e9f672b08c43e9"
related: []
---

## What happens

TokenSale checks an ECDSA signature in checkSignatureBuyWithPrice and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [checkSignatureBuyWithPrice](https://etherscan.io/address/0x9a98bd874ec6994f436f0783bf57001d7ecd212f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x9a98bd874ec6994f436f0783bf57001d7ecd212f#code) changes the signer (through _setSigner); only the owner can call it.
- The signer at the block is [0xda40…ef3d](https://etherscan.io/address/0xda406e77d34286e5bd1a1a6226e6a88da34fef3d), an account without code.

## Reviewer notes

### Mechanism

checkSignatureBuyWithPrice (contracts/utils/Signature.sol, line 83) recovers a signer on line 92 and tests it on line 95 against the signer it keeps in storage (getSigner() returns 0xda406e77d34286e5bd1a1a6226e6a88da34fef3d). Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (contracts/utils/Signature.sol, line 302) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
