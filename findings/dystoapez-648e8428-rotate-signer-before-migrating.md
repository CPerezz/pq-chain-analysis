---
id: dystoapez-648e8428-rotate-signer-before-migrating
format: 2
title: 'DystoApez: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintWhitelist is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x648e8428e0104ec7d08667866a3568a72fe3898f'
  name: DystoApez
  code: verified
  code_url: https://etherscan.io/address/0x648e8428e0104ec7d08667866a3568a72fe3898f#code
  copies: 1
  admin: '0x36a356215a8781d271d0d0286b4e83086980b5ba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 73
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x648e8428e0104ec7d08667866a3568a72fe3898f'
  file: DystoApez.sol
  line: 1522
  has: return _signerAddress == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: _matchSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x648e8428e0104ec7d08667866a3568a72fe3898f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x648e8428e0104ec7d08667866a3568a72fe3898f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x648e8428e0104ec7d08667866a3568a72fe3898f'
  file: DystoApez.sol
  line: 1583
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xb354e113a2b4248dbc1a9a388e887069a05b7ff7'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x648e8428e0104ec7d08667866a3568a72fe3898f'
  file: 'DystoApez.sol'
  line: 1504
  has: 'require(preSaleStarted, "MINT_NOT_STARTED");'
  says: 'mintWhitelist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x648e8428e0104ec7d08667866a3568a72fe3898f'
  fn: 'preSaleStarted()(bool)'
  is: false
  says: 'preSaleStarted at the block: mintWhitelist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x648e8428e0104ec7d08667866a3568a72fe3898f'
  file: 'DystoApez.sol'
  lines: [1578, 1580]
  has: 'function setPreSaleStarted(bool _hasStarted) external onlyOwner { require(preSaleStarted != _hasStarted, "SALE_STARTED_ALREADY_SET"); preSaleStarted = _hasStarted;'
  says: 'the owner can turn it on with setPreSaleStarted'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x648e8428e0104ec7d08667866a3568a72fe3898f'
  fn: 'owner()(address)'
  is: '0x36a356215a8781d271d0d0286b4e83086980b5ba'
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
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist is shut at the block (preSaleStarted() read; DystoApez.sol:1504); the owner can reopen it with setPreSaleStarted (line 1578); recovery against the signer, no 1271 selector."
  claims: "cde33a69706a492fbd9e9e4701b712e850f07cebd1a55ca07feec96d7b977e22"
related: []
---

## What happens

DystoApez's mintWhitelist checks the stored signer's ECDSA signature, and at the block mintWhitelist is shut: preSaleStarted is off. The owner can turn it on; then a signer that takes real code breaks mintWhitelist. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_matchSigner](https://etherscan.io/address/0x648e8428e0104ec7d08667866a3568a72fe3898f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPreSaleStarted](https://etherscan.io/address/0x648e8428e0104ec7d08667866a3568a72fe3898f#code) change the signer and reopen mintWhitelist, which is shut at the block.
- The address recovered in its latest signature check on record is [0xb354…7ff7](https://etherscan.io/address/0xb354e113a2b4248dbc1a9a388e887069a05b7ff7), an account without code.

## Reviewer notes

### Mechanism

_matchSigner (DystoApez.sol, line 1521) recovers a signer on line 1522 and tests it on line 1522 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (DystoApez.sol, line 1583) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleStarted() is false at the block, so mintWhitelist reverts (line 1504). The owner, an account without code that has sent transactions, can turn it on with setPreSaleStarted (line 1578); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
