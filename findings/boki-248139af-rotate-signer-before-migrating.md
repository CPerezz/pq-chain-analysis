---
id: boki-248139af-rotate-signer-before-migrating
format: 2
title: 'Boki: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The public sale is not on. If the owner sets the public stage, a signer with real code breaks public mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7'
  name: Boki
  code: verified
  code_url: https://etherscan.io/address/0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xec55f60f305bfe7874e43df5d5b45ef11e3343d3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 415
impact: liveness
action: Replace the signer with setPublicMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7'
  file: src/Boki.sol
  line: 201
  has: require(signedHash.recover(_signature) == publicMintSigner, "NOT FROM BOKI FRONTEND");
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7'
  file: src/Boki.sol
  line: 189
  has: function setPublicMintSigner
  says: setPublicMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7'
  fn: publicMintSigner()(address)
  is: '0x91040fce32c36400a746c71bb899787ac532c335'
  says: The signer it keeps in storage is 0x91040fce32c36400a746c71bb899787ac532c335 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x91040fce32c36400a746c71bb899787ac532c335'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7'
  file: 'src/Boki.sol'
  line: 152
  has: 'require(saleStatus == SaleStatus.PUBLIC || saleStatus == SaleStatus.FINAL, "BIRTH OF BOKI IS NOT ON");'
  says: bokiBirth, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7'
  fn: 'saleStatus()(uint8)'
  is: 1
  says: At the block saleStatus() is 1, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7'
  file: 'src/Boki.sol'
  lines:
  - 98
  - 99
  has: 'function setSaleStatus(SaleStatus _status) external onlyOwner {'
  says: The owner can set the public stage with setSaleStatus
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7'
  fn: 'owner()(address)'
  is: '0xec55f60f305bfe7874e43df5d5b45ef11e3343d3'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(saleStatus == SaleStatus.PUBLIC || saleStatus == SaleStatus.FINAL, \"BIRTH ) that fails at the block ( fn: 'saleStatus()(uint8)'  is: 1 ); the owner, an account without code, can reopen it ('function setSaleStatus(SaleStatus _status) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "f7461c5281fc5be19b85dc0f6213dec2bfefdd489658604289af9f8b2753f192"
related: []
---

## What happens

Boki checks the signer's ECDSA signature for public mints, but the sale is in its Dreamers stage. The owner can set the public stage; then a signer that takes real code breaks public mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validateSignature](https://etherscan.io/address/0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPublicMintSigner and setSaleStatus](https://etherscan.io/address/0x248139afb8d3a2e16154fbe4fb528a3a214fd8e7#code) change the signer and set the public stage, which is not on; only the owner can call them.
- The signer at the block is [0x9104…c335](https://etherscan.io/address/0x91040fce32c36400a746c71bb899787ac532c335), an account without code.

## Reviewer notes

### Mechanism

validateSignature (src/Boki.sol, line 194) recovers a signer on line 201 and tests it on line 201 against the signer it keeps in storage (publicMintSigner() returns 0x91040fce32c36400a746c71bb899787ac532c335). Neither isValidSignature selector is in the code, so that account is never asked. setPublicMintSigner (src/Boki.sol, line 189) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 1, DREAMERS, so bokiBirth, the signed entry, reverts at line 152. The owner, an account without code that has sent transactions, can set the public stage with setSaleStatus (line 98); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
