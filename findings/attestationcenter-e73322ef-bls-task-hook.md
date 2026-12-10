---
id: attestationcenter-e73322ef-bls-task-hook
format: 2
title: Venn firewall approvals on mainnet rest on a BN254 BLS quorum of two operators
status: confirmed
severity: LOW
justification: A forged BN254 quorum only lifts the extra check Venn adds for subscribed Safes and contracts; it moves nothing.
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
impact: liveness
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
  for: [notes]
- id: last-task
  logs: "0xe73322ef54a97e794177f082b507cda815a72750"
  topic: "0xaed5b9322f1cce79090471045d025d7a0a841daf787ec955d17cdd32a3ebfdb1"
  from: 22533718
  to: 22533718
  count: 1
  says: a task was accepted in block 22,533,718
  for: [notes]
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
- id: registry-sub-4
  call: '0x0e4d25f5cb215db46309337b03cbb7ecb0ad660c'
  fn: 'isSubnetSubscribed(address,uint16)(bool)'
  args: ['0x484fc293b57c80f7eb54e696c51e3ef37970c7b5', 1]
  is: true
  says: a fourth policy, a Safe guard, is subscribed to this center's task definition
  for: [notes]
- id: registry-sub-5
  call: '0x0e4d25f5cb215db46309337b03cbb7ecb0ad660c'
  fn: 'isSubnetSubscribed(address,uint16)(bool)'
  args: ['0x6ae06da24c725fe5251a049ba5c3d1878e89c104', 1]
  is: true
  says: a fifth policy, a Safe guard, is subscribed to this center's task definition
  for: [notes]
- id: registry-impl
  storage: '0x0e4d25f5cb215db46309337b03cbb7ecb0ad660c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006e033211536a6845ad2f9c10fc2bca24ad35fee3'
  says: the registry runs ProtocolRegistry at 0x6e033211
  for: [notes]
- id: subscribe-by-policy-admin
  source: '0x6e033211536a6845ad2f9c10fc2bca24ad35fee3'
  file: contracts/ProtocolRegistry.sol
  lines: [298, 302]
  has: 'IAccessControlUpgradeable(_policyAddress).hasRole(ADMIN_ROLE, msg.sender), "ProtocolRegistry: Only policy admin."'
  says: only a policy's own admin can register and subscribe it, so a task reaches only policies that opted in
  for: [what, justification, notes]
- id: guard-only-safe
  source: '0x47a5b002df994174e087aab2e8fc4f732260fea5'
  file: contracts/gnosis-safe/VennGuard.sol
  line: 105
  has: 'require(msg.sender == safe, "VennGuard: only safe can call");'
  says: a VennGuard runs only inside a transaction its Safe executes, and can only let it pass or revert it
  for: [what, evidence-3, justification]
- id: guard-approval
  source: '0x47a5b002df994174e087aab2e8fc4f732260fea5'
  file: contracts/gnosis-safe/VennGuard.sol
  line: 163
  has: 'require(approvedMetaTxHash == metaTxHash, "VennGuard: Invalid meta tx hash.");'
  says: what an approved task adds is the hash the guard lets through
  for: [evidence-3, notes]
- id: policy-approval
  source: '0xf1be3eccddd0d4aebc2510f70ae0c1c18a039094'
  file: contracts/policies/TransientApprovedCallsPolicy.sol
  line: 65
  has: 'require(callHash == nextHash, "TransientApprovedCallsPolicy: Invalid call hash.");'
  says: the approved-calls policy only refuses a call that was not approved before it
  for: [what, evidence-3, justification]
- id: consumer-own-deposit
  source: '0x0d254bb088fb98d9abb18fc1631a429f8f6530bf'
  file: contracts/mock/samples/SampleVennConsumer.sol
  lines: [26, 27]
  has: 'deposits[msg.sender] -= _amount; payable(msg.sender).sendValue(_amount);'
  says: the contract that policy protects, Venn's sample consumer, pays a caller only from the caller's own deposit
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: VennAvsLogic calls the subscribed policy (73); subscribing needs the policy's admin (ProtocolRegistry 298-302); VennGuard (105) and the calls policy (65) only refuse"
  claims: "15eb22f759eaad6ddc15f9a8d870cfd58e2301e75781d647ea8e9f1c1cf70dd4"
related: []
---

## What happens

This Othentic attestation center serves Venn's firewall network. A task its two operators approve with a combined BN254 BLS signature becomes a call to a subscribed firewall policy. Those policies only add a check before a Safe or contract acts, so a forged approval moves nothing.

## Evidence

- [submitTask](https://etherscan.io/address/0xd343d5e916667582b21ad2182662c99b2b7b6fbd#code) accepts a task once OBLS verifies the attesters' aggregate signature with a BN254 pairing.
- [VennAvsLogic](https://etherscan.io/address/0x3968d6146777f25b6f922e7db33dc0eef7ba97df#code) claims a fee from the task's policy, then calls that policy with the task's data.
- The subscribed [Safe guards](https://etherscan.io/address/0x47a5b002df994174e087aab2e8fc4f732260fea5#code) and [approved-calls policy](https://etherscan.io/address/0xf1be3eccddd0d4aebc2510f70ae0c1c18a039094#code) only refuse what they were not told to expect.

## Reviewer notes

### Mechanism

Deployed by Othentic's factory 0xf8492808 in block 22,373,897 with its OBLS 0x002311b5 and treasury 0xab9ab739. submitTask (AttestationCenter.sol 362-438) calls VennAvsLogic.beforeTaskSubmission (line 370): the policy (the first 20 bytes of the task data) must be subscribed to the task definition in ProtocolRegistry 0x0e4d25f5, any required operators must attest, and a native fee is claimed from FeePool 0x29091233 (line 54). After the aggregate check (line 710; OBLS beacon 0x8f13034f, BLS.sol 99), afterTaskSubmission calls the policy with the rest of the data (line 73), which is how Venn approves a protected transaction. The center and OBLS beacons are owned by Safe 0x74d9fb2b.

### Checks

- eth_getCode at block 26,588,000: 295 bytes
- EIP-1967 beacon slot at block 26,588,000: beacon 0x0c294861081817b18a3312fd1eafd32fd5f84142, implementation() 0xd343d5e916667582b21ad2182662c99b2b7b6fbd
- owner() of the beacon at block 26,588,000: 0x74d9fb2b522cf886872ac333480dc4779a4bb214
- Sourcify/Blockscout for 0xe73322ef54a97e794177f082b507cda815a72750: verified
- Sourcify/Blockscout for 0xd343d5e916667582b21ad2182662c99b2b7b6fbd: verified, name AttestationCenter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

- Blockscout: three TaskSubmitted events, in blocks 22,374,211, 22,410,819 and 22,533,718; each task's data named a different policy (0x47a5b002, 0x720ebb57, 0xf1be3ecc). The treasury 0xab9ab739 holds no ETH and no tokens at the block.
- ProtocolRegistry 0x0e4d25f5 runs verified code 0x6e033211; FeePool 0x29091233 runs unverified code. At the block the registry names this center, and task definition 1 keeps the three subscribed policies of the three tasks: 0xf1be3ecc (TransientApprovedCallsPolicy), 0x720ebb57 and 0x47a5b002 (VennGuard), all verified. The fee pool holds no fees for any of them.
- XATU logs of the registry from block 22,000,000 to 26,588,000: five policies registered and subscribed to task definition 1, none unsubscribed: 0xf1be3ecc (TransientApprovedCallsPolicy, for Venn's SampleVennConsumer 0x0d254bb0) and four VennGuards (0x720ebb57, 0x47a5b002, 0x484fc293, 0x6ae06da2), each a Safe guard bound to one Safe. A guard's functions only read its Safe (nonce, hash, checkSignatures) or revert; none starts a Safe transaction. The policies' own admins can disable them or drop the hook's role.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #426, as a candidate: an idle contract is filed while it can still take tasks (the lead).

- 2026-12-10: answered the fee question and named the three subscribed policies for #918; what each protects is in the protected protocol, so it stays a candidate.
- 2026-12-10: rated LOW (an auxiliary check through which nothing can be taken) and confirmed for #960 by casparschwa: every subscribed policy can only refuse.


