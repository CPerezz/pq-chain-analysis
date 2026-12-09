---
id: lottolottery-3f052a6c-rotate-signer-before-migrating
format: 2
title: 'LottoLottery: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  name: LottoLottery
  code: verified
  code_url: https://etherscan.io/address/0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  file: LottoLottery.sol
  line: 1659
  has: require(signer == ECDSA.recover(hash, v, r, s), "Invalid sig");
  says: buyTickets recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  file: LottoLottery.sol
  line: 2016
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  fn: signer()(address)
  is: '0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1'
  says: The signer it keeps in storage is 0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buyTickets checks signer == ECDSA.recover (LottoLottery.sol:1659) with no ERC-1271 path; onlyOwner updateSigner (2016) rotates it; signer 0xf5fb\u202676f1 has no code."
  claims: "5d7bc181ee5d45e06edc5050c7c11307481f4f3037ffa5defb00fb4a81b13c2c"
related: []
---

## What happens

LottoLottery accepts a call to buyTickets only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [buyTickets](https://etherscan.io/address/0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43#code) changes the signer (through setSigner); only the owner can call it.
- The signer at the block is [0xf5fb…76f1](https://etherscan.io/address/0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1), an account without code.

## Reviewer notes

### Mechanism

buyTickets (LottoLottery.sol, line 1634) recovers a signer on line 1659 and tests it on line 1659 against the signer it keeps in storage (signer() returns 0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (LottoLottery.sol, line 2006) writes it, called by updateSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
