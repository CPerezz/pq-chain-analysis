---
id: socialfeeregistry-331f75d8-rotate-signer-before-migrating
format: 2
title: 'SocialFeeRegistry: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  name: SocialFeeRegistry
  code: verified
  code_url: https://etherscan.io/address/0x331f75d8858ba31105182626eb2d0cb4612a3ca0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x569d590b7f3ce6ed9073ca7abc8a9c475a7a2fb2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSocialSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  file: src/SocialFeeRegistry.sol
  line: 149
  has: if (_recover(d, sig) != socialSigner) revert BadAttestation();
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  file: src/SocialFeeRegistry.sol
  line: 95
  has: function setSocialSigner
  says: setSocialSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x331f75d8858ba31105182626eb2d0cb4612a3ca0'
  fn: socialSigner()(address)
  is: '0xdbeeb9a1d6b6398316c84297eab8e934fd039c1a'
  says: The signer it keeps in storage is 0xdbeeb9a1d6b6398316c84297eab8e934fd039c1a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdbeeb9a1d6b6398316c84297eab8e934fd039c1a'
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

SocialFeeRegistry accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSocialSigner changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0x331f75d8858ba31105182626eb2d0cb4612a3ca0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSocialSigner](https://etherscan.io/address/0x331f75d8858ba31105182626eb2d0cb4612a3ca0#code) changes the signer; only the owner can call it.
- The signer at the block is [0xdbee…9c1a](https://etherscan.io/address/0xdbeeb9a1d6b6398316c84297eab8e934fd039c1a), an account without code.

## Reviewer notes

### Mechanism

claim (src/SocialFeeRegistry.sol, line 142) recovers a signer on line 149 and tests it on line 149 against the signer it keeps in storage (socialSigner() returns 0xdbeeb9a1d6b6398316c84297eab8e934fd039c1a). Neither isValidSignature selector is in the code, so that account is never asked. setSocialSigner (src/SocialFeeRegistry.sol, line 95) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
