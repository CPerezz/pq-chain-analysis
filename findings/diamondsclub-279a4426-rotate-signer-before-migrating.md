---
id: diamondsclub-279a4426-rotate-signer-before-migrating
format: 2
title: 'DiamondsClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x279a4426a82283a4472b82466eb8776e3bdc4e64'
  name: DiamondsClub
  code: verified
  code_url: https://etherscan.io/address/0x279a4426a82283a4472b82466eb8776e3bdc4e64#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9979b7464b7b133cf126e8a02c8b21de17362bcd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerPublicAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x279a4426a82283a4472b82466eb8776e3bdc4e64'
  file: contracts/DiamondsClub.sol
  line: 223
  has: return keccak256(abi.encodePacked(_msgSender())).toEthSignedMessageHash().recover(v, r, s) == signerPublicAddr
  says: _isAllowlisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x279a4426a82283a4472b82466eb8776e3bdc4e64'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x279a4426a82283a4472b82466eb8776e3bdc4e64'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x279a4426a82283a4472b82466eb8776e3bdc4e64'
  file: contracts/DiamondsClub.sol
  line: 155
  has: function setSignerPublicAddress
  says: setSignerPublicAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x279a4426a82283a4472b82466eb8776e3bdc4e64'
  fn: signerPublicAddress()(address)
  is: '0xe5b379271f9182c001b9c1341a2989073a54bb19'
  says: The signer it keeps in storage is 0xe5b379271f9182c001b9c1341a2989073a54bb19 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe5b379271f9182c001b9c1341a2989073a54bb19'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 223 compares an ECDSA recovery with the stored signerPublicAddress (0xe5b3\u2026bb19, an account with no code), neither 1271 selector is in the bytecode, and the owner-only setSignerPublicAddress (line 155) replaces it."
  claims: "ffdadb13fa960a1ecef481e5a97d4e27bd8bc4d787658980b9dba056c99a7d27"
related: []
---

## What happens

DiamondsClub checks an ECDSA signature in _isAllowlisted and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerPublicAddress changes the signer.

## Evidence

- [_isAllowlisted](https://etherscan.io/address/0x279a4426a82283a4472b82466eb8776e3bdc4e64#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerPublicAddress](https://etherscan.io/address/0x279a4426a82283a4472b82466eb8776e3bdc4e64#code) changes the signer; only the owner can call it.
- The signer at the block is [0xe5b3…bb19](https://etherscan.io/address/0xe5b379271f9182c001b9c1341a2989073a54bb19), an account without code.

## Reviewer notes

### Mechanism

_isAllowlisted (contracts/DiamondsClub.sol, line 222) recovers a signer on line 223 and tests it on line 223 against the signer it keeps in storage (signerPublicAddress() returns 0xe5b379271f9182c001b9c1341a2989073a54bb19). Neither isValidSignature selector is in the code, so that account is never asked. setSignerPublicAddress (contracts/DiamondsClub.sol, line 155) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
