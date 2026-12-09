---
id: auctionhouse-1802af5b-rotate-signer-before-migrating
format: 2
title: 'AuctionHouse: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The allowlist window has ended. If the owner reopens it, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  name: AuctionHouse
  code: verified
  code_url: https://etherscan.io/address/0x1802af5b824c6942fc9a55ef53885d963509cca4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAllowlistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: contracts/artist/common/AuctionHouse.sol
  line: 496
  has: address signerAddress = ECDSA.recover(message, _signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: contracts/artist/common/AuctionHouse.sol
  line: 498
  has: return (signerAddress != address(0) && signerAddress == allowlistSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: contracts/artist/common/AuctionHouse.sol
  line: 330
  has: function setAllowlistSigner
  says: setAllowlistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  fn: allowlistSigner()(address)
  is: '0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91'
  says: The signer it keeps in storage is 0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: AuctionHouse.sol
  line: 596
  has: require(block.timestamp >= allowListStartDateTime && block.timestamp <= allowListEndDateTime, 'Outside allowlist window');
  says: An allowlist mint admitted by signature must fall inside the allowlist window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-ended
  call: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  fn: allowListEndDateTime()(uint256)
  is: 0
  says: The allowlist window ends at time zero, so signed allowlist mints revert at the block
  for:
  - what
  - evidence-3
  - notes
- id: window-setter
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: AuctionHouse.sol
  lines:
  - 315
  - 319
  has: function setTimes(uint256 allowListStart, uint256 _duration) public onlyOwner {
  says: The owner can set new allowlist times
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  fn: owner()(address)
  is: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  says: The owner is an account without code that can reopen the window
  for:
  - what
  - action
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature recovers via ECDSA (line 496) and compares to stored allowlistSigner (line 498), no 1271 selector; setAllowlistSigner is onlyAdmin, admin a live EOA; signer has no code"
  claims: "b62ea75c8b0e89fbfb18ccb4d253283e4448a4d3ff1ff4642af451e4a707cfd0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed allowlist mints need the allowlist window (AuctionHouse.sol:596) and allowListEndDateTime() is 0; the owner can reopen it with setTimes (line 315)."
  claims: "22cfbe9498dcd40e0233abd5dccbe3e920581933ad234f1eeb4941d87d9423fd"
related: []
---

## What happens

AuctionHouse checks the stored signer's ECDSA signature for allowlist mints, but the allowlist window has ended. The owner can set new times; then a signer that takes real code breaks allowlist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x1802af5b824c6942fc9a55ef53885d963509cca4#code) recovers the signature with ECDSA against the stored signer; allowlist mints that use it must fall inside the allowlist window.
- [setAllowlistSigner and setTimes](https://etherscan.io/address/0x1802af5b824c6942fc9a55ef53885d963509cca4#code) replace the signer and set new times; a role holder and the owner can call them.
- The allowlist window ends at time zero. The signer is [0xa8ea…fb91](https://etherscan.io/address/0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/artist/common/AuctionHouse.sol, line 490) recovers a signer on line 496 and tests it on line 498 against the signer it keeps in storage (allowlistSigner() returns 0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91). Neither isValidSignature selector is in the code, so that account is never asked. setAllowlistSigner (contracts/artist/common/AuctionHouse.sol, line 330) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowListEndDateTime() is 0, so the window checks on lines 560 and 596 fail. The owner, an account without code that has sent transactions, can set new times with setTimes (line 315); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the ended allowlist window and the owner's way to reopen it; migration notice and rating stand.
