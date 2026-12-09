---
id: presale-617ba4b5-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e#code
  copies: 3
  family: 7b2ad47634985acea10cae6dc1fa1678
  upgradeable: 'no'
  admin: '0xe733a9b6db083c6219d18c25b90ad49f4e91509a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  file: contracts/PreSale.sol
  line: 828
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  file: contracts/PreSale.sol
  line: 326
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  fn: signerWallet()(address)
  is: '0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5'
  says: The signer it keeps in storage is 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: PreSale.sol:828 compares ECDSA.recover with the stored signerWallet (0x8002\u2026b9d5, no code) and has no 1271 selector; the owner can call changeSigner (line 326) to replace it."
  claims: "d10b14265b75f7d24798f280c8db7218330b29fd7eb0cd2da8cffd268a436706"
related: []
---

## What happens

PreSale checks an ECDSA signature in _verifyMessage and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8002…b9d5](https://etherscan.io/address/0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 827) recovers a signer on line 828 and tests it on line 828 against the signer it keeps in storage (signerWallet() returns 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 326) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
