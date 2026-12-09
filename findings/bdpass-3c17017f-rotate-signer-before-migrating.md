---
id: bdpass-3c17017f-rotate-signer-before-migrating
format: 2
title: 'BDPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The claim period has ended. If the owner sets a new end time, a signer with real code breaks pass claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c17017f5a584628cf8cb579a38455dbbf3f93e7'
  name: BDPass
  code: verified
  code_url: https://etherscan.io/address/0x3c17017f5a584628cf8cb579a38455dbbf3f93e7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x105195be68a677d80303b9962b309a30def24783'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3c17017f5a584628cf8cb579a38455dbbf3f93e7'
  file: contracts/BDPass.sol
  line: 89
  has: address signer = ecrecover(digest, vSig, rSig, sSig);
  says: claimPass recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3c17017f5a584628cf8cb579a38455dbbf3f93e7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3c17017f5a584628cf8cb579a38455dbbf3f93e7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3c17017f5a584628cf8cb579a38455dbbf3f93e7'
  file: contracts/BDPass.sol
  line: 90
  has: require(signer == owner(), "Signature is not from the owner");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x3c17017f5a584628cf8cb579a38455dbbf3f93e7'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3c17017f5a584628cf8cb579a38455dbbf3f93e7'
  fn: owner()(address)
  is: '0x105195be68a677d80303b9962b309a30def24783'
  says: Its owner is 0x105195be68a677d80303b9962b309a30def24783 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x105195be68a677d80303b9962b309a30def24783'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x3c17017f5a584628cf8cb579a38455dbbf3f93e7'
  file: 'contracts/BDPass.sol'
  line: 80
  has: 'require(block.timestamp < claimUntil, "Claim period has been ended");'
  says: claimPass, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x3c17017f5a584628cf8cb579a38455dbbf3f93e7'
  fn: 'claimUntil()(uint256)'
  is: 1634000400
  says: At the block claimUntil() is 1634000400, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x3c17017f5a584628cf8cb579a38455dbbf3f93e7'
  file: 'contracts/BDPass.sol'
  lines:
  - 39
  - 40
  has: 'function setClaimUntil(uint256 _claimUntil) external onlyOwner {'
  says: The owner can set a new end time with setClaimUntil
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x3c17017f5a584628cf8cb579a38455dbbf3f93e7'
  fn: 'owner()(address)'
  is: '0x105195be68a677d80303b9962b309a30def24783'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(block.timestamp < claimUntil, \"Claim period has been ended\");') that fails at the block ( fn: 'claimUntil()(uint256)'  is: 1634000400 ); the owner, an account without code, can reopen it ('function setClaimUntil(uint256 _claimUntil) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "d00e830d0d55828cd6e22e7f7139abb2023f7b1ef52047226c9de25f260a56c1"
related: []
---

## What happens

BDPass checks the signer's ECDSA signature for pass claims, but the claim period ended in October 2021. The owner can set a new end time; then a signer that takes real code breaks pass claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claimPass](https://etherscan.io/address/0x3c17017f5a584628cf8cb579a38455dbbf3f93e7#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setClaimUntil](https://etherscan.io/address/0x3c17017f5a584628cf8cb579a38455dbbf3f93e7#code) change the signer and set a new claim deadline; the period ended in October 2021.
- The signer at the block is [0x1051…4783](https://etherscan.io/address/0x105195be68a677d80303b9962b309a30def24783), an account without code.

## Reviewer notes

### Mechanism

claimPass (contracts/BDPass.sol, line 74) recovers a signer on line 89 and tests it on line 90 against its owner (owner() returns 0x105195be68a677d80303b9962b309a30def24783). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimUntil() is 1634000400, a time in October 2021, so claimPass, the signed entry, reverts at line 80. The owner, an account without code that has sent transactions, can set a new end time with setClaimUntil (line 39); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
