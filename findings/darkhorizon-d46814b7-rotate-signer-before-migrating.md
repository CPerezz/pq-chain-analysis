---
id: darkhorizon-d46814b7-rotate-signer-before-migrating
format: 2
title: 'DarkHorizon: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  name: DarkHorizon
  code: verified
  code_url: https://etherscan.io/address/0xd46814b736db3c6feed576a59e3ff140075c9e0a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd82557b15baad78052c1cb85a16eac12162e242d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 40
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  file: contracts/DarkHorizon.sol
  line: 119
  has: address signer = _recoverWallet(_msgSender(), 1, id, signature);
  says: mintPresale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  file: contracts/DarkHorizon.sol
  line: 121
  has: require(signer == _verifier, 'Unverified transaction');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  file: contracts/DarkHorizon.sol
  line: 180
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xbc2be33aa56186764e716b04a64c5aa617139cad'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  file: 'DarkHorizon.sol'
  line: 117
  has: 'require(IS_PRESALE_ACTIVE, ''PreSale is closed'');'
  says: 'mintPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  fn: 'IS_PRESALE_ACTIVE()(bool)'
  is: false
  says: 'IS_PRESALE_ACTIVE at the block: mintPresale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  file: 'DarkHorizon.sol'
  lines: [188, 192]
  has: 'function setSaleState(bool _isPresaleActive, bool _isSaleActive) public onlyOwner { IS_PRESALE_ACTIVE = _isPresaleActive;'
  says: 'the owner can open it with setSaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  fn: 'owner()(address)'
  is: '0xd82557b15baad78052c1cb85a16eac12162e242d'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: mintPresale is shut at the block (IS_PRESALE_ACTIVE() read; DarkHorizon.sol:117); the owner can reopen it with setSaleState (line 188); recovery against the signer, no 1271 selector."
  claims: "42abda8db820825464118f36f4ebc9760ad415301b0696f01b0ad41fd1c9f5fa"
related: []
---

## What happens

DarkHorizon's mintPresale checks the stored signer's ECDSA signature, and at the block mintPresale is shut: the presale is closed. The owner can open it; then a signer that takes real code breaks mintPresale. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintPresale](https://etherscan.io/address/0xd46814b736db3c6feed576a59e3ff140075c9e0a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier and setSaleState](https://etherscan.io/address/0xd46814b736db3c6feed576a59e3ff140075c9e0a#code) change the signer and reopen mintPresale, which is shut at the block.
- The address recovered in its latest signature check on record is [0xbc2b…9cad](https://etherscan.io/address/0xbc2be33aa56186764e716b04a64c5aa617139cad), an account without code.

## Reviewer notes

### Mechanism

mintPresale (contracts/DarkHorizon.sol, line 116) recovers a signer on line 119 and tests it on line 121 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/DarkHorizon.sol, line 180) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: IS_PRESALE_ACTIVE() is false at the block, so mintPresale reverts (line 117). The owner, an account without code that has sent transactions, can open it with setSaleState (line 188); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
