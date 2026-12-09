---
id: circlelinenft-225d3a61-rotate-signer-before-migrating
format: 2
title: 'CircleLineNFT: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  name: CircleLineNFT
  code: verified
  code_url: https://etherscan.io/address/0x225d3a619c068ffe1ebd2940c268f0ad943dfd23#code
  copies: 1
  upgradeable: 'no'
  admin: '0x61e8dfcbde2a0fdcb70bf2f4c927d0f86d264151'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Before a signer's account moves to real code, use freeMint so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  file: contracts/CircleLineNFT.sol
  line: 75
  has: )).recover(_signature), "You are not in the Free Mint whitelist");
  says: freeMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  file: contracts/CircleLineNFT.sol
  line: 78
  has: freeMintedList[msg.sender] = true;
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  file: contracts/CircleLineNFT.sol
  line: 67
  has: function freeMint
  says: freeMint changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  file: 'CircleLineNFT.sol'
  line: 69
  has: 'require(!paused, "Transactions are paused");'
  says: 'freeMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: freeMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  file: 'CircleLineNFT.sol'
  lines: [134, 135]
  has: 'function setPaused(bool _status) external onlyOwner { paused = _status;'
  says: 'the owner can unpause it with setPaused'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  fn: 'owner()(address)'
  is: '0x61e8dfcbde2a0fdcb70bf2f4c927d0f86d264151'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: freeMint is shut at the block (paused() read; CircleLineNFT.sol:69); the owner can reopen it with setPaused (line 134); recovery against the signer, no 1271 selector."
  claims: "245dd1507d2f91d41d5dfc61c8e901501092438a7b0db5e4cb48ed6861e70eca"
related: []
---

## What happens

CircleLineNFT's freeMint checks the stored signer's ECDSA signature, and at the block freeMint is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks freeMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [freeMint](https://etherscan.io/address/0x225d3a619c068ffe1ebd2940c268f0ad943dfd23#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [freeMint](https://etherscan.io/address/0x225d3a619c068ffe1ebd2940c268f0ad943dfd23#code) changes who may sign.
- At the block the contract is paused; the owner can unpause it with [setPaused](https://etherscan.io/address/0x225d3a619c068ffe1ebd2940c268f0ad943dfd23#code).

## Reviewer notes

### Mechanism

freeMint (contracts/CircleLineNFT.sol, line 67) recovers a signer on line 75 and tests it on line 78 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. freeMint (contracts/CircleLineNFT.sol, line 67) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so freeMint reverts (line 69). The owner, an account without code that has sent transactions, can unpause it with setPaused (line 134); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
