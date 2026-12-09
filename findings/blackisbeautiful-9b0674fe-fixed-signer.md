---
id: blackisbeautiful-9b0674fe-fixed-signer
format: 2
title: 'BlackIsBeautiful: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: Both signed sales are off. If the owner turns them on, a signer with real code breaks allowlist and ambassador mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  name: BlackIsBeautiful
  code: verified
  code_url: https://etherscan.io/address/0x9b0674fe9c91414378a5dfafb3376775a65cdeba#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: BlackIsBeautiful.sol
  line: 122
  has: return recoverSigner(ethSignedMessageHash, signature) == ALLOWLIST_SIGNER;
  says: isAllowlisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: BlackIsBeautiful.sol
  line: 58
  has: address public constant ALLOWLIST_SIGNER = 0x8430e0B7be3315735C303b82E4471D59AC152Aa5;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  fn: ALLOWLIST_SIGNER()(address)
  is: '0x8430e0b7be3315735c303b82e4471d59ac152aa5'
  says: A signer fixed at deployment is 0x8430e0b7be3315735c303b82e4471d59ac152aa5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8430e0b7be3315735c303b82e4471d59ac152aa5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: 'BlackIsBeautiful.sol'
  line: 176
  has: 'require(!salePaused && enableAllowlistSale, "Sale Paused");'
  says: allowlistMintNFT, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  fn: 'enableAllowlistSale()(bool)'
  is: false
  says: At the block enableAllowlistSale() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: 'BlackIsBeautiful.sol'
  lines:
  - 366
  - 367
  has: 'function setEnableAllowlistSale(bool _enableAllowlistSale) public onlyOwner {'
  says: The owner can turn them on with setEnableAllowlistSale
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  fn: 'owner()(address)'
  is: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: amb-condition
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: 'BlackIsBeautiful.sol'
  line: 206
  has: 'require(!salePaused && enableAmbassadorSale, "Sale Paused");'
  says: ambassadorMintNFT, the other signed entry, needs its sale enabled
  for:
  - what
  - evidence-2
  - notes
- id: amb-state
  call: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  fn: 'enableAmbassadorSale()(bool)'
  is: false
  says: At the block the ambassador sale is off too
  for:
  - what
  - evidence-2
  - notes
- id: amb-setter
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: 'BlackIsBeautiful.sol'
  lines:
  - 370
  - 371
  has: 'function setEnableAmbassadorSale(bool _enableAmbassadorSale) public onlyOwner {'
  says: The owner can turn the ambassador sale on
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
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(!salePaused && enableAllowlistSale, \"Sale Paused\");') that fails at the block ( fn: 'enableAllowlistSale()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setEnableAllowlistSale(bool _enableAllowlistSale) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "f58dbcd5613c05f4b12e680a3d5bb8067ae3b6cc8753e143e26a9fc62f5c9088"
related: []
---

## What happens

BlackIsBeautiful checks the signer's ECDSA signature for allowlist and ambassador mints, but both signed sales are off. The owner can turn them on; then a signer that takes real code breaks allowlist and ambassador mints. EIP-7702 delegations still work.

## Evidence

- [isAllowlisted](https://etherscan.io/address/0x9b0674fe9c91414378a5dfafb3376775a65cdeba#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x9b0674fe9c91414378a5dfafb3376775a65cdeba#code) and nothing rewrites it; both signed sales are off, and the owner can turn them on.
- The signer at the block is [0x8430…2aa5](https://etherscan.io/address/0x8430e0b7be3315735c303b82e4471d59ac152aa5), an account without code.

## Reviewer notes

### Mechanism

isAllowlisted (BlackIsBeautiful.sol, line 119) recovers a signer on line 122 and tests it on line 122 against a signer fixed at deployment (ALLOWLIST_SIGNER() returns 0x8430e0b7be3315735c303b82e4471d59ac152aa5). Neither isValidSignature selector is in the code, so that account is never asked. ALLOWLIST_SIGNER is written on line 58 of BlackIsBeautiful.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: enableAllowlistSale() is false, so allowlistMintNFT, the signed entry, reverts at line 176. The owner, an account without code that has sent transactions, can turn them on with setEnableAllowlistSale (line 366); the path is not closed for good. ambassadorMintNFT, the other signed entry, needs enableAmbassadorSale (line 206), which is false; setEnableAmbassadorSale (line 370) turns it on. The allowlist sale also has an end time the owner can reset (line 383).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
