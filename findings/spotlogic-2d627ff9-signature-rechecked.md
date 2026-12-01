---
id: spotlogic-2d627ff9-signature-rechecked
format: 2
title: Gluon spot exits stop if the operator's account takes real code
status: candidate
severity: HIGH
justification: Halted-app exits recheck old operator signatures; no upgrade runs while off, so funds lock.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d627ff93d32f5febb04d68409a889895b4aef2d'
  name: SpotLogic
  project: gluon
  code: verified
  code_url: https://etherscan.io/address/0x2d627ff93d32f5febb04d68409a889895b4aef2d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: funds-locked
action: Keep the operator account 0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8 free of real code until every user
  has exited the halted app.
evidence_level: source
checks:
- id: recover
  source: '0x2d627ff93d32f5febb04d68409a889895b4aef2d'
  file: SpotLogic.sol
  line: 1741
  has: ecrecover(hash, v, r, s);
  says: entries are recovered with ecrecover
  for:
  - evidence-1
- id: rechecked
  source: '0x2d627ff93d32f5febb04d68409a889895b4aef2d'
  file: SpotLogic.sol
  line: 2105
  has: require(entry.signer == operator, "failed to verify signature");
  says: an entry counts only if the stored operator signed it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: halt-exit
  source: '0x2d627ff93d32f5febb04d68409a889895b4aef2d'
  file: SpotLogic.sol
  lines:
  - 2035
  - 2039
  has: Entry memory entry = parseAndValidateEntry(entry_, signature, account);
  says: the exit while halted needs an operator-signed balance entry
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: no-upgrade
  source: '0x2d627ff93d32f5febb04d68409a889895b4aef2d'
  file: SpotLogic.sol
  line: 1905
  has: function upgrade() external override whenOn onlyUpgradeOperator {
  says: the logic can be replaced only while the app is on
  for:
  - evidence-2
  - justification
  - what
- id: activate-only-logic
  source: '0x2d627ff93d32f5febb04d68409a889895b4aef2d'
  file: SpotLogic.sol
  line: 1242
  has: function activate(uint32 appId) external override onlyCurrentLogic(appId) provisioned(appId) {
  says: only the current logic can install a new version
  for:
  - justification
- id: 'off'
  call: '0x2d627ff93d32f5febb04d68409a889895b4aef2d'
  fn: isOn()(bool)
  is: 'false'
  says: the app is switched off at the block
  for:
  - evidence-2
  - justification
  - what
- id: operator
  call: '0x2d627ff93d32f5febb04d68409a889895b4aef2d'
  fn: operator()(address)
  is: '0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8'
  says: the stored operator
  for:
  - action
- id: operator-eoa
  code: '0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8'
  is: empty
  says: the operator account has no code today
  for:
  - action
- id: app-eth
  call: '0x75ace7a086ea0fb1a79e43cc6331ad053d8c67cb'
  fn: getBalance(uint32,address)(uint256)
  args:
  - '2'
  - '0x0000000000000000000000000000000000000000'
  is: '6555736859311926002'
  says: Gluon holds 6.56 ETH of users' deposits for this app
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d627ff9, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
  note: 'moved: Gluon SpotLogic: the spot app is halted and users exit only with balance entries the operator signed
    before the halt, re-checked on chain at exit; no upgrade runs while the app is off, so if the operator''s account
    takes real code app 2''s 6.56 ETH stays locked and nobody gains. Moved to signature-rechecked, PQ-15, HIGH funds-locked
    (as the Gluon Custodian 0xce00901a). Candidate: app 2''s ERC-20 balances need the Deposited logs. Refuter agreed
    with no objection.'
related: []
---

## What happens

Gluon's spot app is switched off; users take their funds back by showing a balance entry the operator signed before the halt. If the operator account takes real code, those signatures no longer recover and the app's 6.56 ETH stays locked.

## Evidence

- [exitOnHalt](https://etherscan.io/address/0x2d627ff93d32f5febb04d68409a889895b4aef2d#code) accepts only an entry whose recovered signer is the stored operator.
- [upgrade](https://etherscan.io/address/0x2d627ff93d32f5febb04d68409a889895b4aef2d#code) runs only while the app is on, and the app is off at the block.

## Reviewer notes

### Mechanism

Gluon.withdraw(appId 2) calls SpotLogic.debit; with the app OFF (state 0, isOn false) the live path is EXIT_ON_HALT -> exitOnHalt (lines 2035-2043), which calls parseAndValidateEntry: parseEntry recovers the signer with ecrecover (lines 1741, 1812) and requires entry.signer == operator (line 2105), then proves the entry in the last confirmed balances root. operator is set in the constructor (line 1893) and no function writes it. Replacing the logic needs upgrade(), which is whenOn (line 1905); Gluon.activate is callable only by the current logic (line 1242), so with the app off no new logic can be installed. The operator cannot submit new roots while off (submit is whenOn, line 2075), so it cannot void users' entries without migrating. The app's ETH balance in Gluon is 6.56 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: upgrade is whenOn and upgradeOperator is zero; Gluon.activate needs the current logic as caller.
- Ruled out: the replay of 0x06751d741f6d9bfeff3982352049ccc3e72afe0e87d5421c8c8229dea656335a fails under EIP-8151 with no code at the signer; that transaction calls Gluon 0x75ace7a086ea0fb1a79e43cc6331ad053d8c67cb, so a sender-gas-limit notice belongs there.

### Questions

- Which ERC-20 balances does Gluon hold for app 2 at the block (getBalance(2, token) for each deposited token, from the Deposited logs of 0x2d627ff93d32f5febb04d68409a889895b4aef2d)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
