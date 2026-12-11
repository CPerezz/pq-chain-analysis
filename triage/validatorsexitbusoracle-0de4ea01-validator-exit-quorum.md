---
id: validatorsexitbusoracle-0de4ea01-validator-exit-quorum
format: 2
title: Lido validator exits follow five forgeable oracle keys
status: candidate
severity: MEDIUM
justification: A forged quorum forces Lido validators to exit; the bus is upgradeable and members can move to post-quantum accounts.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-11
block: 26604000
contract:
  address: "0x0de4ea0184c2ad0baca7183356aea5b8d5bf5c6e"
  name: "ValidatorsExitBusOracle"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2c3386b39db89eef0f362a3be0c05a6811e809e3#code
  proxy_of: "0x2c3386b39db89eef0f362a3be0c05a6811e809e3"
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
impact: liveness
action: Move the exit report path to post-quantum keys through a Lido DAO vote, and rotate member accounts meanwhile.
evidence_level: source
checks:
- id: submitter
  source: '0x2c3386b39db89eef0f362a3be0c05a6811e809e3'
  file: contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol
  line: 224
  has: 'if (!hasRole(SUBMIT_DATA_ROLE, sender) && !_isConsensusMember(sender)) {'
  says: the report submitter must hold the submit role or be a consensus member
  for:
  - evidence-1
  - what
- id: consensus-hash
  source: '0x2c3386b39db89eef0f362a3be0c05a6811e809e3'
  file: contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol
  line: 153
  has: '_checkConsensusData(data.refSlot, data.consensusVersion, reportDataHash);'
  says: the submitted data must match the report hash HashConsensus reached consensus on
  for:
  - evidence-1
  - what
- id: member-index
  source: '0x7fadb6358950c5faa66cb5eb8ee5147de3df355a'
  file: contracts/0.8.9/oracle/HashConsensus.sol
  line: 865
  has: 'uint256 memberIndex = _getMemberIndex(_msgSender());'
  says: a report is counted against the caller's entry in the member list, not against a signature
  for:
  - what
- id: quorum
  call: '0x7fadb6358950c5faa66cb5eb8ee5147de3df355a'
  fn: getQuorum()(uint256)
  is: '5'
  says: five members' reports reach consensus for a frame
  for:
  - what
  - justification
- id: members
  call: '0x7fadb6358950c5faa66cb5eb8ee5147de3df355a'
  fn: getMembers()(address[],uint256[])
  is:
  - ['0xc4f2704273598d51a0ec76a31c12553ec8f5a891', '0xe75a431a98487dc69a14bdd13d858e3238e9c1b3', '0xc77d0bf3aa4778e36a89cdc8bbc9c34d8060637d', '0xc7442d4d8f3ffea0fa4a18ad3062c8137ce21749', '0x56b3ea8016da18c6e8cd8135492d242f0de0dbbc', '0x4e3f2deeb59eb9a205d82d17647b3e56422e0fee', '0xd524101c3c40f71fce7b9312d299603880a06bdb', '0x99cd2ef33040879d40bbc77df81863d97f13c64d', '0x5e8ed9f10307ed6fa793a347e4d0f407d00b9c6f']
  - [15842879, 15842879, 15835679, 15842879, 15842879, 15842879, 15842879, 15832799, 15838559]
  says: nine addresses are the exit bus committee members at the block
  for:
  - what
- id: exit-emit
  source: '0x2c3386b39db89eef0f362a3be0c05a6811e809e3'
  file: contracts/0.8.9/oracle/ValidatorsExitBus.sol
  line: 1126
  has: 'emit ValidatorExitRequest('
  says: the report's requests leave as ValidatorExitRequest events for each named validator
  for:
  - evidence-2
  - what
- id: resumed
  call: '0x0de4ea0184c2ad0baca7183356aea5b8d5bf5c6e'
  fn: isPaused()(bool)
  is: 'false'
  says: the exit bus is not paused, so the path is open
  for:
  - what
- id: role-count
  call: '0x7fadb6358950c5faa66cb5eb8ee5147de3df355a'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x66a484cf1a3c6ef8dfd59d24824943d2853a29d96f34a01271efc55774452a51'
  is: '1'
  says: one address holds MANAGE_MEMBERS_AND_QUORUM_ROLE
  for:
  - justification
- id: role-holder
  call: '0x7fadb6358950c5faa66cb5eb8ee5147de3df355a'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x66a484cf1a3c6ef8dfd59d24824943d2853a29d96f34a01271efc55774452a51'
  - '0'
  is: '0x0000000000000000000000003e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: Lido's Aragon Agent manages the committee's members and quorum
  for:
  - justification
- id: project
  source: '0x2c3386b39db89eef0f362a3be0c05a6811e809e3'
  file: contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol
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

Lido's exit bus sends validators their exit requests once five oracle members' calls agree on a report; the requests
make the named validators leave the beacon chain. A quantum computer recovers members' keys, forges the quorum and
forces any Lido validator to exit, stalling its staking.

## Evidence

- [ValidatorsExitBusOracle.submitReportData](https://etherscan.io/address/0x2c3386b39db89eef0f362a3be0c05a6811e809e3#code)
  runs when not paused, takes the report only from a consensus member whose call matches HashConsensus's record, and
  processes the exit requests it carries.
- [ValidatorsExitBus](https://etherscan.io/address/0x2c3386b39db89eef0f362a3be0c05a6811e809e3#code) emits a
  ValidatorExitRequest for each validator pubkey named in the report.

## Reviewer notes

### Mechanism

An oracle member calls submitReportData (contracts/0.8.9/oracle/ValidatorsExitBusOracle.sol, line 147) while the bus
is resumed (the CircuitBreaker committee 0x8772E3a2 can pause it; isPaused() is false at the block). The caller must
hold SUBMIT_DATA_ROLE or be in HashConsensus's member list (line 148, same check as the AccountingOracle), and
_checkConsensusData (line 152) reverts unless the data hash matches what HashConsensus 0x7FaDB635 recorded for the
frame: five of its nine members (getQuorum and getMembers at the block) must have called in the same report.
_handleConsensusReportData (line 156) bounds the total exit balance through the OracleReportSanityChecker and runs
_processExitRequestsList (contracts/0.8.9/oracle/ValidatorsExitBus.sol, line 988), which emits
ValidatorExitRequest(moduleId, nodeOpId, valIndex, pubkey, timestamp) for every packed request (line 1126). Lido's
ejectors turn those requests into EIP-7002 withdrawals through the TriggerableWithdrawalsGateway
(0xDC00116a), whose submitEip7002Exits path the same bus source shows (line 440).

No signature is verified: five members' keys decide which validators exit. A quantum computer recovers five of the
nine member keys from their public keys and exits arbitrary Lido validators in one report. The proxy is an
OssifiableProxy whose admin slot holds Lido's Aragon Agent 0x3e40d73e, which also solely holds
MANAGE_MEMBERS_AND_QUORUM_ROLE on the bus's HashConsensus, so a DAO vote can swap the bus, and each member can move
its own account to post-quantum authorization without any contract change.

### Checks

- getQuorum() and getMembers() on the bus's HashConsensus at the block give the quorum and the members.
- isPaused() reads false, so the exit path is open at the block.
- The member nonce shows the committee acts from plain keys on chain.
- Ruled out: the sanity checker caps the exited balance per report, and requests are per validator pubkey, so a
  forged report exits validators in bulk rather than moving funds directly.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26604000.
