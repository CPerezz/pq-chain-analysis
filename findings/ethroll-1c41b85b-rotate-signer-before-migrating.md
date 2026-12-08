---
id: ethroll-1c41b85b-rotate-signer-before-migrating
format: 2
title: 'EthRoll: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  name: EthRoll
  code: verified
  code_url: https://etherscan.io/address/0x1c41b85ba14ef6455a1e2280ca07829d3e810234#code
  copies: 1
  upgradeable: 'no'
  admin: '0x701b5b2f6bc3f74eb15daebacfc65e6eadfbb0da'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSecretSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  file: EthRoll.sol
  line: 226
  has: require (secretSigner == ecrecover(signatureHash, 27, r, s), "ECDSA signature is not valid.");
  says: placeBet recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  file: EthRoll.sol
  line: 147
  has: function setSecretSigner
  says: setSecretSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  fn: secretSigner()(address)
  is: '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  says: The signer it keeps in storage is 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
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

EthRoll accepts a call to placeBet only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSecretSigner changes the signer.

## Evidence

- [placeBet](https://etherscan.io/address/0x1c41b85ba14ef6455a1e2280ca07829d3e810234#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSecretSigner](https://etherscan.io/address/0x1c41b85ba14ef6455a1e2280ca07829d3e810234#code) changes the signer; only the owner can call it.
- The signer at the block is [0xeeee…eeee](https://etherscan.io/address/0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee), an account without code.

## Reviewer notes

### Mechanism

placeBet (EthRoll.sol, line 212) recovers a signer on line 226 and tests it on line 226 against the signer it keeps in storage (secretSigner() returns 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee). Neither isValidSignature selector is in the code, so that account is never asked. setSecretSigner (EthRoll.sol, line 147) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
