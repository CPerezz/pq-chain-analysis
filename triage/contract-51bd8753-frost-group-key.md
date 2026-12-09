---
id: contract-51bd8753-frost-group-key
format: 2
title: A quantum computer could recover the custody group key this contract publishes
status: candidate
severity: MEDIUM
justification: Any group key it publishes could be broken; its one session has none yet.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x51bd8753be21d7c8839095689a8576e9e9325410#code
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
impact: 
action: Move these approvals to a post-quantum scheme in a new deployment before it holds value, and point the custody DAOs at it.
evidence_level: bytecode
checks:
- id: group-key
  call: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  data: "0x7c6259c658cbfcc7e7ff1707b4b9e9393013a9e33fd04e423ee154bb94f491aeaee6e12e"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: its one key-generation session has no group key
  for: [what, evidence-1]
- id: real-session
  tx: "0x5e567aaa5616bea1d7a000865039a21e8c181be97e6f706df1d6def06091df1a"
  to: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  ok: true
  says: the deployer opened that session
  for: [evidence-1]
- id: real-share
  tx: "0x972d64ae3e37c31e4fd091350d8d294b22d5f8f972fe2d8a966e8a12fbeccf34"
  to: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  ok: true
  says: a participant step of that session
  for: [evidence-1]
- id: no-proxy
  storage: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable]
- id: no-upgrade
  selector: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification]
- id: no-owner
  call: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  fn: "owner()(address)"
  reverts: true
  says: the contract answers no owner
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This contract runs the distributed key generation of a custody group and publishes the group's secp256k1 public
key (its one session has none yet). A quantum computer could compute the secret of any group key it publishes.

## Evidence

- [Its session](https://etherscan.io/address/0x51bd8753be21d7c8839095689a8576e9e9325410#code) has no
  group key at the block; the deployer and two participants ran its steps.
- [The deployer opened that session](https://etherscan.io/tx/0x5e567aaa5616bea1d7a000865039a21e8c181be97e6f706df1d6def06091df1a)
  on 2026-12-02.

## Reviewer notes

### Mechanism

Participants submit verifiable secret-sharing commitments and public-key shares (points handled with `modexp`), approve
the group public key, and the coordinator publishes it (`getGroupPublicKey(bytes32 session)`); the signing
coordinator reads key shares from it (`getPublicKeySharePoint`). Part of a threshold-custody stack deployed twice by `0x46cbf096` after the study's block (68 contracts, all
unverified): a key-generation coordinator publishes the group's x-only secp256k1 key, a signing coordinator runs
FROST sessions, a BIP340 verifier checks signatures, and three custody DAOs (`0x4e677e6d`, `0x2ec0a5a9`,
`0x9ad02a6b`) embed the second coordinator and verifier. A DAO's `0x370a2ab5`, open to anyone, records
`approvedOperations(opHash)` when a session's group signature over it verifies; the vault `0xad083319` embeds the
DAO `0x4e677e6d`. A quantum computer recovers the group secret from the published key and signs any operation.

### Checks

- Block 26,588,000: unverified, not a proxy, no owner. Holds nothing, as does every contract of the stack.
- Same code as the second coordinator `0x94185d6b` (its own entry).
- Found with the post-snapshot sweep of task #465 (named by the curves session as part of the same stack).

### Questions

- Who runs the system is not established; the code is unverified.
- Whether this first deployment will finish a key is not established.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #465, filed on the owner's request with the post-snapshot sweep).
