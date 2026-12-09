---
id: codegreenhealpass-54ed266d-rotate-signer-before-migrating
format: 2
title: 'CodeGreenHealPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PreSaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54ed266d42dc8e1ee543768ff1ded7b896a03e7b'
  name: CodeGreenHealPass
  code: verified
  code_url: https://etherscan.io/address/0x54ed266d42dc8e1ee543768ff1ded7b896a03e7b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x93e744779ac7ad9562c1fe078c7aeb456cf541ac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x54ed266d42dc8e1ee543768ff1ded7b896a03e7b'
  file: CodeGreenHealPass.sol
  line: 1683
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x54ed266d42dc8e1ee543768ff1ded7b896a03e7b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x54ed266d42dc8e1ee543768ff1ded7b896a03e7b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x54ed266d42dc8e1ee543768ff1ded7b896a03e7b'
  file: CodeGreenHealPass.sol
  line: 1669
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xabcb40408a94e94f563d64ded69a75a3098cbf59'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x54ed266d42dc8e1ee543768ff1ded7b896a03e7b'
  file: 'CodeGreenHealPass.sol'
  line: 1703
  has: 'require(preSaleIsActive, "SALE_NOT_ACTIVE");'
  says: 'preSaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x54ed266d42dc8e1ee543768ff1ded7b896a03e7b'
  fn: 'preSaleIsActive()(bool)'
  is: false
  says: 'preSaleIsActive at the block: preSaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x54ed266d42dc8e1ee543768ff1ded7b896a03e7b'
  file: 'CodeGreenHealPass.sol'
  lines: [1659, 1661]
  has: 'function setPreSaleState(bool newState) public onlyOwner { require(preSaleIsActive != newState, "NEW_STATE_IDENTICAL_TO_OLD_STATE"); preSaleIsActive = newState;'
  says: 'the owner can turn it on with setPreSaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x54ed266d42dc8e1ee543768ff1ded7b896a03e7b'
  fn: 'owner()(address)'
  is: '0x93e744779ac7ad9562c1fe078c7aeb456cf541ac'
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
  note: "tools/verify_card.py, another model, from --prepare: preSaleMint is shut at the block (preSaleIsActive() read; CodeGreenHealPass.sol:1703); the owner can reopen it with setPreSaleState (line 1659); recovery against the signer, no 1271 selector."
  claims: "db411609ff1597ba39e9c907204d352fc191cdfb7f076b69f04e204fce66ed5f"
related: []
---

## What happens

CodeGreenHealPass's preSaleMint checks the stored signer's ECDSA signature, and at the block preSaleMint is shut: preSaleIsActive is off. The owner can turn it on; then a signer that takes real code breaks preSaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x54ed266d42dc8e1ee543768ff1ded7b896a03e7b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPreSaleState](https://etherscan.io/address/0x54ed266d42dc8e1ee543768ff1ded7b896a03e7b#code) change the signer and reopen preSaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xabcb…bf59](https://etherscan.io/address/0xabcb40408a94e94f563d64ded69a75a3098cbf59), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (CodeGreenHealPass.sol, line 1682) recovers a signer on line 1683 and tests it on line 1683 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (CodeGreenHealPass.sol, line 1669) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleIsActive() is false at the block, so preSaleMint reverts (line 1703). The owner, an account without code that has sent transactions, can turn it on with setPreSaleState (line 1659); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
