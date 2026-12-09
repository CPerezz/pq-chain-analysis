---
id: famousfuckingfrens-5308ae1a-rotate-signer-before-migrating
format: 2
title: 'FamousFuckingFrens: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist sale is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5308ae1a272e87cb5b09d1b09492a414148b71a1'
  name: FamousFuckingFrens
  code: verified
  code_url: https://etherscan.io/address/0x5308ae1a272e87cb5b09d1b09492a414148b71a1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0ab004d4562e3a4f3fb39399e76dcf121864fc62'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Replace the signer with setSignatureAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5308ae1a272e87cb5b09d1b09492a414148b71a1'
  file: contracts/FamousFuckingFrens.sol
  line: 89
  has: return _signatureAddress == hash.recover(signature);
  says: matchAddresSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5308ae1a272e87cb5b09d1b09492a414148b71a1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5308ae1a272e87cb5b09d1b09492a414148b71a1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5308ae1a272e87cb5b09d1b09492a414148b71a1'
  file: contracts/FamousFuckingFrens.sol
  line: 91
  has: function setSignatureAddress
  says: setSignatureAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x5308ae1a272e87cb5b09d1b09492a414148b71a1'
  file: 'FamousFuckingFrens.sol'
  line: 62
  has: 'require( !_pausedWL, "1" );'
  says: 'AlistersOnly reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x5308ae1a272e87cb5b09d1b09492a414148b71a1'
  fn: '_pausedWL()(bool)'
  is: true
  says: '_pausedWL at the block: AlistersOnly is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x5308ae1a272e87cb5b09d1b09492a414148b71a1'
  file: 'FamousFuckingFrens.sol'
  lines: [129, 130]
  has: 'function pauseWhitelist(bool val) public onlyOwner { _pausedWL = val;'
  says: 'the owner can unpause it with pauseWhitelist'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x5308ae1a272e87cb5b09d1b09492a414148b71a1'
  fn: 'owner()(address)'
  is: '0x0ab004d4562e3a4f3fb39399e76dcf121864fc62'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AlistersOnly is shut at the block (_pausedWL() read; FamousFuckingFrens.sol:62); the owner can reopen it with pauseWhitelist (line 129); recovery against the signer, no 1271 selector."
  claims: "3d901431421b51e65c3c35ca09d1265c28ccb6625f452c270ffb6514e6dcf0fe"
related: []
---

## What happens

FamousFuckingFrens's AlistersOnly checks the stored signer's ECDSA signature, and at the block AlistersOnly is shut: the whitelist sale is paused. The owner can unpause it; then a signer that takes real code breaks AlistersOnly. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSignature](https://etherscan.io/address/0x5308ae1a272e87cb5b09d1b09492a414148b71a1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureAddress](https://etherscan.io/address/0x5308ae1a272e87cb5b09d1b09492a414148b71a1#code) changes the signer; only the owner can call it.
- At the block the whitelist sale is paused; the owner can unpause it with [pauseWhitelist](https://etherscan.io/address/0x5308ae1a272e87cb5b09d1b09492a414148b71a1#code).

## Reviewer notes

### Mechanism

matchAddresSignature (contracts/FamousFuckingFrens.sol, line 88) recovers a signer on line 89 and tests it on line 89 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignatureAddress (contracts/FamousFuckingFrens.sol, line 91) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _pausedWL() is true at the block, so AlistersOnly reverts (line 62). The owner, an account without code that has sent transactions, can unpause it with pauseWhitelist (line 129); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
