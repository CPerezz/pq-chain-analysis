---
id: contract-656b9c47-drand-bls-randomness
format: 2
title: A work-log game stores rounds of the drand BLS randomness beacon
status: candidate
severity: MEDIUM
justification: Its rounds rest on drand's BLS12-381 key; the fix is an upgrade through the proxy's fixed admin contract.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x656b9c47e896a4b615b6a766e317fa72c6396b10"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x656b9c47e896a4b615b6a766e317fa72c6396b10#code
  proxy_of: "0x91908af72b307f191d4f24f58bd18dd8b6f07ef1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: pairing
  bytecode: "0x91908af72b307f191d4f24f58bd18dd8b6f07ef1"
  has: 600f5afa
  says: the implementation calls the BLS12-381 pairing-check precompile (address 0x0f)
  for:
  - what
  - evidence-1
  - justification
- id: map
  bytecode: "0x91908af72b307f191d4f24f58bd18dd8b6f07ef1"
  has: 60105afa
  says: the implementation calls the BLS12-381 map-to-curve precompile (address 0x10)
  for:
  - what
  - evidence-1
- id: pubkey
  call: "0x656b9c47e896a4b615b6a766e317fa72c6396b10"
  fn: drandPublicKey()(bytes)
  is: "0x000000000000000000000000000000000d1fec758c921cc22b0e17e63aaf4bcb5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a0000000000000000000000000000000003cf0f2896adee7eb8b5f01fcad3912212c437e0073e911fb90022d3e760183c8c4b450b6a0a6c3ac6a5776a2d106451000000000000000000000000000000000e5db2b6bfbb01c867749cadffca88b36c24f3012ba09fc4d3022c5c37dce0f977d3adb5d183c7477c442b1f045152730000000000000000000000000000000001a714f2edb74119a2f2b0d5a7c75ba902d163700a61bc224ededd8e63aef7be1aaf8e93d7a9718b047ccddb3eb5d68b"
  says: the contract holds a 256-byte BLS12-381 public key
  for:
  - what
  - evidence-2
- id: drand-constants
  call: "0x656b9c47e896a4b615b6a766e317fa72c6396b10"
  fn: roundAt(uint256)(uint256)
  args:
  - 1796760000
  is: 34652212
  says: the contract's round math matches drand's quicknet genesis (1,692,803,367) and 3-second period
  for:
  - what
  - evidence-2
- id: caller-live
  call: "0x656b9c47e896a4b615b6a766e317fa72c6396b10"
  fn: runs()(address)
  is: "0xc6af36bc9750c630f290736a9359409e36821276"
  says: the proxy is wired and in active use
  for:
  - what
- id: admin-eoa
  code: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
  is: contract
  says: the proxy admin is a contract (a factory/admin controller)
  for:
  - notes
- id: admin-fixed
  bytecode: "0x656b9c47e896a4b615b6a766e317fa72c6396b10"
  has: 7f00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c
  says: the proxy's code fixes its admin contract 0x42166ee1, the only address it lets upgrade it
  for:
  - justification
  - notes
- id: upgrade-only
  bytecode: "0x656b9c47e896a4b615b6a766e317fa72c6396b10"
  has: 63278f794360e11b
  says: the admin path accepts upgradeToAndCall
  for:
  - justification
- id: name
  bytecode: "0x91908af72b307f191d4f24f58bd18dd8b6f07ef1"
  has: 44696e65576f726b4c6f67
  says: the implementation names itself DineWorkLog (its EIP-712 domain name)
  for:
  - notes
- id: repair-owner
  storage: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
  slot: "0x0"
  is: "0x000000000000000000000000594aa03b18762051377f78cdb173b3fc3f95caac"
  says: the admin contract's owner is 0x594aa03b
  for:
  - notes
- id: repair-owner-key
  code: "0x594aa03b18762051377f78cdb173b3fc3f95caac"
  is: empty
  says: that owner is a key
  for:
  - notes
- id: repair-owner-nonce
  nonce: "0x594aa03b18762051377f78cdb173b3fc3f95caac"
  is: 0
  says: that key has not yet sent a transaction
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25e73-e6f5-77ac-8777-939d973e31fb, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pairing, map, pubkey and drand-constants show a quicknet drand check; admin-fixed and repair-owner the upgrade path; the payout question stays open"
  claims: "2bc1e7f502d905d8135ad8e35a86fc1852b3cfad5d05c39d545ba01d107f5425"
- who: "casparschwa:T-01a26020-6207-7277-babc-141d8406a69a, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pairing, map, pubkey and drand-constants show a quicknet drand check read by live sibling games; the seat and draw question stays open"
  claims: "89e30e84c475940b20938b5bbcbe7510fe8f897b8557a5d6337300f3dfea18d8"
related: []
---

## What happens

This proxy runs a "work log" game that stores rounds of drand's quicknet BLS12-381 randomness beacon. A drand round has one valid signature, so a quantum computer that recovers drand's key cannot change a round; it can only post future rounds early. Whether early knowledge pays out is open.

## Evidence

- [The implementation](https://etherscan.io/address/0x91908af72b307f191d4f24f58bd18dd8b6f07ef1#code) calls the BLS12-381 map-to-curve and pairing-check precompiles (addresses 0x10 and 0x0f).
- [The proxy](https://etherscan.io/address/0x656b9c47e896a4b615b6a766e317fa72c6396b10#readProxyContract) holds a 256-byte BLS12-381 public key whose round arithmetic matches drand's quicknet chain parameters, and is wired to a live companion contract (`runs()`).

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source). This is one of many EIP-1967 proxies created by a single factory (admin 0x42166ee1); its implementation is a "WorkLog" contract whose functions (`settledAt`, `roundAt`, `roundTime`, event `Wired`) read a companion contract (`runs()`) and store a drand round once its BLS signature verifies against the stored public key. The admin contract can upgrade the implementation, so there is an upgrade path to a different randomness source.

### Checks

- Read from the disassembly (unverified): postBeacon(uint64,bytes) has no caller, phase or round-time check; it requires a round not yet posted and a valid signature, then stores sha256(signature) and the time. The contract makes no value-moving call.
- Upgrade: the proxy accepts upgradeToAndCall only from its fixed admin, a "Repair" contract whose owner 0x594aa03b (a key that has not yet sent a transaction) announces a repair 12 hours ahead. No setter of the drand key was found.
- Who runs it: not established; "Dine" names its contracts and token, not a team.
- Header facts at block 26,590,000.
- Ruled out: the proxy holds no ETH.
- Read from the disassembly: the randomness for a time t (0x520c8561, 0x266ea8f5) is the drand round for t if it was posted within 300 s of t, else a fallback; a key holder can learn any future round early, not change one.
- Readers of the round in this deployment (selectors in their code): DineDealing 0xffd19816 (deal and draw rounds shuffle tickets into seats), DineFloor 0x20de5c0c (moves the game's DINE token in orders and refunds), the deal storage 0x691b9247 and DineBrainCheck 0x52975c7a ("not a drawn ticket"). HourPost and the fight purse call DineDealing's 0x23fc7923, which reads the round.
- ETH moves only as 0.005 ETH bonds and deposits through HourPost, PayBook and Record; all of it came from and went back to 0x92165c0D (XATU, to block 26,600,041).

### Questions

- Does any payment depend on a dealt seat or draw? The contracts that pay ETH or move DINE reach code that reads the round, but whether a seat or draw changes who is paid, or how much, is not established from the bytecode. Severity and impact wait on it.

### History

- 2026-12-10: checked by casparschwa (#1217): the round deals seats and draws; whether any payment depends on them is not established. Stays a candidate.
- 2026-12-10: checked by casparschwa (#1048): a forged round cannot pick an outcome (a drand round has one valid signature), only be known early; What happens corrected, impact and action left empty until the question is answered. Stays a candidate.
- 2026-12-09: reported by CPerezz:01a257fe. Its implementation was created at block 26,581,708, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
