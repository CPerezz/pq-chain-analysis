---
id: cryptopons-38d59a80-rotate-signer-before-migrating
format: 2
title: 'Cryptopons: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist and wait-list sales are off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  name: Cryptopons
  code: verified
  code_url: https://etherscan.io/address/0x38d59a8070e955d282b48ab0509f25d2a66528a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee1f0dcae931e6f94b5e5f415b01bbff69a6492d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: Cryptopons.sol
  line: 111
  has: '|| ECDSA.recover('
  says: specialMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: Cryptopons.sol
  line: 114
  has: ),  proof )  != signer
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: Cryptopons.sol
  line: 186
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  fn: signer()(address)
  is: '0x00a5bac26c0be6a598d0e524725c85ad8f188baf'
  says: The signer it keeps in storage is 0x00a5bac26c0be6a598d0e524725c85ad8f188baf at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x00a5bac26c0be6a598d0e524725c85ad8f188baf'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: 'Cryptopons.sol'
  line: 107
  has: '|| (!isStartWhiteListSale && !isStartWaitListSale)'
  says: 'specialMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  fn: 'isStartWhiteListSale()(bool)'
  is: false
  says: 'isStartWhiteListSale at the block: specialMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: 'Cryptopons.sol'
  lines: [202, 206]
  has: 'function setPausesStates(bool _isStartPublicSale,bool _isStartWhiteListSale,bool _isStartWaitListSale) external onlyOwner { isStartPublicSale = _isStartPublicSale; isStartWhiteListSale = _isStartWhiteListSale; isStartWaitListSale ='
  says: 'the owner can turn one on with setPausesStates'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  fn: 'owner()(address)'
  is: '0xee1f0dcae931e6f94b5e5f415b01bbff69a6492d'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-flag-2
  call: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  fn: 'isStartWaitListSale()(bool)'
  is: false
  says: 'the wait-list sale is off'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: specialMint is shut at the block (isStartWhiteListSale() read; Cryptopons.sol:107); the owner can reopen it with setPausesStates (line 202); recovery against the signer, no 1271 selector."
  claims: "5acabbb96912213a0bc68bd18b860bbd7083df9541f2482a2ddcc2557f0de81c"
related: []
---

## What happens

Cryptopons's specialMint checks the stored signer's ECDSA signature and is shut at the block: both the whitelist and the wait-list sales are off. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [specialMint](https://etherscan.io/address/0x38d59a8070e955d282b48ab0509f25d2a66528a3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPausesStates](https://etherscan.io/address/0x38d59a8070e955d282b48ab0509f25d2a66528a3#code) change the signer and reopen specialMint, which is shut at the block.
- The signer at the block is [0x00a5…8baf](https://etherscan.io/address/0x00a5bac26c0be6a598d0e524725c85ad8f188baf), an account without code.

## Reviewer notes

### Mechanism

specialMint (Cryptopons.sol, line 101) recovers a signer on line 111 and tests it on line 114 against the signer it keeps in storage (signer() returns 0x00a5bac26c0be6a598d0e524725c85ad8f188baf). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Cryptopons.sol, line 186) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isStartWhiteListSale() and isStartWaitListSale() are false, so specialMint reverts (line 107). The owner, an account without code that has sent transactions, can turn them on with setPausesStates (line 202); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
