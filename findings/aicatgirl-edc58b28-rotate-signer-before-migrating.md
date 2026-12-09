---
id: aicatgirl-edc58b28-rotate-signer-before-migrating
format: 2
title: 'AICatgirl: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The allowlist sale has ended. If the owner reopens it, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedc58b286fd420cc479f101fc1e5e972e4659f27'
  name: AICatgirl
  code: verified
  code_url: https://etherscan.io/address/0xedc58b286fd420cc479f101fc1e5e972e4659f27#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc559a51505167df292d786c4074887f44a1b842e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xedc58b286fd420cc479f101fc1e5e972e4659f27'
  file: src/AICatgirl.sol
  line: 66
  has: if (signedHash.recover(signature) != mintSigner) revert InvalidSignature();
  says: AllowlistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xedc58b286fd420cc479f101fc1e5e972e4659f27'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xedc58b286fd420cc479f101fc1e5e972e4659f27'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xedc58b286fd420cc479f101fc1e5e972e4659f27'
  file: src/AICatgirl.sol
  line: 108
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xedc58b286fd420cc479f101fc1e5e972e4659f27'
  fn: mintSigner()(address)
  is: '0xc559a51505167df292d786c4074887f44a1b842e'
  says: The signer it keeps in storage is 0xc559a51505167df292d786c4074887f44a1b842e at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xc559a51505167df292d786c4074887f44a1b842e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sale-condition
  source: '0xedc58b286fd420cc479f101fc1e5e972e4659f27'
  file: 'src/AICatgirl.sol'
  line: 60
  has: 'if (saleState != SaleStates.ALLOWLIST) revert InvalidSaleState();'
  says: AllowlistMint, which checks the signature, runs only in the allowlist stage
  for:
  - what
  - justification
  - notes
- id: sale-flag
  call: '0xedc58b286fd420cc479f101fc1e5e972e4659f27'
  fn: 'saleState()(uint8)'
  is: 2
  says: The sale stage is PUBLIC at the block, so signed allowlist mints revert
  for:
  - what
  - evidence-2
  - notes
- id: sale-setter
  source: '0xedc58b286fd420cc479f101fc1e5e972e4659f27'
  file: 'src/AICatgirl.sol'
  lines:
  - 55
  - 56
  has: 'function setSaleState(SaleStates _saleState) external onlyOwner {'
  says: The owner can set the sale stage back to the allowlist
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xedc58b286fd420cc479f101fc1e5e972e4659f27'
  fn: 'owner()(address)'
  is: '0xc559a51505167df292d786c4074887f44a1b842e'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AllowlistMint recovers with ECDSA against mintSigner and requires the ALLOWLIST stage (line 60); saleState() is 2, PUBLIC; the owner can set it back with setSaleState (line 55). Every claim is backed."
  claims: "e8fffab4c139169e842d459510272912e20ad1bf50c2fb004bdf5a333f452378"
related: []
---

## What happens

AICatgirl checks the stored signer's ECDSA signature for allowlist mints, but the sale is in its public stage. The owner can reopen the allowlist; then a signer that takes real code breaks those mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [AllowlistMint](https://etherscan.io/address/0xedc58b286fd420cc479f101fc1e5e972e4659f27#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintSigner and setSaleState](https://etherscan.io/address/0xedc58b286fd420cc479f101fc1e5e972e4659f27#code) change the signer and reopen the allowlist sale, which has ended; only the owner can call them.
- The signer at the block is [0xc559…842e](https://etherscan.io/address/0xc559a51505167df292d786c4074887f44a1b842e), an account without code.

## Reviewer notes

### Mechanism

AllowlistMint (src/AICatgirl.sol, line 59) recovers a signer on line 66 and tests it on line 66 against the signer it keeps in storage (mintSigner() returns 0xc559a51505167df292d786c4074887f44a1b842e). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (src/AICatgirl.sol, line 108) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState() is 2 (PUBLIC), so AllowlistMint, which recovers at line 66, reverts at line 60; testSignature is a view that moves nothing. The owner, an account without code that has sent transactions, can set the stage back with setSaleState (line 55); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
