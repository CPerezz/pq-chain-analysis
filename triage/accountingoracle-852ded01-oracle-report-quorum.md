---
id: accountingoracle-852ded01-oracle-report-quorum
format: 2
title: stETH's daily reward report lands on five forgeable oracle keys
status: candidate
severity: MEDIUM
justification: A forged quorum rebases all of stETH; the stack is upgradeable and each member can move to a post-quantum account.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-11
block: 26604000
contract:
  address: "0x852ded011285fe67063a08005c71a85690503cee"
  name: "AccountingOracle"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe4f03d1107d1905b6f2a28fcb6af221e0ce19136#code
  proxy_of: "0xe4f03d1107d1905b6f2a28fcb6af221e0ce19136"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Put an oracle stack whose report quorum checks post-quantum keys to a Lido DAO vote, and move member accounts meanwhile.
evidence_level: source
checks:
- id: submitter
  source: '0xe4f03d1107d1905b6f2a28fcb6af221e0ce19136'
  file: contracts/0.8.9/oracle/AccountingOracle.sol
  line: 472
  has: 'if (!hasRole(SUBMIT_DATA_ROLE, sender) && !_isConsensusMember(sender)) {'
  says: the report submitter must hold the submit role or be a consensus member
  for:
  - evidence-1
  - what
- id: consensus-hash
  source: '0xe4f03d1107d1905b6f2a28fcb6af221e0ce19136'
  file: contracts/0.8.9/oracle/BaseOracle.sol
  line: 313
  has: 'if (hash != report.hash) {'
  says: the submitted data must match the report hash HashConsensus reached consensus on
  for:
  - evidence-1
  - what
- id: member-index
  source: '0xd624b08c83baecf0807dd2c6880c3154a5f0b288'
  file: contracts/0.8.9/oracle/HashConsensus.sol
  line: 865
  has: 'uint256 memberIndex = _getMemberIndex(_msgSender());'
  says: a report is counted against the caller's entry in the member list, not against a signature
  for:
  - evidence-2
  - what
- id: quorum
  call: '0xd624b08c83baecf0807dd2c6880c3154a5f0b288'
  fn: getQuorum()(uint256)
  is: '5'
  says: five members' reports reach consensus for a frame
  for:
  - what
  - justification
- id: members
  call: '0xd624b08c83baecf0807dd2c6880c3154a5f0b288'
  fn: getMembers()(address[],uint256[])
  is:
  - ['0xc4f2704273598d51a0ec76a31c12553ec8f5a891', '0xe75a431a98487dc69a14bdd13d858e3238e9c1b3', '0xc77d0bf3aa4778e36a89cdc8bbc9c34d8060637d', '0xc7442d4d8f3ffea0fa4a18ad3062c8137ce21749', '0x56b3ea8016da18c6e8cd8135492d242f0de0dbbc', '0x4e3f2deeb59eb9a205d82d17647b3e56422e0fee', '0xd524101c3c40f71fce7b9312d299603880a06bdb', '0x99cd2ef33040879d40bbc77df81863d97f13c64d', '0x5e8ed9f10307ed6fa793a347e4d0f407d00b9c6f']
  - [15839999, 15839999, 15839999, 15839999, 15839999, 15839999, 15839999, 15832799, 15839999]
  says: nine addresses are the oracle committee members at the block
  for:
  - what
- id: rebase
  source: '0xe4f03d1107d1905b6f2a28fcb6af221e0ce19136'
  file: contracts/0.8.9/oracle/AccountingOracle.sol
  line: 529
  has: 'IReportReceiver(LOCATOR.accounting()).handleOracleReport('
  says: the consensus report lands on Lido's accounting and rebases the token
  for:
  - what
  - action
- id: role-count
  call: '0xd624b08c83baecf0807dd2c6880c3154a5f0b288'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x66a484cf1a3c6ef8dfd59d24824943d2853a29d96f34a01271efc55774452a51'
  is: '1'
  says: one address holds MANAGE_MEMBERS_AND_QUORUM_ROLE
  for:
  - justification
- id: role-holder
  call: '0xd624b08c83baecf0807dd2c6880c3154a5f0b288'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x66a484cf1a3c6ef8dfd59d24824943d2853a29d96f34a01271efc55774452a51'
  - '0'
  is: '0x0000000000000000000000003e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: Lido's Aragon Agent manages the committee's members and quorum
  for:
  - justification
- id: project
  source: '0xe4f03d1107d1905b6f2a28fcb6af221e0ce19136'
  file: contracts/0.8.9/oracle/AccountingOracle.sol
  line: 1
  has: 'SPDX-FileCopyrightText: 2025 Lido <info@lido.fi>'
  says: the verified source names the team
  for:
  - project
- id: member-nonce
  nonce: '0xc4f2704273598d51a0ec76a31c12553ec8f5a891'
  is: 1
  says: a committee member has sent transactions on chain
  for:
  - what
sources:
- who: "skylenet:T-01a263ab-e7a5-7169-8360-edd83918a4bf"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Lido's oracle committee reports the validators' balances each frame; AccountingOracle processes the report once
five members' calls agree in HashConsensus, and rebases every stETH holder on it. A quantum computer recovers
members' keys and reports as five of them, minting stETH that nothing backs.

## Evidence

- [AccountingOracle.submitReportData](https://etherscan.io/address/0xe4f03d1107d1905b6f2a28fcb6af221e0ce19136#code)
  takes the report only from a member whose call matches the consensus HashConsensus recorded, then rebases Lido.
- [HashConsensus](https://etherscan.io/address/0xd624b08c83baecf0807dd2c6880c3154a5f0b288#code) counts each report
  against the caller's entry in its member list and reaches consensus at its quorum value.

## Reviewer notes

### Mechanism

Nine addresses (getMembers at block 26,604,000) call AccountingOracle.submitReportData (contracts/0.8.9/oracle/
AccountingOracle.sol, line 360). The caller must hold SUBMIT_DATA_ROLE or be in HashConsensus's member list
(_checkMsgSenderIsAllowedToSubmitData, line 470). _checkConsensusData (contracts/0.8.9/oracle/BaseOracle.sol, line
300) reverts unless keccak256(abi.encode(data)) equals the consensus report hash that HashConsensus 0xD624B08C
recorded for the frame. In HashConsensus._submitReport (line 609) the member's call is counted per report hash by
_getMemberIndex(_msgSender()) (line 865), and consensus is reached when the variants' votes reach _quorum (5).
getMembers() at the block lists nine members. The last member's submitReportData then runs
_handleConsensusReportData: the OracleReportSanityChecker bounds the report, StakingRouter balances and
WithdrawalQueue.onOracleReport update, and IReportReceiver(LOCATOR.accounting()).handleOracleReport (line 529)
rebases stETH's total pooled ether.

No signature is verified in these contracts: the committee attests by calls from nine plain keys, five of which
decide. A quantum computer that recovers five members' private keys from their public keys reports any balances in
their place. The OracleReportSanityChecker's per-frame bounds slow an inflation but the frames repeat, and the
report also drives withdrawal finalization and exit processing, so a forged report reaches the whole of Lido's
backing. The proxy is an OssifiableProxy whose admin slot holds Lido's Aragon Agent 0x3e40d73e (the same address
holds MANAGE_MEMBERS_AND_QUORUM_ROLE on HashConsensus), so a DAO vote can swap the oracle stack, and each member can
also move its own account to post-quantum authorization without any contract change.

### Checks

- getQuorum() and getMembers() on HashConsensus at the block give the quorum and the nine members (see checks).
- The role checks show Lido's Aragon Agent is the only holder of MANAGE_MEMBERS_AND_QUORUM_ROLE.
- The member nonce shows the committee acts from plain keys on chain, whose public keys are exposed.
- Ruled out: no pause on submitReportData (only the exit bus is pausable); the consensus hash binds the data, so a
  forged report still needs the five members' calls in the same frame.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26604000.
