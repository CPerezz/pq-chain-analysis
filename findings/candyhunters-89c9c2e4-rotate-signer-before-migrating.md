---
id: candyhunters-89c9c2e4-rotate-signer-before-migrating
format: 2
title: 'CandyHunters: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The allowlist sale is off. If the owner turns it on, a signer with real code breaks allowlist and free mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89c9c2e4ebeff6903223b062458e11e56636f838'
  name: CandyHunters
  code: verified
  code_url: https://etherscan.io/address/0x89c9c2e4ebeff6903223b062458e11e56636f838#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0420fd416e0e6751e012329deb9fda8bef9f29e2'
value:
  usd: 146
  basis: held
activity:
  txs_90d: 105
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x89c9c2e4ebeff6903223b062458e11e56636f838'
  file: contracts/CandyHunters.sol
  line: 121
  has: return (_hash(msg.sender, quantity, alType).recover(signature) == signerAddress);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x89c9c2e4ebeff6903223b062458e11e56636f838'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x89c9c2e4ebeff6903223b062458e11e56636f838'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x89c9c2e4ebeff6903223b062458e11e56636f838'
  file: contracts/CandyHunters.sol
  line: 82
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x89c9c2e4ebeff6903223b062458e11e56636f838'
  fn: signerAddress()(address)
  is: '0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8'
  says: The signer it keeps in storage is 0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x89c9c2e4ebeff6903223b062458e11e56636f838'
  file: 'contracts/CandyHunters.sol'
  line: 135
  has: 'require(allowlistActive, "not live");'
  says: allowlistMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x89c9c2e4ebeff6903223b062458e11e56636f838'
  fn: 'allowlistActive()(bool)'
  is: false
  says: At the block allowlistActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x89c9c2e4ebeff6903223b062458e11e56636f838'
  file: 'contracts/CandyHunters.sol'
  lines:
  - 70
  - 71
  has: 'function flipAllowlistSaleState() public onlyOwnerOrManager {'
  says: The owner can turn it on with flipAllowlistSaleState
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x89c9c2e4ebeff6903223b062458e11e56636f838'
  fn: 'owner()(address)'
  is: '0x0420fd416e0e6751e012329deb9fda8bef9f29e2'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(allowlistActive, \"not live\");') that fails at the block ( fn: 'allowlistActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function flipAllowlistSaleState() public onlyOwnerOrManager {'). Every claim is backed by a check that passed on the node."
  claims: "ad5a1dab2763f2d1ccbf645b45142184e62d8cadf76bfbe29e7b5b5a1b221056"
related: []
---

## What happens

CandyHunters checks the signer's ECDSA signature for allowlist and free mints, but the allowlist sale is off. The owner can turn it on; then a signer that takes real code breaks allowlist and free mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x89c9c2e4ebeff6903223b062458e11e56636f838#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and flipAllowlistSaleState](https://etherscan.io/address/0x89c9c2e4ebeff6903223b062458e11e56636f838#code) change the signer and turn the allowlist sale on, which is off; the owner can call both.
- The signer at the block is [0x7e47…42c8](https://etherscan.io/address/0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/CandyHunters.sol, line 120) recovers a signer on line 121 and tests it on line 121 against the signer it keeps in storage (signerAddress() returns 0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/CandyHunters.sol, line 82) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowlistActive() is false, so allowlistMint, the signed entry, reverts at line 135. The owner, an account without code that has sent transactions, can turn it on with flipAllowlistSaleState (line 70); the path is not closed for good. freeMint, the other signed entry, needs allowlistActive too (line 149).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
