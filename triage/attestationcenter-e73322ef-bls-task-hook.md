---
id: attestationcenter-e73322ef-bls-task-hook
format: 2
title: Venn firewall approvals on mainnet rest on a BN254 BLS quorum of two operators
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xe73322ef54a97e794177f082b507cda815a72750"
  name: "AttestationCenter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe73322ef54a97e794177f082b507cda815a72750#code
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
  storage: "0xe73322ef54a97e794177f082b507cda815a72750"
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
  call: "0xe73322ef54a97e794177f082b507cda815a72750"
  fn: obls()(address)
  is: "0x002311b5d8d215df93996da50206578b83c85cbe"
  says: the center's BLS verifier is the OBLS proxy at 0x002311b5
  for: [evidence-1]
- id: obls-beacon
  storage: "0x002311b5d8d215df93996da50206578b83c85cbe"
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
  call: "0xe73322ef54a97e794177f082b507cda815a72750"
  fn: numOfActiveOperators()(uint256)
  is: 2
  says: two operators are active
  for: [what]
- id: task-count
  call: "0xe73322ef54a97e794177f082b507cda815a72750"
  fn: taskNumber()(uint32)
  is: 4
  says: the next task number is 4 (task numbers start at 1), so three tasks were accepted
  for: [evidence-3]
- id: last-task
  logs: "0xe73322ef54a97e794177f082b507cda815a72750"
  topic: "0xaed5b9322f1cce79090471045d025d7a0a841daf787ec955d17cdd32a3ebfdb1"
  from: 22533718
  to: 22533718
  count: 1
  says: a task was accepted in block 22,533,718
  for: [evidence-3]
- id: ac-beacon-owner
  call: "0x0c294861081817b18a3312fd1eafd32fd5f84142"
  fn: owner()(address)
  is: "0x74d9fb2b522cf886872ac333480dc4779a4bb214"
  says: the beacon's owner, a Safe, can upgrade every center on it
  for: [notes]
- id: hook-set
  call: "0xe73322ef54a97e794177f082b507cda815a72750"
  fn: avsLogic()(address)
  is: "0x3968d6146777f25b6f922e7db33dc0eef7ba97df"
  says: the center runs VennAvsLogic at 0x3968d614 on every task
  for: [what, evidence-2]
- id: venn-calls-policy
  source: "0x3968d6146777f25b6f922e7db33dc0eef7ba97df"
  file: contracts/othentic/VennAvsLogic.sol
  line: 73
  has: "(bool success, ) = policyAddress.call(data);"
  says: an approved task's data is sent as a call to the protocol's firewall policy
  for: [what, evidence-2]
- id: venn-fee
  source: "0x3968d6146777f25b6f922e7db33dc0eef7ba97df"
  file: contracts/othentic/VennAvsLogic.sol
  line: 54
  has: "feePool.claimNativeFeeFromPolicy(policyAddress, _taskInfo.taskDefinitionId);"
  says: each task also claims a fee from that policy's deposit in the fee pool
  for: [what, notes]
- id: venn-registry
  call: "0x3968d6146777f25b6f922e7db33dc0eef7ba97df"
  fn: protocolRegistry()(address)
  is: "0x0e4d25f5cb215db46309337b03cbb7ecb0ad660c"
  says: the hook reads subscribed policies from the registry at 0x0e4d25f5
  for: [notes]
- id: registry-sub-1
  call: '0x0e4d25f5cb215db46309337b03cbb7ecb0ad660c'
  fn: 'isSubnetSubscribed(address,uint16)(bool)'
  args: ['0xf1be3eccddd0d4aebc2510f70ae0c1c18a039094', 1]
  is: true
  says: the first task's policy is still subscribed to this center's task definition
  for: [notes]
- id: registry-sub-2
  call: '0x0e4d25f5cb215db46309337b03cbb7ecb0ad660c'
  fn: 'isSubnetSubscribed(address,uint16)(bool)'
  args: ['0x720ebb57ac5c74c61af5f6c5e630fa95c334b856', 1]
  is: true
  says: the second task's policy is still subscribed to this center's task definition
  for: [notes]
- id: registry-sub-3
  call: '0x0e4d25f5cb215db46309337b03cbb7ecb0ad660c'
  fn: 'isSubnetSubscribed(address,uint16)(bool)'
  args: ['0x47a5b002df994174e087aab2e8fc4f732260fea5', 1]
  is: true
  says: the third task's policy is still subscribed to this center's task definition
  for: [notes]
- id: registry-ids
  call: '0x0e4d25f5cb215db46309337b03cbb7ecb0ad660c'
  fn: 'getProtocolTaskDefinitionIds(address)(uint256[])'
  args: ['0x47a5b002df994174e087aab2e8fc4f732260fea5']
  is: [1]
  says: the registry names task definition 1 as the one that policy serves
  for: [notes]
- id: registry-center
  call: '0x0e4d25f5cb215db46309337b03cbb7ecb0ad660c'
  fn: 'attestationCenter()(address)'
  is: '0xe73322ef54a97e794177f082b507cda815a72750'
  says: the registry this hook reads is wired to this very center
  for: [notes]
- id: fee-pool
  call: '0x3968d6146777f25b6f922e7db33dc0eef7ba97df'
  fn: 'feePool()(address)'
  is: '0x2909123358eb70dee8e0682a47f4558c2134f3f9'
  says: the fee pool the hook claims from
  for: [notes]
- id: fee-pool-empty
  call: '0x2909123358eb70dee8e0682a47f4558c2134f3f9'
  fn: 'collectedNativeFees()(uint256)'
  is: 0
  says: the fee pool holds no native fees at the block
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

This Othentic attestation center serves Venn's firewall network. A task its two operators approve with a combined BN254 BLS signature is passed as a call to a protected protocol's firewall policy, after a fee is claimed from that policy. What the policies it served guard today is not established.

## Evidence

- [submitTask](https://etherscan.io/address/0xd343d5e916667582b21ad2182662c99b2b7b6fbd#code) accepts a task once OBLS verifies the attesters' aggregate signature with a BN254 pairing.
- [VennAvsLogic](https://etherscan.io/address/0x3968d6146777f25b6f922e7db33dc0eef7ba97df#code) claims a fee from the task's policy, then calls that policy with the task's data.
- The [center](https://etherscan.io/address/0xe73322ef54a97e794177f082b507cda815a72750) accepted its third task in block 22,533,718 and can still take tasks.

## Reviewer notes

### Mechanism

Deployed by Othentic's factory 0xf8492808 in block 22,373,897 with its OBLS 0x002311b5 and treasury 0xab9ab739. submitTask (AttestationCenter.sol 362-438) calls VennAvsLogic.beforeTaskSubmission (line 370): the policy (the first 20 bytes of the task data) must be subscribed to the task definition in ProtocolRegistry 0x0e4d25f5, any required operators must attest, and a native fee is claimed from FeePool 0x29091233 (line 54). After the aggregate check (line 710; OBLS beacon 0x8f13034f, BLS.sol 99), afterTaskSubmission calls the policy with the rest of the data (line 73), which is how Venn approves a protected transaction. The center and OBLS beacons are owned by Safe 0x74d9fb2b.

### Checks

- eth_getCode at block 26,588,000: 295 bytes
- EIP-1967 beacon slot at block 26,588,000: beacon 0x0c294861081817b18a3312fd1eafd32fd5f84142, implementation() 0xd343d5e916667582b21ad2182662c99b2b7b6fbd
- owner() of the beacon at block 26,588,000: 0x74d9fb2b522cf886872ac333480dc4779a4bb214
- Sourcify/Blockscout for 0xe73322ef54a97e794177f082b507cda815a72750: not verified
- Sourcify/Blockscout for 0xd343d5e916667582b21ad2182662c99b2b7b6fbd: verified, name AttestationCenter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

- Blockscout: three TaskSubmitted events, in blocks 22,374,211, 22,410,819 and 22,533,718; each task's data named a different policy (0x47a5b002, 0x720ebb57, 0xf1be3ecc). The treasury 0xab9ab739 holds no ETH and no tokens at the block.
- ProtocolRegistry 0x0e4d25f5 and FeePool 0x29091233 are proxies to unverified code. At the block the registry names this center, and task definition 1 keeps the three subscribed policies of the three tasks: 0xf1be3ecc (TransientApprovedCallsPolicy), 0x720ebb57 and 0x47a5b002 (VennGuard), all verified. The fee pool holds no fees for any of them.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #426, as a candidate: an idle contract is filed while it can still take tasks (the lead).

- 2026-12-10: answered the fee question and named the three subscribed policies for #918; what each protects is in the protected protocol, so it stays a candidate.

### Questions
- What each of the three subscribed policies protects. The registry keeps only a metadata URI per policy, and what the policy guards sits in the protected protocol's own configuration, which is not readable from here.
- Whether a forged approval alone lets a transaction through a protected protocol, or only removes Venn's extra check. The policy is a verified VennGuard that the protected protocol asks before it executes; whether a forged quorum therefore passes depends on that protocol's own code, which is outside this contract.
