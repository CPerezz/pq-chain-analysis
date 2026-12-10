---
id: attestationcenter-2ead6eb0-bls-task-hook
format: 2
title: Othentic attestation center whose BN254 BLS tasks drive an unverified hook
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x2ead6eb0ebe713dcce7c33bc0aefb9a4cdd5fa46"
  name: "AttestationCenter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2ead6eb0ebe713dcce7c33bc0aefb9a4cdd5fa46#code
  proxy_of: "0xd343d5e916667582b21ad2182662c99b2b7b6fbd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x74d9fb2b522cf886872ac333480dc4779a4bb214"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: source
checks:
- id: beacon
  storage: "0x2ead6eb0ebe713dcce7c33bc0aefb9a4cdd5fa46"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000000c294861081817b18a3312fd1eafd32fd5f84142"
  says: the center runs on the AttestationCenter beacon 0x0c294861 shared by Othentic's centers
  for: [notes]
- id: aggregate-check
  source: "0xd343d5e916667582b21ad2182662c99b2b7b6fbd"
  file: lib/contracts/src/NetworkManagement/L2/AttestationCenter.sol
  line: 710
  has: "_obls.verifySignature("
  says: a task is accepted only once OBLS verifies the attesters' aggregate signature
  for: [what, evidence-1]
- id: obls
  call: "0x2ead6eb0ebe713dcce7c33bc0aefb9a4cdd5fa46"
  fn: obls()(address)
  is: "0xfc041081057fff29b0c375b8b04579006f0519a0"
  says: the center's BLS verifier is the OBLS proxy at 0xfc041081
  for: [evidence-1]
- id: obls-beacon
  storage: "0xfc041081057fff29b0c375b8b04579006f0519a0"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000008f13034feab511161b833dadc8e23c6892e07ea4"
  says: that OBLS runs on beacon 0x8f13034f, code 0xc7172c5d
  for: [evidence-1, notes]
- id: bn254-pairing
  source: "0xc7172c5dc062dedfaed4a91be7ae2f7c96b4b9aa"
  file: lib/contracts/src/NetworkManagement/Common/BLS.sol
  line: 99
  has: "staticcall(gas(), 8, input, 384, out, 0x20)"
  says: the check is a pairing with the BN254 pairing precompile
  for: [what, evidence-1]
- id: hook-before
  source: "0xd343d5e916667582b21ad2182662c99b2b7b6fbd"
  file: lib/contracts/src/NetworkManagement/L2/AttestationCenter.sol
  line: 370
  has: "_avsLogic.beforeTaskSubmission("
  says: submitTask calls the AVS hook in the same transaction as the signature check
  for: [what]
- id: operators
  call: "0x2ead6eb0ebe713dcce7c33bc0aefb9a4cdd5fa46"
  fn: numOfActiveOperators()(uint256)
  is: 2
  says: two operators are active
  for: [what]
- id: task-count
  call: "0x2ead6eb0ebe713dcce7c33bc0aefb9a4cdd5fa46"
  fn: taskNumber()(uint32)
  is: 4
  says: the next task number is 4 (task numbers start at 1), so three tasks were accepted
  for: [evidence-3]
- id: last-task
  logs: "0x2ead6eb0ebe713dcce7c33bc0aefb9a4cdd5fa46"
  topic: "0xaed5b9322f1cce79090471045d025d7a0a841daf787ec955d17cdd32a3ebfdb1"
  from: 23135343
  to: 23135343
  count: 1
  says: a task was accepted in block 23,135,343
  for: [evidence-3]
- id: ac-beacon-owner
  call: "0x0c294861081817b18a3312fd1eafd32fd5f84142"
  fn: owner()(address)
  is: "0x74d9fb2b522cf886872ac333480dc4779a4bb214"
  says: the beacon's owner, a Safe, can upgrade every center on it
  for: [notes]
- id: hook-set
  call: "0x2ead6eb0ebe713dcce7c33bc0aefb9a4cdd5fa46"
  fn: avsLogic()(address)
  is: "0xec9fc4964c04237a0ad2912d393c5b690e018dbf"
  says: the center runs the hook at 0xec9fc496 on every task
  for: [what, evidence-2]
- id: hook-code
  code: "0xec9fc4964c04237a0ad2912d393c5b690e018dbf"
  is: contract
  says: the hook is a contract (5,958 bytes, not a proxy), with no verified source
  for: [evidence-2, notes]
- id: hook-center
  call: '0xec9fc4964c04237a0ad2912d393c5b690e018dbf'
  fn: 'attestationCenter()(address)'
  is: '0x2ead6eb0ebe713dcce7c33bc0aefb9a4cdd5fa46'
  says: the hook is bound to this very center, so it runs on every task
  for: [what, evidence-2]
- id: hook-registry
  call: '0xec9fc4964c04237a0ad2912d393c5b690e018dbf'
  fn: 'protocolRegistry()(address)'
  is: '0xb3d6fa793b0c782628db9025e0a8b4fa3a98e785'
  says: the hook reads its subscribed policies from registry 0xb3d6fa79, not from the registry of the other centers
  for: [notes]
- id: hook-fee-pool
  call: '0xec9fc4964c04237a0ad2912d393c5b690e018dbf'
  fn: 'feePool()(address)'
  is: '0x97415ad4b8ca469dc834edbdd6e9956911d361c1'
  says: and it claims its task fees from fee pool 0x97415aD4
  for: [notes]
- id: hook-admin-role
  call: '0xec9fc4964c04237a0ad2912d393c5b690e018dbf'
  fn: 'ADMIN_ROLE()(bytes32)'
  is: '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  says: the code exposes the AvsLogicBase ADMIN_ROLE and its setters, the shape of the deferred's hook
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Othentic attestation center accepts an AVS task once its two operators' combined BN254 BLS signature verifies, and runs the AVS's hook on it in the same call. The hook's code is unverified, so what an accepted task decides is not established. It accepted three tasks, the last in 2025.

## Evidence

- [submitTask](https://etherscan.io/address/0xd343d5e916667582b21ad2182662c99b2b7b6fbd#code) accepts a task once OBLS verifies the attesters' aggregate signature with a BN254 pairing.
- The center's [hook](https://etherscan.io/address/0xec9fc4964c04237a0ad2912d393c5b690e018dbf#code) runs on every accepted task and has no verified source.
- The [center](https://etherscan.io/address/0x2ead6eb0ebe713dcce7c33bc0aefb9a4cdd5fa46) accepted its third task in block 23,135,343 and can still take tasks.

## Reviewer notes

### Mechanism

Deployed by Othentic's factory 0xf8492808 in block 22,938,682 with its OBLS 0xfc041081, treasury 0x733fbfe4 and message handlers. submitTask (AttestationCenter.sol 362-438) calls the hook's beforeTaskSubmission (line 370), checks the performer, verifies the attesters' aggregate (line 710) in OBLS (beacon 0x8f13034f, code 0xc7172c5d: OBLS.sol 71-84, BLS.sol 99), credits rewards, then calls afterTaskSubmission. The center and OBLS beacons are owned by Safe 0x74d9fb2b, which can upgrade every Othentic center on them.

### Checks

- eth_getCode at block 26,588,000: 295 bytes
- EIP-1967 beacon slot at block 26,588,000: beacon 0x0c294861081817b18a3312fd1eafd32fd5f84142, implementation() 0xd343d5e916667582b21ad2182662c99b2b7b6fbd
- owner() of the beacon at block 26,588,000: 0x74d9fb2b522cf886872ac333480dc4779a4bb214
- Sourcify/Blockscout for 0x2ead6eb0ebe713dcce7c33bc0aefb9a4cdd5fa46: verified, name BeaconProxy
- Sourcify/Blockscout for 0xd343d5e916667582b21ad2182662c99b2b7b6fbd: verified, name AttestationCenter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

- Blockscout: three TaskSubmitted events, in blocks 22,945,287, 23,119,330 and 23,135,343; none since. The treasury 0x733fbfe4 holds no ETH and no tokens at the block.
- The hook 0xec9fc496 was decompiled with heimdall at the block: it has the AvsLogicBase shape (AccessControl with ADMIN_ROLE, attestationCenter, feePool, protocolRegistry and their onlyRole setters) plus two unresolved functions of five and four arguments, the beforeTaskSubmission and afterTaskSubmission pair. Its attestationCenter is this center, its protocolRegistry is 0xb3d6fa79 (a different registry from the one the Venn centers use) and its feePool is 0x97415aD4.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #426, as a candidate: an idle or unverified contract is filed while it can still take tasks (the lead).

- 2026-12-10: narrowed the open questions for #918: the hook's shape, its binding to this center, its registry 0xb3d6fa79 and fee pool 0x97415aD4 are now checked; what it does with an accepted task needs its unverified code read, so the entry stays an unrated candidate.

### Questions
- What the hook does with an accepted task. Its code is unverified: the decompiled shape shows it reads a policy from registry 0xb3d6fa79 and claims a fee, but which calls it makes with the task data, and so what an accepted task decides, needs that unverified code to be read line by line.
- Which AVS and team run this center. Registry 0xb3d6fa79 and fee pool 0x97415aD4 are unverified; nothing verified names the AVS.
