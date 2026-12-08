---
id: xautstaking-945ce8ba-rotate-signer-before-migrating
format: 2
title: 'XautStaking: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  name: XautStaking
  code: verified
  code_url: https://etherscan.io/address/0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  file: contracts/XautStaking.sol
  line: 121
  has: address recovered = ECDSA.recover(digest, signature);
  says: stakeWithAuth recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  file: contracts/XautStaking.sol
  line: 122
  has: require(recovered == trustedSigner, "Invalid authorization signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  file: contracts/XautStaking.sol
  line: 209
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  fn: trustedSigner()(address)
  is: '0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f'
  says: The signer it keeps in storage is 0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f'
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

XautStaking accepts a call to stakeWithAuth only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTrustedSigner changes the signer.

## Evidence

- [stakeWithAuth](https://etherscan.io/address/0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc61f…d04f](https://etherscan.io/address/0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f), an account without code.

## Reviewer notes

### Mechanism

stakeWithAuth (contracts/XautStaking.sol, line 108) recovers a signer on line 121 and tests it on line 122 against the signer it keeps in storage (trustedSigner() returns 0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (contracts/XautStaking.sol, line 209) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
