---
id: dickpunkbutts-955cdacd-rotate-signer-before-migrating
format: 2
title: 'Dickpunkbutts: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c'
  name: Dickpunkbutts
  code: verified
  code_url: https://etherscan.io/address/0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c#code
  copies: 1
  admin: '0xb6809e6082c368c4ec5183d356a5390ad372997f'
value:
  usd: 21
  basis: held
activity:
  txs_90d: 81
impact: liveness
action: Replace the signer with configure before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c'
  file: contracts/Dickpunkbutts.sol
  line: 83
  has: require(signature.length > 0 && recoverSignerAddress(msg.sender, freeMints, signature) == authorizedSigner,
    "t
  says: presale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c'
  file: contracts/Dickpunkbutts.sol
  line: 43
  has: function configure
  says: configure changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c'
  fn: authorizedSigner()(address)
  is: '0x4f53d74e9649d42e97ec372072a4285bf280b022'
  says: The signer it keeps in storage is 0x4f53d74e9649d42e97ec372072a4285bf280b022 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x4f53d74e9649d42e97ec372072a4285bf280b022'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c'
  file: 'Dickpunkbutts.sol'
  line: 82
  has: 'require(block.timestamp >= presaleStartTimestamp && block.timestamp < publicSaleStartTimestamp, "Presale minting is not available");'
  says: 'presale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c'
  fn: 'publicSaleStartTimestamp()(uint256)'
  is: 1662152400
  says: 'publicSaleStartTimestamp at the block: presale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c'
  file: 'Dickpunkbutts.sol'
  lines: [43, 56]
  has: 'function configure('
  says: 'the owner can set new times with configure'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c'
  fn: 'owner()(address)'
  is: '0xb6809e6082c368c4ec5183d356a5390ad372997f'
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
  note: "tools/verify_card.py, another model, from --prepare: presale is shut at the block (publicSaleStartTimestamp() read; Dickpunkbutts.sol:82); the owner can reopen it with configure (line 43); recovery against the signer, no 1271 selector."
  claims: "be67ec2295f761717b2e41aef1e340c07a1030465daeb66f8acef87a38ec845e"
related: []
---

## What happens

Dickpunkbutts's presale checks the stored signer's ECDSA signature, and at the block presale is shut: the presale window ended in September 2022. The owner can set new times; then a signer that takes real code breaks presale. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presale](https://etherscan.io/address/0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [configure and configure](https://etherscan.io/address/0x955cdacd6ab5fe82d43a133a3d5e211993f12e7c#code) change the signer and reopen presale, which is shut at the block.
- The signer at the block is [0x4f53…b022](https://etherscan.io/address/0x4f53d74e9649d42e97ec372072a4285bf280b022), an account without code.

## Reviewer notes

### Mechanism

presale (contracts/Dickpunkbutts.sol, line 81) recovers a signer on line 83 and tests it on line 83 against the signer it keeps in storage (authorizedSigner() returns 0x4f53d74e9649d42e97ec372072a4285bf280b022). Neither isValidSignature selector is in the code, so that account is never asked. configure (contracts/Dickpunkbutts.sol, line 43) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicSaleStartTimestamp() is 1662152400 (September 2022), which ends the presale, so presale reverts at line 82. The owner, an account without code that has sent transactions, can set new times with configure (line 43); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
