---
id: presale-61ce188e-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61ce188ea3d1bda5e4a6201b112d279d83a34bfb'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x61ce188ea3d1bda5e4a6201b112d279d83a34bfb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x24c53d76e1949bd8cba393103e46b7b7ad6d0bcb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x61ce188ea3d1bda5e4a6201b112d279d83a34bfb'
  file: contracts/PreSale.sol
  line: 454
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x61ce188ea3d1bda5e4a6201b112d279d83a34bfb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x61ce188ea3d1bda5e4a6201b112d279d83a34bfb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x61ce188ea3d1bda5e4a6201b112d279d83a34bfb'
  file: contracts/PreSale.sol
  line: 211
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x61ce188ea3d1bda5e4a6201b112d279d83a34bfb'
  fn: signerWallet()(address)
  is: '0xf3638fa5bbde5bafb6c867aa0c893ddcea04597c'
  says: The signer it keeps in storage is 0xf3638fa5bbde5bafb6c867aa0c893ddcea04597c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf3638fa5bbde5bafb6c867aa0c893ddcea04597c'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyMessage (PreSale.sol:454) compares an ECDSA recovery with stored signerWallet, there is no 1271 selector, owner-only changeSigner (line 211) replaces it, and the signer has no code."
  claims: "dec2ee95a77ba38f7a8f976afdf11eeb3b698f73bb9351d95e114e548a5a943c"
related: []
---

## What happens

PreSale checks an ECDSA signature in _verifyMessage and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x61ce188ea3d1bda5e4a6201b112d279d83a34bfb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x61ce188ea3d1bda5e4a6201b112d279d83a34bfb#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf363…597c](https://etherscan.io/address/0xf3638fa5bbde5bafb6c867aa0c893ddcea04597c), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 453) recovers a signer on line 454 and tests it on line 454 against the signer it keeps in storage (signerWallet() returns 0xf3638fa5bbde5bafb6c867aa0c893ddcea04597c). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 211) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
