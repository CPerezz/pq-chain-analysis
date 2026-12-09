---
id: apesoldiers-d7dd169d-rotate-signer-before-migrating
format: 2
title: 'ApeSoldiers: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  name: ApeSoldiers
  code: verified
  code_url: https://etherscan.io/address/0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091#code
  copies: 1
  upgradeable: 'no'
  admin: '0x49cda18ea986edecb2791a67e852fb7a9ac71aff'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  file: contracts/ApeSoldiers.sol
  line: 96
  has: address signer = getSignerAddress(msg.sender, signature);
  says: buyTokensOnPresale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  file: contracts/ApeSoldiers.sol
  line: 97
  has: 'require(signer != address(0) && signer == _signer, ''claim: Invalid signature!'');'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091'
  file: contracts/ApeSoldiers.sol
  line: 169
  has: function changeSignerAddress
  says: changeSignerAddress changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buyTokensOnPresale requires the ECDSA-recovered address to equal stored _signer (lines 96-97), with no 1271 selector; the owner's changeSignerAddress (line 169) rotates it."
  claims: "6392416b22acda2ba7b86c5076e3156d2ffaaa7aeaebd39572b2c34c6b6471d3"
related: []
---

## What happens

ApeSoldiers accepts a call to buyTokensOnPresale only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSignerAddress changes the signer.

## Evidence

- [buyTokensOnPresale](https://etherscan.io/address/0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSignerAddress](https://etherscan.io/address/0xd7dd169d4528fda1c3e0e97dee7b74c7185d9091#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

buyTokensOnPresale (contracts/ApeSoldiers.sol, line 88) recovers a signer on line 96 and tests it on line 97 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeSignerAddress (contracts/ApeSoldiers.sol, line 169) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
