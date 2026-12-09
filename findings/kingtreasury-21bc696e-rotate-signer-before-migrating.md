---
id: kingtreasury-21bc696e-rotate-signer-before-migrating
format: 2
title: 'KingTreasury: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The treasury is empty at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a'
  name: KingTreasury
  code: verified
  code_url: https://etherscan.io/address/0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5deb99c7e9fd914defc449a64c0604ebb14e6523'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a'
  file: contracts/KingTreasury.sol
  line: 33
  has: address recoveredSigner = message.recover(sig);
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a'
  file: contracts/KingTreasury.sol
  line: 34
  has: 'require(recoveredSigner == signer, "KingTreasury: invalid sig");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a'
  file: contracts/KingTreasury.sol
  line: 21
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a'
  fn: signer()(address)
  is: '0x82493b83265a0b395e4ee930139a0b95c698c146'
  says: The signer it keeps in storage is 0x82493b83265a0b395e4ee930139a0b95c698c146 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x82493b83265a0b395e4ee930139a0b95c698c146'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a'
  file: 'KingTreasury.sol'
  line: 37
  has: 'require(kingToken.transfer(msg.sender, amount), "Transfer failed");'
  says: 'withdraw reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x149d8290f653deb8e34c037d239d3d8eee9de5ad'
  fn: 'balanceOf(address)(uint256)'
  args: ['0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a']
  is: 0
  says: 'the treasury holds no KING: withdraw is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a'
  file: 'KingTreasury.sol'
  line: 37
  has: 'require(kingToken.transfer(msg.sender, amount), "Transfer failed");'
  says: 'withdraw pays from the treasury''s own KING balance, so a KING transfer to it reopens the path'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a'
  fn: 'owner()(address)'
  is: '0x5deb99c7e9fd914defc449a64c0604ebb14e6523'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw checks the ECDSA signer at lines 33-34 against the stored signer, has no 1271 path, the signer has no code, and owner-only setSigner (line 21) can replace it; the owner is a live account"
  claims: "1885c3d85cebdd76407157b191e5e1af38ce5a033ed01f054e2e6a5c7b93c7d4"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw is shut at the block (kingToken() read; KingTreasury.sol:37); the owner can reopen it with a KING transfer (line 37); recovery against the signer, no 1271 selector."
  claims: "179bb0504c4d8fd2be1738ed4161a3c8f88e82e36e756200e73595001e7cd998"
related: []
---

## What happens

KingTreasury's withdraw checks the stored signer's ECDSA signature, and at the block withdraw is shut: the treasury holds no KING. The owner can send it KING; then a signer that takes real code breaks withdraw. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [withdraw](https://etherscan.io/address/0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and a KING transfer](https://etherscan.io/address/0x21bc696e1f04ba63f633ad08ae9d33cd467efe0a#code) change the signer and reopen withdraw, which is shut at the block.
- The signer at the block is [0x8249…c146](https://etherscan.io/address/0x82493b83265a0b395e4ee930139a0b95c698c146), an account without code.

## Reviewer notes

### Mechanism

withdraw (contracts/KingTreasury.sol, line 25) recovers a signer on line 33 and tests it on line 34 against the signer it keeps in storage (signer() returns 0x82493b83265a0b395e4ee930139a0b95c698c146). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/KingTreasury.sol, line 21) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the treasury holds 0 KING (0x149d…e5ad), so withdraw's transfer at line 37 fails for any amount above 0. It reopens when the owner, an account without code that has sent transactions, or anyone sends it KING; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
