---
id: rewardsvault-ed40d268-rotate-signer-before-migrating
format: 2
title: 'RewardsVault: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No reward task exists at the block. If the owner creates one, a signer with real code breaks claim.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  name: RewardsVault
  code: verified
  code_url: https://etherscan.io/address/0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf#code
  copies: 1
  admin: '0xfe0b9de4390a5d1d787cfc71521109a5a8b2b855'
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
  source: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  file: contracts/RewardsVault.sol
  line: 85
  has: require(_recover(digest, sig) == signer, "invalid signature");
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  file: contracts/RewardsVault.sol
  line: 136
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  fn: signer()(address)
  is: '0x91744ae25db308c9b8694f6c0a7eff18512aac81'
  says: The signer it keeps in storage is 0x91744ae25db308c9b8694f6c0a7eff18512aac81 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x91744ae25db308c9b8694f6c0a7eff18512aac81'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  file: 'contracts/RewardsVault.sol'
  line: 70
  has: 'require(t.rewardAmount != 0, "unknown task");'
  says: 'claim reverts unless the task it names exists'
  for: [what, evidence-2, justification, notes]
- id: shut-task-write
  source: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  file: 'contracts/RewardsVault.sol'
  lines: [106, 121]
  has: 'emit TaskCreated(p.taskId, p.rewardAmount, p.startTime, p.endTime, p.maxClaims);'
  says: '_createTask, behind createTask and createTasks, is the only way a task comes to exist, and it emits TaskCreated'
  for: [what, evidence-2, justification, notes]
- id: shut-task-topic
  bytecode: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  has: 3c411a2000506ae7c0dff4d7e6e1f2e7048e6765a749f52a4f10d766d8e7b8e3
  says: 'the code emits TaskCreated under this topic'
  for: [what, notes]
- id: shut-deployed
  logs: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  topics: ['0x0000000000000000000000000000000000000000000000000000000000000000']
  from: 25481684
  to: 25481684
  count: 1
  says: 'the constructor''s OwnershipTransferred from the zero address is in block 25,481,684: the contract was created there'
  for: [what, notes]
- id: shut-flag
  logs: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  topic: '0x3c411a2000506ae7c0dff4d7e6e1f2e7048e6765a749f52a4f10d766d8e7b8e3'
  from: 25481684
  count: 0
  says: 'no TaskCreated from creation to the block: no task exists, so claim is shut'
  for: [what, evidence-2, justification, notes]
- id: shut-claimed
  call: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  fn: 'totalClaimed()(uint256)'
  is: 0
  says: 'nothing was ever claimed'
  for: [what, notes]
- id: shut-pause
  call: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  fn: 'paused()(bool)'
  is: false
  says: 'the vault is not paused'
  for: [what, notes]
- id: shut-funds
  call: '0x8fdc5b7db1087749b61c83920d7b9b091093cbfd'
  fn: 'balanceOf(address)(uint256)'
  args: ['0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf']
  is: 9196702089017082520211014
  says: 'the vault holds reward tokens, so a claim could pay once a task exists'
  for: [what, notes]
- id: shut-setter
  source: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  file: 'contracts/RewardsVault.sol'
  lines: [96, 98]
  has: 'function createTask(TaskParams calldata p) external onlyOwner {'
  says: 'the owner can create a task with createTask'
  for: [what, evidence-2, justification, notes]
- id: shut-owner
  call: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  fn: 'owner()(address)'
  is: '0xfe0b9de4390a5d1d787cfc71521109a5a8b2b855'
  says: 'the owner is 0xfe0b9de4390a5d1d787cfc71521109a5a8b2b855 at the block'
  for: [what, evidence-2, justification, notes]
- id: shut-owner-code
  code: '0xfe0b9de4390a5d1d787cfc71521109a5a8b2b855'
  is: empty
  says: 'the owner is an account without code'
  for: [what, evidence-2, justification, notes]
- id: shut-owner-nonce
  nonce: '0xfe0b9de4390a5d1d787cfc71521109a5a8b2b855'
  is: 18
  says: 'the owner has sent 18 transactions: a live key'
  for: [what, justification, notes]
- id: shut-no-renounce
  selector: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  fn: 'renounceOwnership()'
  absent: true
  says: 'the code has no renounceOwnership: the owner cannot be dropped to zero'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (RewardsVault.sol:85) checks the ecrecover result against the stored signer and has no 1271 path; owner-only setSigner (line 136) replaces it; signer 0x9174\u2026ac81 has no code; owner is live"
  claims: "ee58f7ca34cddc72e949e61eb9d16f8d830b514737fcdfe25d78949ed5ea13dc"
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim checks ecrecover against stored signer (RewardsVault.sol:85, no 1271); owner-only setSigner (136); no task yet but live codeless owner (nonce 18) can createTask (96)"
  claims: "abb0432d5cb1f92f5925c5350744c816ba4239186ed1e8e581cf16d9fdb5902a"
related: []
---

## What happens

RewardsVault's claim checks the stored signer's ECDSA signature, and at the block claim is shut: no reward task has ever been created. The owner can create one; then a signer that takes real code breaks claim. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claim](https://etherscan.io/address/0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf#code) changes the signer; only the owner can call it. No reward task exists at the block, so claim reverts; the owner can open one with [createTask](https://etherscan.io/address/0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf#code).
- The signer at the block is [0x9174…ac81](https://etherscan.io/address/0x91744ae25db308c9b8694f6c0a7eff18512aac81), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/RewardsVault.sol, line 67) recovers a signer on line 85 and tests it on line 85 against the signer it keeps in storage (signer() returns 0x91744ae25db308c9b8694f6c0a7eff18512aac81). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/RewardsVault.sol, line 136) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: no TaskCreated log exists from creation (block 25,481,684) to the block, and _createTask (line 106) is the only way a task comes to exist, so claim reverts on line 70 for every task id; totalClaimed() is 0. The owner 0xfe0b…b855, an account without code that has sent 18 transactions, can create a task with createTask (line 96); paused is false, the vault holds 9.2 million of its token and the code has no renounceOwnership, so the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#513) states the shut signed path and how it reopens; migration notice and rating stand.
