---
id: swapshop-7b96eae2-rotate-signer-before-migrating
format: 2
title: 'SwapShop: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  name: SwapShop
  code: verified
  code_url: https://etherscan.io/address/0x7b96eae24193302a31ce1fcf414ab76ff9d10d83#code
  copies: 1
  admin: '0x28b6048d5ea7409a300891d7a166b1e07d0a891d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setServerSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: contracts/SwapShop.sol
  line: 317
  has: address signer = messageHash.toEthSignedMessageHash().recover(promoCodeSignature);
  says: _validatePromoCode recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: contracts/SwapShop.sol
  line: 318
  has: if (signer != serverSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: contracts/SwapShop.sol
  line: 166
  has: function setServerSigner
  says: setServerSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  fn: serverSigner()(address)
  is: '0xc58b69ef657f03debc044b83c57915b1a47145cc'
  says: The signer it keeps in storage is 0xc58b69ef657f03debc044b83c57915b1a47145cc at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc58b69ef657f03debc044b83c57915b1a47145cc'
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
reviews: []
related: []
---

## What happens

SwapShop checks an ECDSA signature in _validatePromoCode and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setServerSigner changes the signer.

## Evidence

- [_validatePromoCode](https://etherscan.io/address/0x7b96eae24193302a31ce1fcf414ab76ff9d10d83#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setServerSigner](https://etherscan.io/address/0x7b96eae24193302a31ce1fcf414ab76ff9d10d83#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc58b…45cc](https://etherscan.io/address/0xc58b69ef657f03debc044b83c57915b1a47145cc), an account without code.

## Reviewer notes

### Mechanism

_validatePromoCode (contracts/SwapShop.sol, line 309) recovers a signer on line 317 and tests it on line 318 against the signer it keeps in storage (serverSigner() returns 0xc58b69ef657f03debc044b83c57915b1a47145cc). Neither isValidSignature selector is in the code, so that account is never asked. setServerSigner (contracts/SwapShop.sol, line 166) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
