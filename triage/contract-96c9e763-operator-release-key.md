---
id: contract-96c9e763-operator-release-key
format: 2
title: A second renounced-owner custody box gates release on an unsigned key
status: candidate
severity: CRITICAL
justification: Same mechanism as 0xd44b683d; the owner renounced, so no path ever replaces the one release key.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x96c9e7634c6713c32687df25c72111775c915d5e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x96c9e7634c6713c32687df25c72111775c915d5e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: No fix is possible without a redeploy; retire this address before it is ever used for custody.
evidence_level: bytecode
checks:
- id: releaser
  call: "0x96c9e7634c6713c32687df25c72111775c915d5e"
  fn: releaser()(address)
  is: "0x1a9809c4cf9af6199e7189e964ac0a32456a1c94"
  says: only this address can call release
  for:
  - what
  - justification
- id: releaser-eoa
  code: "0x1a9809c4cf9af6199e7189e964ac0a32456a1c94"
  is: empty
  says: the releaser is a key, not a contract
  for:
  - justification
- id: releaser-nonce
  nonce: "0x1a9809c4cf9af6199e7189e964ac0a32456a1c94"
  is: 0
  says: the releaser key has never sent a transaction at this block, so its public key is not yet on chain
  for:
  - notes
- id: owner-renounced
  call: "0x96c9e7634c6713c32687df25c72111775c915d5e"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: ownership was renounced; nothing can call setReleaser again
  for:
  - justification
  - action
- id: renounce-tx
  tx: "0x5295d5cbfe37b80f750f5c2d12f0adc2b234954a34bfb032570dad38f49e4cf4"
  ok: true
  says: the renounceOwnership transaction succeeded
  for:
  - justification
- id: not-proxy
  code: "0x96c9e7634c6713c32687df25c72111775c915d5e"
  is: contract
  bytes: 10525
  says: the address holds its own logic, not a thin proxy
  for:
  - justification
- id: same-code
  code: "0x96c9e7634c6713c32687df25c72111775c915d5e"
  is: contract
  says: this address runs the same bytecode as 0xd44b683d391c1141a317886a12043887e9dcadb1
  for:
  - what
- id: cap
  call: "0x96c9e7634c6713c32687df25c72111775c915d5e"
  fn: cap()(uint256)
  is: 1000000000000000000
  says: custody can hold up to 1 ETH once lock() is used
  for:
  - what
  - action
- id: reserves
  call: "0x96c9e7634c6713c32687df25c72111775c915d5e"
  fn: reserves()(uint256)
  is: 0
  says: no deposit has been locked here yet
  for:
  - what
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-d44b683d-operator-release-key
---

## What happens

A second copy of the renounced-owner, single-release-key custody contract 0xd44b683d. The owner renounced after setting a releaser that has never signed, and nothing is locked here. Once it signs, a CRQC could recover its key and drain the 1 ETH cap, with no admin able to replace it.

## Evidence

- [The contract](https://etherscan.io/address/0x96c9e7634c6713c32687df25c72111775c915d5e#code) runs the identical bytecode as 0xd44b683d, with its own fixed, never-signed releaser.
- [Ownership is renounced](https://etherscan.io/address/0x96c9e7634c6713c32687df25c72111775c915d5e#readContract); no deposit has been locked yet.

## Reviewer notes

### Mechanism

Same decompiled logic as contract-d44b683d-operator-release-key: `release` checks only `msg.sender == releaser`, and the owner renounced after the one `setReleaser` call, closing the path for good.

### Checks

- Header facts at block 26,590,000.
- Ruled out: not a proxy; no `upgradeTo`/`upgradeToAndCall` selector.

### Questions

- The releaser's public key is not yet exposed (nonce 0 at this block): it has not signed, so a CRQC cannot recover its key from this account today. This is still filed because the contract's design makes exposure certain the first time the releaser acts, with no way to ever change that key.
- Who runs this contract.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Created at block 26,573,855, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
