---
id: winkgene-a341a402-rotate-signer-before-migrating
format: 2
title: 'WINKGENE: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa341a4024daa500e5a6705590ba8c37873213661'
  name: WINKGENE
  code: verified
  code_url: https://etherscan.io/address/0xa341a4024daa500e5a6705590ba8c37873213661#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6891fee0afacee8d62ce94c38c36ad273181908e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMinter before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa341a4024daa500e5a6705590ba8c37873213661'
  file: WINKGENE.sol
  line: 2312
  has: require(recoverSigner(hash, signature) == MINTER, "Wrong signature");
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa341a4024daa500e5a6705590ba8c37873213661'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa341a4024daa500e5a6705590ba8c37873213661'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa341a4024daa500e5a6705590ba8c37873213661'
  file: WINKGENE.sol
  line: 2266
  has: function setMinter
  says: setMinter changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa341a4024daa500e5a6705590ba8c37873213661'
  fn: MINTER()(address)
  is: '0xf8c9d0b2204715c70d63bb79be4d3fb54dd5f844'
  says: The signer it keeps in storage is 0xf8c9d0b2204715c70d63bb79be4d3fb54dd5f844 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf8c9d0b2204715c70d63bb79be4d3fb54dd5f844'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presaleMint checks recoverSigner(...) == MINTER (WINKGENE.sol:2312) with no 1271 path; owner-only setMinter (2266) replaces it; MINTER 0xf8c9\u2026f844 has no code at the block"
  claims: "67706c6dd855f1e9e20bc01796de3011481afbb886e0851a228dd56f999ef497"
related: []
---

## What happens

WINKGENE accepts a call to presaleMint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMinter changes the signer.

## Evidence

- [presaleMint](https://etherscan.io/address/0xa341a4024daa500e5a6705590ba8c37873213661#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMinter](https://etherscan.io/address/0xa341a4024daa500e5a6705590ba8c37873213661#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf8c9…f844](https://etherscan.io/address/0xf8c9d0b2204715c70d63bb79be4d3fb54dd5f844), an account without code.

## Reviewer notes

### Mechanism

presaleMint (WINKGENE.sol, line 2299) recovers a signer on line 2312 and tests it on line 2312 against the signer it keeps in storage (MINTER() returns 0xf8c9d0b2204715c70d63bb79be4d3fb54dd5f844). Neither isValidSignature selector is in the code, so that account is never asked. setMinter (WINKGENE.sol, line 2266) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
