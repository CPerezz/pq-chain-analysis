---
id: dreamlands-e26f2c35-rotate-signer-before-migrating
format: 2
title: 'Dreamlands: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist and free mints are off. If the owner or its developer reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef'
  name: Dreamlands
  code: verified
  code_url: https://etherscan.io/address/0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef#code
  copies: 1
  admin: '0xb222ae2dc3fa62cfea005e5d56fa1c5abc894c4b'
value:
  usd: 1011
  basis: held
activity:
  txs_90d: 105
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef'
  file: Dreamlands.sol
  line: 1811
  has: return _signerAddress == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: matchSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef'
  file: Dreamlands.sol
  line: 1854
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x8d83b02296cd8ac7d8fac3314188e54900315f05'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef'
  file: 'Dreamlands.sol'
  line: 1770
  has: 'require(whitelistStarted || freeStarted, "MINT_NOT_STARTED");'
  says: 'mintWhitelist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef'
  fn: 'whitelistStarted()(bool)'
  is: false
  says: 'whitelistStarted at the block: mintWhitelist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef'
  file: 'Dreamlands.sol'
  lines: [1846, 1847]
  has: 'function setWhitelistStarted(bool _hasStarted) external onlyOwnerOrDev { whitelistStarted = _hasStarted;'
  says: 'the owner or its developer can start one with setWhitelistStarted'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef'
  fn: 'owner()(address)'
  is: '0xb222ae2dc3fa62cfea005e5d56fa1c5abc894c4b'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-flag-2
  call: '0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef'
  fn: 'freeStarted()(bool)'
  is: false
  says: 'the free mint has not started'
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
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist is shut at the block (Dreamlands.sol:1770); the owner or its developer can reopen it with setWhitelistStarted (line 1846)."
  claims: "518a0dc9421687e6cf33ee2834cf904b4aa522ac46fbf8fd682ee3e0a8ada87b"
related: []
---

## What happens

Dreamlands's mintWhitelist checks the stored signer's ECDSA signature and is shut at the block: neither the whitelist nor the free mint has started. If the owner or its developer reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [matchSigner](https://etherscan.io/address/0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setWhitelistStarted](https://etherscan.io/address/0xe26f2c3547123b5fdae0bfd52419d71bdfb0c4ef#code) change the signer and reopen mintWhitelist, which is shut at the block.
- The address recovered in its latest signature check on record is [0x8d83…5f05](https://etherscan.io/address/0x8d83b02296cd8ac7d8fac3314188e54900315f05), an account without code.

## Reviewer notes

### Mechanism

matchSigner (Dreamlands.sol, line 1810) recovers a signer on line 1811 and tests it on line 1811 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (Dreamlands.sol, line 1854) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistStarted() and freeStarted() are false, so mintWhitelist reverts at line 1770. The owner, an account without code that has sent transactions, or its developer can start them with setWhitelistStarted (line 1846) or setFreeStarted; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
