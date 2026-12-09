---
id: blindauction-fc9f6be3-rotate-signer-before-migrating
format: 2
title: 'BlindAuction: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  name: BlindAuction
  code: verified
  code_url: https://etherscan.io/address/0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xebdb7dff4b27164a56441ff770c42c3138bbcb5e'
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
  source: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  file: BlindAuction.sol
  line: 962
  has: ECDSA.recover(
  says: checkValidity recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  file: BlindAuction.sol
  line: 967
  has: ) == signer,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  file: BlindAuction.sol
  line: 1019
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  fn: signer()(address)
  is: '0xd72bffc25bb9eec537b4cfef87a407aebf33cfb4'
  says: The signer it keeps in storage is 0xd72bffc25bb9eec537b4cfef87a407aebf33cfb4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd72bffc25bb9eec537b4cfef87a407aebf33cfb4'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkValidity (BlindAuction.sol:962-967) compares the ECDSA recovery with the stored signer, which has no code; the live owner (EOA, nonce 11) can replace it with setSigner (line 1019)."
  claims: "d59c008d0c8329c8ca1ef38884c107085e1951b08437450d7f06a37bc1aa5c44"
related: []
---

## What happens

BlindAuction checks an ECDSA signature in checkValidity and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [checkValidity](https://etherscan.io/address/0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7#code) changes the signer; only the owner can call it.
- The signer at the block is [0xd72b…cfb4](https://etherscan.io/address/0xd72bffc25bb9eec537b4cfef87a407aebf33cfb4), an account without code.

## Reviewer notes

### Mechanism

checkValidity (BlindAuction.sol, line 956) recovers a signer on line 962 and tests it on line 967 against the signer it keeps in storage (signer() returns 0xd72bffc25bb9eec537b4cfef87a407aebf33cfb4). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (BlindAuction.sol, line 1019) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
