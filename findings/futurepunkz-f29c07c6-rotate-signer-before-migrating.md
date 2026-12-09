---
id: futurepunkz-f29c07c6-rotate-signer-before-migrating
format: 2
title: 'FuturePunkz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf29c07c60f71276d80062443644787cb587eae46'
  name: FuturePunkz
  code: verified
  code_url: https://etherscan.io/address/0xf29c07c60f71276d80062443644787cb587eae46#code
  copies: 1
  upgradeable: 'no'
  admin: '0x59e61fea5b997e05014ded87e6f69e61c878abf0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf29c07c60f71276d80062443644787cb587eae46'
  file: contracts/FuturePunkz.sol
  line: 61
  has: getSigner(msg.sender, _signedQty, _signature) == whitelistSigner,
  says: presalesMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf29c07c60f71276d80062443644787cb587eae46'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf29c07c60f71276d80062443644787cb587eae46'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf29c07c60f71276d80062443644787cb587eae46'
  file: contracts/FuturePunkz.sol
  line: 40
  has: function setWhitelistSigner
  says: setWhitelistSigner changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presalesMint (FuturePunkz.sol:61) checks ECDSA.recover against stored whitelistSigner, with no 1271 selector; owner-only setWhitelistSigner (line 40) replaces it, and the owner account is live."
  claims: "ea6518abb7dfd70693d6cc1f157a1b883b89ed8d5bce1f586ed8f83fefe848bb"
related: []
---

## What happens

FuturePunkz accepts a call to presalesMint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setWhitelistSigner changes the signer.

## Evidence

- [presalesMint](https://etherscan.io/address/0xf29c07c60f71276d80062443644787cb587eae46#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigner](https://etherscan.io/address/0xf29c07c60f71276d80062443644787cb587eae46#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

presalesMint (contracts/FuturePunkz.sol, line 55) recovers a signer on line 61 and tests it on line 61 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigner (contracts/FuturePunkz.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
