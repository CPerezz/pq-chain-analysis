---
id: oneinchswapper-d712a863-rotate-signer-before-migrating
format: 2
title: 'OneInchSwapper: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd712a863766de7e7ca13289a97997e01832a6571'
  name: OneInchSwapper
  code: verified
  code_url: https://etherscan.io/address/0xd712a863766de7e7ca13289a97997e01832a6571#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSwapSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd712a863766de7e7ca13289a97997e01832a6571'
  file: contracts/actions/swap/BaseSwapper.sol
  line: 116
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(message), sig);
  says: _validateSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd712a863766de7e7ca13289a97997e01832a6571'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd712a863766de7e7ca13289a97997e01832a6571'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd712a863766de7e7ca13289a97997e01832a6571'
  file: contracts/actions/swap/BaseSwapper.sol
  line: 117
  has: require(signer == swapSigner, 'SWAPPER_INVALID_SIGNATURE');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd712a863766de7e7ca13289a97997e01832a6571'
  file: contracts/actions/swap/BaseSwapper.sol
  line: 67
  has: function setSwapSigner
  says: setSwapSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd712a863766de7e7ca13289a97997e01832a6571'
  fn: swapSigner()(address)
  is: '0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa'
  says: The signer it keeps in storage is 0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: BaseSwapper.sol:116-117 recovers with ECDSA and requires the stored swapSigner, which setSwapSigner (line 67) can replace; no 1271 selector; the signer 0x6278\u20260ffa has no code."
  claims: "3a3ca13638086b8ea1605c6ad0c2f2f8c97e7ba92006d68d581b84b9eb778ac5"
related: []
---

## What happens

OneInchSwapper checks an ECDSA signature in _validateSig and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSwapSigner changes the signer.

## Evidence

- [_validateSig](https://etherscan.io/address/0xd712a863766de7e7ca13289a97997e01832a6571#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSwapSigner](https://etherscan.io/address/0xd712a863766de7e7ca13289a97997e01832a6571#code) changes the signer; only a role holder can call it.
- The signer at the block is [0x6278…0ffa](https://etherscan.io/address/0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa), an account without code.

## Reviewer notes

### Mechanism

_validateSig (contracts/actions/swap/BaseSwapper.sol, line 106) recovers a signer on line 116 and tests it on line 117 against the signer it keeps in storage (swapSigner() returns 0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa). Neither isValidSignature selector is in the code, so that account is never asked. setSwapSigner (contracts/actions/swap/BaseSwapper.sol, line 67) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
