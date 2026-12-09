---
id: booster-bf35b374-rotate-signer-before-migrating
format: 2
title: 'Booster: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf35b3748d96ba5be15e6ceb66461cc0b7b08c7c'
  name: Booster
  code: verified
  code_url: https://etherscan.io/address/0xbf35b3748d96ba5be15e6ceb66461cc0b7b08c7c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x45b5a5a7d305ade28ffbc3dffe72a2d3dde642d9'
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
  source: '0xbf35b3748d96ba5be15e6ceb66461cc0b7b08c7c'
  file: contracts/Booster.sol
  line: 81
  has: address recoveredSigner = messageHash.recover(signature);
  says: boost recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbf35b3748d96ba5be15e6ceb66461cc0b7b08c7c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbf35b3748d96ba5be15e6ceb66461cc0b7b08c7c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbf35b3748d96ba5be15e6ceb66461cc0b7b08c7c'
  file: contracts/Booster.sol
  line: 82
  has: require(recoveredSigner == signer, "Invalid signature.");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xbf35b3748d96ba5be15e6ceb66461cc0b7b08c7c'
  file: contracts/Booster.sol
  line: 187
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbf35b3748d96ba5be15e6ceb66461cc0b7b08c7c'
  fn: signer()(address)
  is: '0xf28badc5cbce790ff10eb9567fd9f2223c473c21'
  says: The signer it keeps in storage is 0xf28badc5cbce790ff10eb9567fd9f2223c473c21 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf28badc5cbce790ff10eb9567fd9f2223c473c21'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: boost recovers with ECDSA (Booster.sol:81) and requires the stored signer (:82); setSigner (:187) is onlyOwner; signer 0xf28b\u20263c21 has no code; neither 1271 selector is present."
  claims: "98bcc9910d8064e69df7ca02db9ded1788ef7aff56db9fb24b45ee81dacf1397"
related: []
---

## What happens

Booster accepts a call to boost only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [boost](https://etherscan.io/address/0xbf35b3748d96ba5be15e6ceb66461cc0b7b08c7c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xbf35b3748d96ba5be15e6ceb66461cc0b7b08c7c#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf28b…3c21](https://etherscan.io/address/0xf28badc5cbce790ff10eb9567fd9f2223c473c21), an account without code.

## Reviewer notes

### Mechanism

boost (contracts/Booster.sol, line 64) recovers a signer on line 81 and tests it on line 82 against the signer it keeps in storage (signer() returns 0xf28badc5cbce790ff10eb9567fd9f2223c473c21). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Booster.sol, line 187) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
