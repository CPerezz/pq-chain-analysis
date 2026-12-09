---
id: contract-bade8078-era-bls-key
format: 2
title: A per-era BLS group key, read by a Merkle-trie state verifier, is forgeable
status: confirmed
severity: MEDIUM
justification: A CRQC could forge this era's BLS signature; the caller cannot be repointed, so the only fix is a new deployment.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbade807877e7828d237b50930458dd144c2e2adc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbade807877e7828d237b50930458dd144c2e2adc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Redeploy the verifier against a post-quantum committee key before anything trusts its verdicts.
evidence_level: bytecode
checks:
- id: era-count
  call: "0xbade807877e7828d237b50930458dd144c2e2adc"
  fn: eraCount()(uint256)
  is: 1
  says: the contract holds exactly one era's key material
  for:
  - what
- id: era-key
  call: "0xbade807877e7828d237b50930458dd144c2e2adc"
  data: "0x818036450000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000007fa00000000000000000000000000000000165c963881c718216e3e4570a307c08885af55c274f19488f709afe021ca3d9e567138ab097860d9146e895407bea182000000000000000000000000000000000627d33753b0d90a8eae75363d6b393ab9204076545b3af6caf831903e4bedde4374f1106551b481fb5ea35e59d51c920000000000000000000000000000000000e621a922b2e8db6123b287168358cddb48998e6d49db284ac0a99b68add2c9de231d9cd44cac172b2c38f287310a980000000000000000000000000000000006c666b96c59d6f04ae5ba72948b9a9de47c8536460f44394e1ca18489f4e38ae56e2dc1296b7abe9835040f3df6a4b5"
  says: era(0) returns an epoch length and 288 bytes of BLS12-381 point material (a committee's public key)
  for:
  - what
  - evidence-1
- id: caller
  call: "0x7dc442c0ad12af655620a3f574fc2fb3aa54f524"
  fn: owner()(address)
  is: "0xbaca281c402e340f2cd26cd3438dd5367b75ccb2"
  says: the contract calling this era key has a live owner key
  for:
  - notes
- id: caller-constant
  bytecode: "0x7dc442c0ad12af655620a3f574fc2fb3aa54f524"
  has: 000000000000000000000000bade807877e7828d237b50930458dd144c2e2adc
  says: the caller embeds the era address as a zero-padded PUSH32 constant, so its era source is baked into the code, not read from storage
  for:
  - justification
  - action
  - notes
  - evidence-2
- id: not-proxy
  code: "0xbade807877e7828d237b50930458dd144c2e2adc"
  is: contract
  bytes: 8766
  says: the address is not a proxy
  for:
  - justification
- id: no-owner
  call: "0xbade807877e7828d237b50930458dd144c2e2adc"
  data: "0x8da5cb5b"
  reverts: true
  says: this contract itself exposes no owner function
  for:
  - justification
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: era-count and era-key show the single BLS era; caller-constant shows the address baked into the caller's code; every claim is check-backed and no other finding covers this address."
  claims: "0fedfecffbda2d5f7b04d8452b964da47073c1bae67c7e271afe58e730b44fce"
related: []
---

## What happens

This standalone contract stores one era's BLS12-381 committee public key. A Merkle-trie state verifier calls it, likely to check a committee signature over claimed state in a cross-chain dispute path. A quantum computer that recovers the committee's key can forge a signature and fool the verifier.

## Evidence

- [`eraCount()`](https://etherscan.io/address/0xbade807877e7828d237b50930458dd144c2e2adc#readContract) returns 1, and `era(0)` returns 288 bytes of BLS12-381 point material alongside an epoch length.
- [The caller](https://etherscan.io/address/0x7dc442c0ad12af655620a3f574fc2fb3aa54f524#code) embeds this address as a zero-padded constant in its runtime code; its era source is baked into its logic.

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source). This contract itself has no owner and is not a proxy, so it cannot be changed. Its only known caller, 0x7dc442c0 (a Merkle-trie state verifier by its decompiled code), embeds this address as a zero-padded PUSH32 constant in its runtime code, so the era source is part of the logic rather than a storage setting; its owner is the single key 0xbaca281c. No setter repoints the caller, so the only fix is a new deployment. Nothing is known to move value today: neither address has ever transacted or holds ETH, which keeps this at MEDIUM on the fix-path rule.

### Checks

- Header facts at block 26,590,000.
- Ruled out: this contract holds no ETH, and neither it nor its caller has ever transacted (explorer counters, re-read 2026-12-09).
- The caller's decompiled code reads like a Merkle-trie state verifier; no verified source names it, and what its dispute path gates was not established.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Created at block 26,492,511, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: settled whether the caller can be repointed: the era address is a PUSH32 constant in the caller's code (bytecode check added) and its owner is one key, so the only fix is a new deployment. Severity unchanged.
- 2026-12-09: settled what the caller's dispute path gates: not establishable from unverified bytecode; nothing is known to move value today, so impact stays liveness.
- 2026-12-09: confirmed for #670 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)).
