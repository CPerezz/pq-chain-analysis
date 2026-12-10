---
id: attestationcenter-2ead6eb0-bls-task-hook
format: 2
title: Another Venn firewall center approves on a BN254 BLS quorum of two operators
status: confirmed
severity: LOW
justification: A forged BN254 quorum only lifts the extra check Venn adds for subscribed Safes and contracts; it moves nothing.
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
impact: liveness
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
  for: [notes]
- id: last-task
  logs: "0x2ead6eb0ebe713dcce7c33bc0aefb9a4cdd5fa46"
  topic: "0xaed5b9322f1cce79090471045d025d7a0a841daf787ec955d17cdd32a3ebfdb1"
  from: 23135343
  to: 23135343
  count: 1
  says: a task was accepted in block 23,135,343
  for: [notes]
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
  says: the hook is a contract (5,958 bytes, not a proxy)
  for: [notes]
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
  says: the code exposes the AvsLogicBase ADMIN_ROLE and its setters
  for: [notes]
- id: sub-2f4b7df9
  call: '0xb3d6fa793b0c782628db9025e0a8b4fa3a98e785'
  fn: 'isSubnetSubscribed(address,uint16)(bool)'
  args: ['0x2f4b7df9ef8d7487169a45d70aeaf6d446c2ed2c', 1]
  is: true
  says: a Safe guard, 0x2f4b7df9, is subscribed to task definition 1
  for: [notes]
- id: sub-dfef3fd8
  call: '0xb3d6fa793b0c782628db9025e0a8b4fa3a98e785'
  fn: 'isSubnetSubscribed(address,uint16)(bool)'
  args: ['0xdfef3fd820a9dd2f2995bb2729d5a247b7d70c36', 1]
  is: true
  says: an approved-calls policy, 0xdfef3fd8, is subscribed to task definition 1
  for: [notes]
- id: sub-411686e4
  call: '0xb3d6fa793b0c782628db9025e0a8b4fa3a98e785'
  fn: 'isSubnetSubscribed(address,uint16)(bool)'
  args: ['0x411686e490dbdbaf334cff94b5f7589db54795bb', 2]
  is: true
  says: a Safe guard, 0x411686e4, is subscribed to task definition 2
  for: [notes]
- id: sub-8e90827a
  call: '0xb3d6fa793b0c782628db9025e0a8b4fa3a98e785'
  fn: 'isSubnetSubscribed(address,uint16)(bool)'
  args: ['0x8e90827a3c3860da63ce6bfaf2ed9c44cca76dec', 2]
  is: true
  says: a Safe guard, 0x8e90827a, is subscribed to task definition 2
  for: [notes]
- id: sub-2b1aea85
  call: '0xb3d6fa793b0c782628db9025e0a8b4fa3a98e785'
  fn: 'isSubnetSubscribed(address,uint16)(bool)'
  args: ['0x2b1aea85f21e4ecc8735ad4550a56e5d856d58d4', 2]
  is: true
  says: a Safe guard, 0x2b1aea85, is subscribed to task definition 2
  for: [notes]
- id: sub-ee46ff3f
  call: '0xb3d6fa793b0c782628db9025e0a8b4fa3a98e785'
  fn: 'isSubnetSubscribed(address,uint16)(bool)'
  args: ['0xee46ff3f82281f0d0d0117afc60a21407ed6f35b', 2]
  is: true
  says: a Safe guard, 0xee46ff3f, is subscribed to task definition 2
  for: [notes]
- id: registry-impl
  storage: '0xb3d6fa793b0c782628db9025e0a8b4fa3a98e785'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c225cdf2ea43f93fc481316233b4987de659179c'
  says: the registry runs ProtocolRegistry at 0xc225cdf2
  for: [notes]
- id: subscribe-by-policy-admin
  source: '0xc225cdf2ea43f93fc481316233b4987de659179c'
  file: contracts/ProtocolRegistry.sol
  lines: [300, 301]
  has: 'IAccessControlUpgradeable(_policyAddress).hasRole(ADMIN_ROLE, msg.sender), "ProtocolRegistry: Only policy admin."'
  says: only a policy's own admin can register and subscribe it, so a task reaches only policies that opted in
  for: [what, justification, notes]
- id: hook-calls-policy
  source: '0xec9fc4964c04237a0ad2912d393c5b690e018dbf'
  file: contracts/othentic/VennAvsLogic.sol
  line: 73
  has: '(bool success, ) = policyAddress.call(data);'
  says: the hook, VennAvsLogic, sends an approved task's data as a call to the task's policy
  for: [what, evidence-2]
- id: hook-subscribed-only
  source: '0xec9fc4964c04237a0ad2912d393c5b690e018dbf'
  file: contracts/othentic/VennAvsLogic.sol
  line: 41
  has: 'protocolRegistry.isSubnetSubscribed(policyAddress, _taskInfo.taskDefinitionId),'
  says: the policy must be subscribed to the task's definition in the registry
  for: [what, evidence-2]
- id: guard-only-safe
  source: '0x2b1aea85f21e4ecc8735ad4550a56e5d856d58d4'
  file: contracts/gnosis-safe/VennGuard.sol
  line: 105
  has: 'require(msg.sender == safe, "VennGuard: only safe can call");'
  says: a VennGuard runs only inside a transaction its Safe executes, and can only let it pass or revert it
  for: [what, evidence-3, justification]
- id: guard-approval
  source: '0x2b1aea85f21e4ecc8735ad4550a56e5d856d58d4'
  file: contracts/gnosis-safe/VennGuard.sol
  line: 163
  has: 'require(approvedMetaTxHash == metaTxHash, "VennGuard: Invalid meta tx hash.");'
  says: what an approved task adds is the hash the guard lets through
  for: [evidence-3, notes]
- id: policy-approval
  source: '0xdfef3fd820a9dd2f2995bb2729d5a247b7d70c36'
  file: contracts/policies/TransientApprovedCallsPolicy.sol
  line: 65
  has: 'require(callHash == nextHash, "TransientApprovedCallsPolicy: Invalid call hash.");'
  says: the approved-calls policy only refuses a call that was not approved before it
  for: [what, evidence-3, justification]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25d61-1e56-72e4-bef2-9c8d7d98af13, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the hook is VennAvsLogic bound to this center, calling the subscribed policy (41, 73); its six policies are refuse-only VennGuards and a calls policy (105, 163, 65)"
  claims: "5876c958d4d73ff45ed4afebcc5e36f487803b038360b491fda8b74c75134a00"
related: []
---

## What happens

This Othentic attestation center serves a second Venn firewall network. A task its two operators approve with a combined BN254 BLS signature becomes a call to a subscribed firewall policy. Those policies only add a check before a Safe or contract acts, so a forged approval moves nothing.

## Evidence

- [submitTask](https://etherscan.io/address/0xd343d5e916667582b21ad2182662c99b2b7b6fbd#code) accepts a task once OBLS verifies the attesters' aggregate signature with a BN254 pairing.
- The center's [hook](https://etherscan.io/address/0xec9fc4964c04237a0ad2912d393c5b690e018dbf#code), VennAvsLogic, calls the task's subscribed policy with the task's data.
- The subscribed [Safe guards](https://etherscan.io/address/0x2b1aea85f21e4ecc8735ad4550a56e5d856d58d4#code) and [approved-calls policy](https://etherscan.io/address/0xdfef3fd820a9dd2f2995bb2729d5a247b7d70c36#code) only refuse what they were not told to expect.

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
- The hook 0xec9fc496 is VennAvsLogic (verified on Etherscan, brought to Sourcify for this check), the same source as the hook of Venn's other center 0xe73322ef. Its attestationCenter is this center, its protocolRegistry is 0xb3d6fa79 (ProtocolRegistry 0xc225cdf2, whose metadata URIs point at venn-protocol.com) and its feePool is 0x97415aD4.
- XATU logs of the registry from block 22,000,000 to 26,588,000: seven policies registered, six subscribed and none unsubscribed: five VennGuards (0x2f4b7df9, 0x411686e4, 0x8e90827a, 0x2b1aea85, 0xee46ff3f), each a Safe guard bound to one Safe, and one TransientApprovedCallsPolicy (0xdfef3fd8) for Venn's SampleVennConsumer 0x7a4d1f16. A guard's functions only read its Safe or revert; none starts a Safe transaction. The policies' own admins can disable them or drop the hook's role.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #426, as a candidate: an idle or unverified contract is filed while it can still take tasks (the lead).

- 2026-12-10: narrowed the open questions for #918: the hook's shape, its binding to this center, its registry 0xb3d6fa79 and fee pool 0x97415aD4 are now checked; what it does with an accepted task needs its unverified code read, so the entry stays an unrated candidate.
- 2026-12-10: rated LOW and confirmed for #960 by casparschwa (classical-exposure table: the check guards only an auxiliary feature through which nothing can be taken): the hook is VennAvsLogic, verified on Etherscan and now on Sourcify, and every subscribed policy is a Safe guard or an approved-calls policy.


