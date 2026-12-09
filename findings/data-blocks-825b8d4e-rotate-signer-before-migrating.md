---
id: data-blocks-825b8d4e-rotate-signer-before-migrating
format: 2
title: 'DATA_BLOCKS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The public mint date is not set at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x825b8d4e1432ccbc5ab2bc24c9e65f0434dcaf37'
  name: DATA_BLOCKS
  code: verified
  code_url: https://etherscan.io/address/0x825b8d4e1432ccbc5ab2bc24c9e65f0434dcaf37#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9a21be2964180254724a3a48b68608463175bde1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Replace the signer with setValidatorAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x825b8d4e1432ccbc5ab2bc24c9e65f0434dcaf37'
  file: contracts/DATA_BLOCK.sol
  line: 96
  has: require(validatorAddress == ecrecover(hash, v, r, s), "signature is wrong!!");
  says: mintPublicWithASH recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x825b8d4e1432ccbc5ab2bc24c9e65f0434dcaf37'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x825b8d4e1432ccbc5ab2bc24c9e65f0434dcaf37'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x825b8d4e1432ccbc5ab2bc24c9e65f0434dcaf37'
  file: contracts/DATA_BLOCK.sol
  line: 267
  has: function setValidatorAddress
  says: setValidatorAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xfb7208607746ff13c166d1009996531393edca49'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x825b8d4e1432ccbc5ab2bc24c9e65f0434dcaf37'
  file: 'DATA_BLOCK.sol'
  line: 80
  has: 'require(mintPublicActiveTs != 0, "public mint date is not set");'
  says: 'mintPublicWithASH reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x825b8d4e1432ccbc5ab2bc24c9e65f0434dcaf37'
  fn: 'mintPublicActiveTs()(uint256)'
  is: 0
  says: 'mintPublicActiveTs at the block: mintPublicWithASH is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x825b8d4e1432ccbc5ab2bc24c9e65f0434dcaf37'
  file: 'DATA_BLOCK.sol'
  lines: [229, 231]
  has: 'function activatePublicMint(uint256 _mintPublicActiveTs) external onlyOwner { require(mintPublicActiveTs == 0, "Already activated"); mintPublicActiveTs = _mintPublicActiveTs;'
  says: 'the owner can set it with activatePublicMint'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x825b8d4e1432ccbc5ab2bc24c9e65f0434dcaf37'
  fn: 'owner()(address)'
  is: '0x9a21be2964180254724a3a48b68608463175bde1'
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
  note: "tools/verify_card.py, another model, from --prepare: mintPublicWithASH is shut at the block (mintPublicActiveTs() read; DATA_BLOCK.sol:80); the owner can reopen it with activatePublicMint (line 229); recovery against the signer, no 1271 selector."
  claims: "ac0a1ff310a0f8307c19f3fe28514508f7358a8ae132546730c59acd33ca174f"
related: []
---

## What happens

DATA_BLOCKS's mintPublicWithASH checks the stored signer's ECDSA signature and is shut at the block: the public mint date is not set. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [mintPublicWithASH](https://etherscan.io/address/0x825b8d4e1432ccbc5ab2bc24c9e65f0434dcaf37#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidatorAddress and activatePublicMint](https://etherscan.io/address/0x825b8d4e1432ccbc5ab2bc24c9e65f0434dcaf37#code) change the signer and reopen mintPublicWithASH, which is shut at the block.
- The address recovered in its latest signature check on record is [0xfb72…ca49](https://etherscan.io/address/0xfb7208607746ff13c166d1009996531393edca49), an account without code.

## Reviewer notes

### Mechanism

mintPublicWithASH (contracts/DATA_BLOCK.sol, line 79) recovers a signer on line 96 and tests it on line 96 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setValidatorAddress (contracts/DATA_BLOCK.sol, line 267) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintPublicActiveTs() is 0 at the block, so mintPublicWithASH reverts (line 80). The owner, an account without code that has sent transactions, can set it with activatePublicMint (line 229); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
