---
id: therocks-468cea4a-rotate-signer-before-migrating
format: 2
title: 'TheRocks: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  name: TheRocks
  code: verified
  code_url: https://etherscan.io/address/0x468cea4a9a16cd82c847e24cd32c76b4104946ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcd479986d4ba2140b4e60b82cb939413925b3824'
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
  source: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  file: src/TheRocks.sol
  line: 76
  has: if (digest.recover(sig) != trustedSigner) revert BadSignature();
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  file: src/TheRocks.sol
  line: 109
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x468cea4a9a16cd82c847e24cd32c76b4104946ed'
  fn: trustedSigner()(address)
  is: '0x9f93e53d34f4db0f35edafb811fbee41afae799e'
  says: The signer it keeps in storage is 0x9f93e53d34f4db0f35edafb811fbee41afae799e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9f93e53d34f4db0f35edafb811fbee41afae799e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (src/TheRocks.sol:76) checks the ECDSA signer against stored trustedSigner 0x9f93\u2026799e (no code), with no 1271 path; the owner-only setTrustedSigner (line 109) can replace it."
  claims: "1852de5edbe7316f3159e7195280cf71b02dad6ab065c8aff675bd7977501ad5"
related: []
---

## What happens

TheRocks accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTrustedSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0x468cea4a9a16cd82c847e24cd32c76b4104946ed#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0x468cea4a9a16cd82c847e24cd32c76b4104946ed#code) changes the signer; only the owner can call it.
- The signer at the block is [0x9f93…799e](https://etherscan.io/address/0x9f93e53d34f4db0f35edafb811fbee41afae799e), an account without code.

## Reviewer notes

### Mechanism

mint (src/TheRocks.sol, line 62) recovers a signer on line 76 and tests it on line 76 against the signer it keeps in storage (trustedSigner() returns 0x9f93e53d34f4db0f35edafb811fbee41afae799e). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (src/TheRocks.sol, line 109) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
