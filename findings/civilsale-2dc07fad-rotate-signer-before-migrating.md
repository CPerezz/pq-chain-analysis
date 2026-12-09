---
id: civilsale-2dc07fad-rotate-signer-before-migrating
format: 2
title: 'CivilSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2dc07fad51c8788ce7345df0f5cb0890e0dfd48e'
  name: CivilSale
  code: verified
  code_url: https://etherscan.io/address/0x2dc07fad51c8788ce7345df0f5cb0890e0dfd48e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x36a9b165ef64767230a7aded71b04f0911bb1283'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2dc07fad51c8788ce7345df0f5cb0890e0dfd48e'
  file: CivilSale.sol
  line: 444
  has: return !invalidHash[_rawHash] && whitelistAdmin == hash.recover(_sig);
  says: checkWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2dc07fad51c8788ce7345df0f5cb0890e0dfd48e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2dc07fad51c8788ce7345df0f5cb0890e0dfd48e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2dc07fad51c8788ce7345df0f5cb0890e0dfd48e'
  file: CivilSale.sol
  line: 410
  has: function changeAdmin
  says: changeAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2dc07fad51c8788ce7345df0f5cb0890e0dfd48e'
  fn: whitelistAdmin()(address)
  is: '0x5e45270f41430bda2c8ebbceb827767add9ae17f'
  says: The signer it keeps in storage is 0x5e45270f41430bda2c8ebbceb827767add9ae17f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5e45270f41430bda2c8ebbceb827767add9ae17f'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 444 compares the ECDSA-recovered address with the stored whitelistAdmin (0x5e45\u2026e17f, no code), changeAdmin (line 410, onlyOwner) replaces it, and neither 1271 selector is in the bytecode."
  claims: "9a4f6fa93147b0817fd600a3d3d4b1b87fb566ca3904cac66279acc74118cd64"
related: []
---

## What happens

CivilSale checks an ECDSA signature in checkWhitelisted and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeAdmin changes the signer.

## Evidence

- [checkWhitelisted](https://etherscan.io/address/0x2dc07fad51c8788ce7345df0f5cb0890e0dfd48e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeAdmin](https://etherscan.io/address/0x2dc07fad51c8788ce7345df0f5cb0890e0dfd48e#code) changes the signer; only the owner can call it.
- The signer at the block is [0x5e45…e17f](https://etherscan.io/address/0x5e45270f41430bda2c8ebbceb827767add9ae17f), an account without code.

## Reviewer notes

### Mechanism

checkWhitelisted (CivilSale.sol, line 435) recovers a signer on line 444 and tests it on line 444 against the signer it keeps in storage (whitelistAdmin() returns 0x5e45270f41430bda2c8ebbceb827767add9ae17f). Neither isValidSignature selector is in the code, so that account is never asked. changeAdmin (CivilSale.sol, line 410) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
