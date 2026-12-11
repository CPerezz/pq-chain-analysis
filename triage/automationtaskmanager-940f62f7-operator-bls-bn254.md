---
id: automationtaskmanager-940f62f7-operator-bls-bn254
format: 2
title: "Automation task manager records task answers on BN254 quorums quantum can forge"
status: candidate
severity: LOW
justification: "Forged operator keys change only this contract's task records; nothing moves on them here."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x940f62f75cbbbd723d37c9171dc681dfba653b49"
  name: "AutomationTaskManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x940f62f75cbbbd723d37c9171dc681dfba653b49#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Verify a post-quantum aggregate certificate instead of the BN254 quorum check, through an upgrade or a new deployment."
evidence_level: source
checks:
- id: call
  source: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  file: src/core/AutomationTaskManager.sol
  line: 143
  has: checkSignatures(message, quorumNumbers, taskCreatedBlock, nonSignerStakesAndSignature);
  says: respondToTask checks the aggregate BLS signature
  for:
  - what
  - evidence-1
- id: gate
  source: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  file: src/core/AutomationTaskManager.sol
  line: 116
  has: onlyAggregator
  says: only the aggregator may respond
  for:
  - what
- id: record
  source: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  file: src/core/AutomationTaskManager.sol
  line: 158
  has: allTaskResponses[taskResponse.referenceTaskIndex] = keccak256(
  says: it stores the response hash
  for:
  - what
  - evidence-1
- id: square
  source: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  file: src/core/AutomationTaskManager.sol
  line: 198
  has: uint actualSquaredOutput = numberToBeSquared * numberToBeSquared;
  says: the challenge checks a squared number
  for:
  - evidence-2
  - justification
- id: sm
  call: '0x18343aa10e3d2f3a861e5649627324aead987adf'
  fn: automationTaskManager()(address)
  is: '0x940f62f75cbbbd723d37c9171dc681dfba653b49'
  says: the Automation service manager 0x18343aa1, registered with the AVSDirectory, names this task manager
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This task manager, from EigenLayer's number-squaring example AVS, records a task response after its aggregator submits it with the operators' aggregate BLS signature on BN254. Forged operator keys and the aggregator's key record any response.

## Evidence

- [respondToTask](https://etherscan.io/address/0x940f62f75cbbbd723d37c9171dc681dfba653b49#code) calls checkSignatures and stores the response hash.
- Its [challenge](https://etherscan.io/address/0x940f62f75cbbbd723d37c9171dc681dfba653b49#code) compares a squared number, as in EigenLayer's template AVS.

## Reviewer notes

### Mechanism

respondToTask (AutomationTaskManager.sol line 110, onlyAggregator) checks the aggregate signature (line 143) and stores the response hash (line 158); raiseAndResolveChallenge (line 171) lets anyone challenge a wrong square. This is EigenLayer's incredible-squaring template; the service manager 0x18343aa1 names it.

### Checks

- Path state: XATU's traces show the service manager last used at block 20,194,675; this contract's own use was not read.
- eth_getCode at block 26,590,000: 23,455 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x940f62f75cbbbd723d37c9171dc681dfba653b49: verified, name AutomationTaskManager
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Is this deployment in use? A check cannot settle it.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1693: stays a candidate; a check cannot settle its question.
