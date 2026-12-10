---
id: measurementprofileregistry-c25556d1-risk-council-signatures
format: 2
title: Tplus measurement registry approves enclave builds on ECDSA operator keys
status: confirmed
severity: MEDIUM
justification: 'A forged pair of operator keys schedules the build list the network trusts, and the committee must upgrade.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc25556d17bcee2a1342b3c5388e30bd713339c75"
  name: "MeasurementProfileRegistry"
  project: tplus
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc25556d17bcee2a1342b3c5388e30bd713339c75#code
  proxy_of: "0x0332b398506ea017e26232820b57d9f6864140e5"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the credential manager's operators to post-quantum contract signers, which the check asks through ERC-1271.
evidence_level: source
checks:
- id: verify
  source: '0x0332b398506ea017e26232820b57d9f6864140e5'
  file: src/governance/GovernanceCore.sol
  line: 722
  has: if (!signer.isValidSignatureNowCalldata(digest, signatures[signerIndex])) {
  says: each committee member's signature is checked with Solady's SignatureCheckerLib
  for:
  - what
  - evidence-1
  - justification

  - justification
- id: ecdsa-no-code
  source: '0x0332b398506ea017e26232820b57d9f6864140e5'
  file: SignatureCheckerLib.sol
  line: 90
  has: if iszero(extcodesize(signer)) {
  says: a member without code is checked with ECDSA, one with code through ERC-1271
  for:
  - evidence-1
  - action
- id: schedule
  source: '0x0332b398506ea017e26232820b57d9f6864140e5'
  file: src/MeasurementProfileRegistry.sol
  lines:
  - 130
  - 134
  has: _committee(),
  says: the committee schedules a kind's approved measurements
  for:
  - what
- id: committee
  source: '0x0332b398506ea017e26232820b57d9f6864140e5'
  file: src/MeasurementProfileRegistry.sol
  line: 361
  has: return credentialManager.isOperator(account);
  says: committee members are the credential manager's operators
  for:
  - what
  - evidence-2
- id: replace
  source: '0x0332b398506ea017e26232820b57d9f6864140e5'
  file: src/MeasurementProfileRegistry.sol
  line: 165
  has: _replaceProfiles(kind, newProfiles);
  says: on execute the new list replaces the kind's approved measurements
  for:
  - what
- id: unsigned-exec
  source: '0x0332b398506ea017e26232820b57d9f6864140e5'
  file: src/governance/GovernanceCore.sol
  lines:
  - 559
  - 560
  has: if (block.timestamp < op.upperEtaSeconds) revert NotReady(op.upperEtaSeconds);
  says: anyone executes a scheduled operation once its upper delay passes
  for:
  - what
  - evidence-3
- id: veto
  source: '0x0332b398506ea017e26232820b57d9f6864140e5'
  file: src/MeasurementProfileRegistry.sol
  line: 234
  has: _core.veto(opId, _council(), councilSigners, councilSignatures);
  says: the security council can veto a pending operation
  for:
  - what
  - evidence-3
- id: manager
  call: '0xc25556d17bcee2a1342b3c5388e30bd713339c75'
  fn: credentialManager()(address)
  is: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  says: the credential manager that names operators and the council
  for:
  - evidence-2
  - notes
- id: threshold
  call: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  fn: committeeThreshold()(uint256)
  is: 2
  says: two operator signatures schedule
  for:
  - what
  - evidence-2
  - justification

  - justification
- id: op1
  call: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  fn: isOperator(address)(bool)
  args:
  - '0xde93668ef8b8d0cb1941f0a7d5f3c1b3b31f454d'
  is: true
  says: first operator
  for:
  - evidence-2
- id: op2
  call: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  fn: isOperator(address)(bool)
  args:
  - '0x1473d24f3d08f27fb6ccf5e1d70990979da75ca6'
  is: true
  says: second operator
  for:
  - evidence-2
- id: op1-code
  code: '0xde93668ef8b8d0cb1941f0a7d5f3c1b3b31f454d'
  is: empty
  says: the first operator has no code
  for:
  - evidence-2
- id: op2-code
  code: '0x1473d24f3d08f27fb6ccf5e1d70990979da75ca6'
  is: empty
  says: the second operator has no code
  for:
  - evidence-2
- id: delays
  logs: '0xc25556d17bcee2a1342b3c5388e30bd713339c75'
  topic: '0x7c29637c95bbfdc33c77da9accd2a65ce1ebf0717fc05e89d04489681bae1d0f'
  from: 26574447
  count: 11
  has: fd20
  says: eleven delay pairs set, the longest wait 64,800 seconds
  for:
  - evidence-3
  - what
- id: sc-threshold
  call: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  fn: securityCouncilThreshold()(uint256)
  is: 3
  says: three security council signatures veto
  for:
  - notes
- id: team
  source: '0x0332b398506ea017e26232820b57d9f6864140e5'
  file: src/MeasurementProfileRegistry.sol
  line: 16
  has: 'contract MeasurementProfileRegistry is TPlusUUPSUpgradeable'
  says: the registry's verified source builds on Tplus's upgrade base
  for:
  - project
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: committeeThreshold is 2 over two operators without code, and GovernanceCore.sol:722 checks each with Solady's checker, which uses ECDSA for a member without code."
  claims: "f593c3c03717eade3524403b0123dc072761473ffebda7e06d4c4d9ff7d0dc9c"
related: []
---

## What happens

This Tplus registry lists the approved enclave builds for each service. Two operator keys of its credential manager, checked with ECDSA, schedule a new list; anyone applies it after six to eighteen hours unless the security council vetoes. A quantum attacker with two keys can schedule a build list.

## Evidence

- [_verifySignatures](https://etherscan.io/address/0x0332b398506ea017e26232820b57d9f6864140e5#code) checks each committee member with Solady's checker, which uses ECDSA for a member without code.
- [_isCommitteeMember](https://etherscan.io/address/0x0332b398506ea017e26232820b57d9f6864140e5#code) takes the [credential manager](https://etherscan.io/address/0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95#code)'s operators, two of them signing; both operators read have no code.
- [DelayBoundsChanged](https://etherscan.io/address/0xc25556d17bcee2a1342b3c5388e30bd713339c75#events) set the wait before anyone may execute at 6 to 18 hours; the security council can veto until then.

## Reviewer notes

### Mechanism

scheduleSetProfiles (MeasurementProfileRegistry.sol, lines 120 to 140) calls GovernanceCore.schedule with the committee: the credential manager's operators and its committeeThreshold. _verifySignatures (GovernanceCore.sol, lines 701 to 726) checks each member with Solady isValidSignatureNowCalldata, which recovers with ecrecover for a member without code and asks ERC-1271 otherwise. executeSetProfiles without council signatures succeeds after the upper delay (line 560) and replaces the kind's profiles (line 165); with security council signatures, after the lower delay, which is 0. vetoOperation needs the security council's threshold. The eleven delay pairs set at initialize run from 21,600 to 64,800 seconds. The committee also schedules delay changes and, through the upgrade op type, upgrades. The registry holds nothing.

### Checks

- eth_getCode at block 26,590,000: 61 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x0332b398506ea017e26232820b57d9f6864140e5
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0x0332b398506ea017e26232820b57d9f6864140e5 can upgrade: _authorizeUpgrade in TPlusUUPSUpgradeable does not always revert
- Sourcify/Blockscout for 0xc25556d17bcee2a1342b3c5388e30bd713339c75: not verified
- Sourcify/Blockscout for 0x0332b398506ea017e26232820b57d9f6864140e5: verified, name MeasurementProfileRegistry
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out under EIP-8151: a member with code is asked through ERC-1271, so moving to code does not break the committee.
- Not established: whether the credential manager has operators beyond the two read.

- Two of the credential manager's operators are named in the checks, both without code, and committeeThreshold is 2: forging those two keys schedules a profile list whoever else is on the committee, so the count of operators does not change the rating.
- What an approved build allows is downstream of this registry: the manager attests keys against these profiles, and the contracts those keys move value for are not readable from this address; the registry holds nothing.
- The veto is the security council's, three signatures of it, checked the same way.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment filled from verified source and the contract's event history.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.
