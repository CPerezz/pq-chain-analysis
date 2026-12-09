---
id: auctionhouse-fa9f25e6-rotate-signer-before-migrating
format: 2
title: 'AuctionHouse: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  name: AuctionHouse
  code: verified
  code_url: https://etherscan.io/address/0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAllowlistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  file: contracts/artist/10_jon_waltz/AuctionHouse.sol
  line: 487
  has: address signerAddress = ECDSA.recover(message, _signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  file: contracts/artist/10_jon_waltz/AuctionHouse.sol
  line: 489
  has: return (signerAddress != address(0) && signerAddress == allowlistSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  file: contracts/artist/10_jon_waltz/AuctionHouse.sol
  line: 351
  has: function setAllowlistSigner
  says: setAllowlistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  fn: allowlistSigner()(address)
  is: '0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91'
  says: The signer it keeps in storage is 0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (AuctionHouse.sol:487-489) accepts only the stored allowlistSigner, a codeless account; no 1271 selector; setAllowlistSigner (351) is onlyAdmin, held by a live EOA."
  claims: "763400f021131f3bce0556a5f2205c26d6a43f0012057b979aa4efcb0b05253e"
related: []
---

## What happens

AuctionHouse checks an ECDSA signature in verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAllowlistSigner changes the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAllowlistSigner](https://etherscan.io/address/0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xa8ea…fb91](https://etherscan.io/address/0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/artist/10_jon_waltz/AuctionHouse.sol, line 483) recovers a signer on line 487 and tests it on line 489 against the signer it keeps in storage (allowlistSigner() returns 0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91). Neither isValidSignature selector is in the code, so that account is never asked. setAllowlistSigner (contracts/artist/10_jon_waltz/AuctionHouse.sol, line 351) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
