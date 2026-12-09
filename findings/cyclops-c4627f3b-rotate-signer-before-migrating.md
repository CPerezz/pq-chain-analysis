---
id: cyclops-c4627f3b-rotate-signer-before-migrating
format: 2
title: 'Cyclops: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4627f3b1727b20aa30489e2db973ae1e9bf9110'
  name: Cyclops
  code: verified
  code_url: https://etherscan.io/address/0xc4627f3b1727b20aa30489e2db973ae1e9bf9110#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf005e60d378301b1a10e767e04031bfabbeefe70'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc4627f3b1727b20aa30489e2db973ae1e9bf9110'
  file: contracts/Cyclops_PFP.sol
  line: 129
  has: address signer = ecrecover(hash, v, r, s);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc4627f3b1727b20aa30489e2db973ae1e9bf9110'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc4627f3b1727b20aa30489e2db973ae1e9bf9110'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc4627f3b1727b20aa30489e2db973ae1e9bf9110'
  file: contracts/Cyclops_PFP.sol
  line: 130
  has: require(signer != address(0), "invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc4627f3b1727b20aa30489e2db973ae1e9bf9110'
  file: contracts/Cyclops_PFP.sol
  line: 163
  has: function setSigningAddress
  says: setSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc4627f3b1727b20aa30489e2db973ae1e9bf9110'
  fn: _signingAddress()(address)
  is: '0x1048ded3a542e064c82161ab8840152393e0477e'
  says: The signer it keeps in storage is 0x1048ded3a542e064c82161ab8840152393e0477e at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x1048ded3a542e064c82161ab8840152393e0477e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc4627f3b1727b20aa30489e2db973ae1e9bf9110'
  file: 'Cyclops_PFP.sol'
  line: 52
  has: 'require(PresaleIsActive, "Cyclops Presale not active");'
  says: 'allowlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc4627f3b1727b20aa30489e2db973ae1e9bf9110'
  fn: 'PresaleIsActive()(bool)'
  is: false
  says: 'PresaleIsActive at the block: allowlistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xc4627f3b1727b20aa30489e2db973ae1e9bf9110'
  file: 'Cyclops_PFP.sol'
  lines: [176, 177]
  has: 'function togglePresale() public onlyOwner { PresaleIsActive = !PresaleIsActive;'
  says: 'the owner can turn it on with togglePresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xc4627f3b1727b20aa30489e2db973ae1e9bf9110'
  fn: 'owner()(address)'
  is: '0xf005e60d378301b1a10e767e04031bfabbeefe70'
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
  note: "tools/verify_card.py, another model, from --prepare: allowlistMint is shut at the block (PresaleIsActive() read; Cyclops_PFP.sol:52); the owner can reopen it with togglePresale (line 176); recovery against the signer, no 1271 selector."
  claims: "b5987bc52cd3c82fcf743495eb8f413034ec610b2899158f56ce9b5d73ba6a65"
related: []
---

## What happens

Cyclops's allowlistMint checks the stored signer's ECDSA signature, and at the block allowlistMint is shut: the presale is off. The owner can turn it on; then a signer that takes real code breaks allowlistMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0xc4627f3b1727b20aa30489e2db973ae1e9bf9110#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigningAddress and togglePresale](https://etherscan.io/address/0xc4627f3b1727b20aa30489e2db973ae1e9bf9110#code) change the signer and reopen allowlistMint, which is shut at the block.
- The signer at the block is [0x1048…477e](https://etherscan.io/address/0x1048ded3a542e064c82161ab8840152393e0477e), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/Cyclops_PFP.sol, line 126) recovers a signer on line 129 and tests it on line 130 against the signer it keeps in storage (_signingAddress() returns 0x1048ded3a542e064c82161ab8840152393e0477e). Neither isValidSignature selector is in the code, so that account is never asked. setSigningAddress (contracts/Cyclops_PFP.sol, line 163) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: PresaleIsActive() is false, so allowlistMint reverts at line 52. The owner, an account without code that has sent no transaction and is presumed live, can turn it on with togglePresale (line 176); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
