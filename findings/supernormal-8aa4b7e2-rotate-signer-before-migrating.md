---
id: supernormal-8aa4b7e2-rotate-signer-before-migrating
format: 2
title: 'Supernormal: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  name: Supernormal
  code: verified
  code_url: https://etherscan.io/address/0x8aa4b7e2257b73882dfbb06fffceb09107362fdb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9e23c847198f696008dbbe5e198ffc2e19f20b48'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  file: contracts/project/supernormal/Supernormal.sol
  line: 142
  has: signer == _verifyPrivateSale(msg.sender, _limit, _kind, _signature),
  says: privateSaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  file: contracts/project/supernormal/Supernormal.sol
  line: 207
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8aa4b7e2257b73882dfbb06fffceb09107362fdb'
  fn: signer()(address)
  is: '0xf4c363b4acfb4526f236b5b8c5168e080a3128d1'
  says: The signer it keeps in storage is 0xf4c363b4acfb4526f236b5b8c5168e080a3128d1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf4c363b4acfb4526f236b5b8c5168e080a3128d1'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: privateSaleMint (Supernormal.sol:142) checks ECDSA.recover against stored signer, owner-only setSigner (line 207) replaces it; signer 0xf4c3\u202628d1 has no code at the block"
  claims: "74bc4cef874ea55778cc8dc46af5534ab2c1c7b480debc3a188ae4a4fba05813"
related: []
---

## What happens

Supernormal accepts a call to privateSaleMint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [privateSaleMint](https://etherscan.io/address/0x8aa4b7e2257b73882dfbb06fffceb09107362fdb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x8aa4b7e2257b73882dfbb06fffceb09107362fdb#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf4c3…28d1](https://etherscan.io/address/0xf4c363b4acfb4526f236b5b8c5168e080a3128d1), an account without code.

## Reviewer notes

### Mechanism

privateSaleMint (contracts/project/supernormal/Supernormal.sol, line 134) recovers a signer on line 142 and tests it on line 142 against the signer it keeps in storage (signer() returns 0xf4c363b4acfb4526f236b5b8c5168e080a3128d1). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/project/supernormal/Supernormal.sol, line 207) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
