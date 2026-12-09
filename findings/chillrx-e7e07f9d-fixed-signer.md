---
id: chillrx-e7e07f9d-fixed-signer
format: 2
title: 'ChillRx: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is off. If the owner turns it on, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7e07f9dff6b48eba32641c53816f25368297d22'
  name: ChillRx
  code: verified
  code_url: https://etherscan.io/address/0xe7e07f9dff6b48eba32641c53816f25368297d22#code
  copies: 1
  upgradeable: 'no'
  admin: '0x13295505ad151b0f4d2855ead6d28557fd3662dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 93
impact: liveness
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xe7e07f9dff6b48eba32641c53816f25368297d22'
  file: ChillRx.sol
  line: 1646
  has: .recover(_signature);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe7e07f9dff6b48eba32641c53816f25368297d22'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe7e07f9dff6b48eba32641c53816f25368297d22'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe7e07f9dff6b48eba32641c53816f25368297d22'
  file: ChillRx.sol
  line: 1648
  has: return signerAddress == revealedSignerAddress;
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xe7e07f9dff6b48eba32641c53816f25368297d22'
  file: ChillRx.sol
  line: 1574
  has: signerAddress = _signerAddress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x22087445743da772fde2ece88425ad9f52c078af'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xe7e07f9dff6b48eba32641c53816f25368297d22'
  file: 'ChillRx.sol'
  line: 1711
  has: 'require(isPresaleActive, "PRESALE: presale is inactive");'
  says: presaleMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xe7e07f9dff6b48eba32641c53816f25368297d22'
  fn: 'isPresaleActive()(bool)'
  is: false
  says: At the block isPresaleActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xe7e07f9dff6b48eba32641c53816f25368297d22'
  file: 'ChillRx.sol'
  lines:
  - 1624
  - 1625
  has: 'function toggleIsPresaleActive() external onlyOwner {'
  says: The owner can turn it on with toggleIsPresaleActive
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xe7e07f9dff6b48eba32641c53816f25368297d22'
  fn: 'owner()(address)'
  is: '0x13295505ad151b0f4d2855ead6d28557fd3662dc'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isPresaleActive, \"PRESALE: presale is inactive\");') that fails at the block ( fn: 'isPresaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleIsPresaleActive() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "f099aa59d16e74dbe2a5d6029ae609661be4de2af200860c6eb385c344d48263"
related: []
---

## What happens

ChillRx checks the signer's ECDSA signature for presale mints, but the presale is off. The owner can turn it on; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0xe7e07f9dff6b48eba32641c53816f25368297d22#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xe7e07f9dff6b48eba32641c53816f25368297d22#code) and nothing rewrites it; the presale is off, and the owner can turn it on with toggleIsPresaleActive.
- The address recovered in its latest signature check on record is [0x2208…78af](https://etherscan.io/address/0x22087445743da772fde2ece88425ad9f52c078af), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (ChillRx.sol, line 1636) recovers a signer on line 1646 and tests it on line 1648 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 1574 of ChillRx.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive() is false, so presaleMint, the signed entry, reverts at line 1711. The owner, an account without code that has sent transactions, can turn it on with toggleIsPresaleActive (line 1624); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
