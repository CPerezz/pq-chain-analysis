---
id: interstellarknightclub-10cbc5b7-rotate-signer-before-migrating
format: 2
title: 'InterstellarKnightClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  name: InterstellarKnightClub
  code: verified
  code_url: https://etherscan.io/address/0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8819a194919f73ca3137b39198b5b98fbe11e946'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhiteListSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  file: contracts/InterstellarKnightClub.sol
  line: 135
  has: address signer = digest.recover(signature);
  says: whitelistBuy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  file: contracts/InterstellarKnightClub.sol
  line: 137
  has: require(signer != address(0) && signer == whitelistSigner, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  file: contracts/InterstellarKnightClub.sol
  line: 94
  has: function setWhiteListSigner
  says: setWhiteListSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  fn: whitelistSigner()(address)
  is: '0xe3be995fe8cf7273b3da1e4b3ad3f9ea8b36f9c1'
  says: The signer it keeps in storage is 0xe3be995fe8cf7273b3da1e4b3ad3f9ea8b36f9c1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe3be995fe8cf7273b3da1e4b3ad3f9ea8b36f9c1'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: whitelistBuy recovers via ECDSA and compares to stored whitelistSigner (lines 135,137), no 1271 selector, owner-only setWhiteListSigner (line 94); signer 0xe3be\u2026f9c1 has no code."
  claims: "73d639c0d42c90c553166275eb0ff2d02d28656b7c1cfb8adc4a32090a0526f7"
related: []
---

## What happens

InterstellarKnightClub accepts a call to whitelistBuy only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setWhiteListSigner changes the signer.

## Evidence

- [whitelistBuy](https://etherscan.io/address/0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhiteListSigner](https://etherscan.io/address/0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99#code) changes the signer; only the owner can call it.
- The signer at the block is [0xe3be…f9c1](https://etherscan.io/address/0xe3be995fe8cf7273b3da1e4b3ad3f9ea8b36f9c1), an account without code.

## Reviewer notes

### Mechanism

whitelistBuy (contracts/InterstellarKnightClub.sol, line 125) recovers a signer on line 135 and tests it on line 137 against the signer it keeps in storage (whitelistSigner() returns 0xe3be995fe8cf7273b3da1e4b3ad3f9ea8b36f9c1). Neither isValidSignature selector is in the code, so that account is never asked. setWhiteListSigner (contracts/InterstellarKnightClub.sol, line 94) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
