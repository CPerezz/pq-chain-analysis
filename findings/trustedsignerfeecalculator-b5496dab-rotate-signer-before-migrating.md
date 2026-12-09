---
id: trustedsignerfeecalculator-b5496dab-rotate-signer-before-migrating
format: 2
title: 'This contract: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  name: TrustedSignerFeeCalculator
  code: verified
  code_url: https://etherscan.io/address/0xb5496dabb11d3905c409c7e4b9df21a743f41337#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8a70b4d1547bf6193bd67a73f4f98ea9fd0a973'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addTrustedSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 192
  has: (address recoveredSigner,,) = ethSignedMessageHash.tryRecover(signature);
  says: trackSwap recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 195
  has: if (recoveredSigner != poolSigner.signer) {
  says: the recovered address must be an address in the signer set it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb5496dabb11d3905c409c7e4b9df21a743f41337'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 220
  has: function addTrustedSigner
  says: addTrustedSigner changes who may sign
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: trackSwap tryRecovers (line 192) and compares with stored signers (lines 195/198) with no 1271 path; addTrustedSigner (line 220, onlyOwner) and the live owner let signers be rotated first"
  claims: "e85aeb7abde733d414fb461633c40c62a544199417c70ed703939960a02782f5"
related: []
---

## What happens

This contract accepts a call to trackSwap only with an ECDSA signature of an address in the signer set it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addTrustedSigner changes who may sign.

## Evidence

- [trackSwap](https://etherscan.io/address/0xb5496dabb11d3905c409c7e4b9df21a743f41337#code) recovers the signature with ECDSA and accepts only an address in the signer set it keeps; the code never asks that account.
- [addTrustedSigner](https://etherscan.io/address/0xb5496dabb11d3905c409c7e4b9df21a743f41337#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

trackSwap (src/contracts/fees/TrustedSignerFeeCalculator.sol, line 145) recovers a signer on line 192 and tests it on line 195 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addTrustedSigner (src/contracts/fees/TrustedSignerFeeCalculator.sol, line 220) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
