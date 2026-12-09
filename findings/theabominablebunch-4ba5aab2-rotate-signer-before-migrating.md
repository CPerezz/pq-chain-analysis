---
id: theabominablebunch-4ba5aab2-rotate-signer-before-migrating
format: 2
title: 'TheAbominableBunch: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ba5aab25c9b5d33cc69c4a5d2b28b5d0493ac60'
  name: TheAbominableBunch
  code: verified
  code_url: https://etherscan.io/address/0x4ba5aab25c9b5d33cc69c4a5d2b28b5d0493ac60#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe8cc0cc3b6f12734a9db32c858dd2fd75b2abdd8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhitelistSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4ba5aab25c9b5d33cc69c4a5d2b28b5d0493ac60'
  file: contracts/common/EIP712Whitelisting.sol
  line: 56
  has: return digest.recover(signature) == whitelistSigningKey;
  says: checkWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4ba5aab25c9b5d33cc69c4a5d2b28b5d0493ac60'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4ba5aab25c9b5d33cc69c4a5d2b28b5d0493ac60'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4ba5aab25c9b5d33cc69c4a5d2b28b5d0493ac60'
  file: contracts/common/EIP712Whitelisting.sol
  line: 40
  has: function setWhitelistSigningAddress
  says: setWhitelistSigningAddress changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkWhitelist (EIP712Whitelisting.sol:56) recovers via ECDSA against stored whitelistSigningKey, no 1271 selector; owner-only setWhitelistSigningAddress (line 40) rotates it, owner is a live EOA"
  claims: "0cf8d873fe1c413aa7ba51b2ad4b99d58d3ba9ebbf2b0d9cb5ff8bddec13a2b8"
related: []
---

## What happens

TheAbominableBunch checks an ECDSA signature in checkWhitelist and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setWhitelistSigningAddress changes the signer.

## Evidence

- [checkWhitelist](https://etherscan.io/address/0x4ba5aab25c9b5d33cc69c4a5d2b28b5d0493ac60#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigningAddress](https://etherscan.io/address/0x4ba5aab25c9b5d33cc69c4a5d2b28b5d0493ac60#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

checkWhitelist (contracts/common/EIP712Whitelisting.sol, line 44) recovers a signer on line 56 and tests it on line 56 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigningAddress (contracts/common/EIP712Whitelisting.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
