---
id: contract-4a3a6a47-drand-bls-deposits
format: 2
title: A pooled-deposit game checks rounds of the drand BLS randomness beacon
status: candidate
severity: MEDIUM
justification: Its rounds rest on drand's BLS12-381 key; the fix is an upgrade through the proxy's fixed admin contract.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4a3a6a471e29ca643cf1893e0f93f909129e353b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4a3a6a471e29ca643cf1893e0f93f909129e353b#code
  proxy_of: "0xb912b351a9ef89463c946c214ee0aa776967eea6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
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
  bytecode: "0xb912b351a9ef89463c946c214ee0aa776967eea6"
  has: 600f5afa
  says: the implementation calls the BLS12-381 pairing-check precompile (address 0x0f)
  for:
  - what
  - evidence-1
  - justification
- id: map
  bytecode: "0xb912b351a9ef89463c946c214ee0aa776967eea6"
  has: 60105afa
  says: the implementation calls the BLS12-381 map-to-curve precompile (address 0x10)
  for:
  - what
  - evidence-1
- id: pubkey
  call: "0x4a3a6a471e29ca643cf1893e0f93f909129e353b"
  fn: drandPublicKey()(bytes)
  is: "0x000000000000000000000000000000000d1fec758c921cc22b0e17e63aaf4bcb5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a0000000000000000000000000000000003cf0f2896adee7eb8b5f01fcad3912212c437e0073e911fb90022d3e760183c8c4b450b6a0a6c3ac6a5776a2d106451000000000000000000000000000000000e5db2b6bfbb01c867749cadffca88b36c24f3012ba09fc4d3022c5c37dce0f977d3adb5d183c7477c442b1f045152730000000000000000000000000000000001a714f2edb74119a2f2b0d5a7c75ba902d163700a61bc224ededd8e63aef7be1aaf8e93d7a9718b047ccddb3eb5d68b"
  says: the contract holds the same 256-byte BLS12-381 public key as the work-log game at 0x656b9c47
  for:
  - what
  - evidence-2
- id: supply-token
  call: "0x4a3a6a471e29ca643cf1893e0f93f909129e353b"
  fn: supplyToken()(address)
  is: "0x7277e20423d62b5bc0511c2546b168a80c0b4633"
  says: the contract pays out in a dedicated token it names
  for:
  - what
- id: no-deposit
  call: "0x7277e20423d62b5bc0511c2546b168a80c0b4633"
  fn: balanceOf(address)(uint256)
  args:
  - "0x4a3a6a471e29ca643cf1893e0f93f909129e353b"
  is: 0
  says: the proxy holds none of its payout token at the block
  for:
  - evidence-2
- id: admin-fixed
  bytecode: "0x4a3a6a471e29ca643cf1893e0f93f909129e353b"
  has: 7f0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f
  says: the proxy's code fixes its admin contract 0x4841eb2b, the only address it lets upgrade it
  for:
  - justification
  - notes
- id: upgrade-only
  bytecode: "0x4a3a6a471e29ca643cf1893e0f93f909129e353b"
  has: 63278f794360e11b
  says: the admin path accepts upgradeToAndCall
  for:
  - justification
- id: no-posts
  logs: "0x4a3a6a471e29ca643cf1893e0f93f909129e353b"
  topic: "0x1b4e919bf12ad0485f86f9403791439db16baea25b03118ddc41a5bffc5d0ce5"
  from: 26576380
  count: 0
  says: the game's posting event, emitted by the function that checks the drand round, never fired before the block
  for:
  - evidence-2
  - notes
- id: repair-owner
  storage: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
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
  note: "tools/verify_card.py, another model, from --prepare: pairing and map show the drand check, pubkey and no-posts the stored key and an unused game, admin-fixed the upgrade path; the payout question stays open"
  claims: "a2c036f973b8df113ca212c7fbf0f4c8d3b3c29f1afbe61ec3b5d8f27b7292e4"
- who: "casparschwa:T-01a26020-6207-7277-babc-141d8406a69a, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pairing and map show the drand check, pubkey and no-posts the stored key and an unused game; the payout question stays open"
  claims: "b04f0f0210a640734fb6918e2f6c3f33f2e7afa6267207727f7113338fbb56d4"
related:
- contract-656b9c47-drand-bls-randomness
- contract-5cedc19a-drand-bls-deposits
---

## What happens

This proxy runs a pooled-deposit game that checks rounds of drand's BLS12-381 randomness beacon. A drand round has one valid signature, so a quantum computer that recovers drand's key cannot change a round; it can only post future rounds early. Whether early knowledge pays out here is open.

## Evidence

- [The implementation](https://etherscan.io/address/0xb912b351a9ef89463c946c214ee0aa776967eea6#code) calls the BLS12-381 map-to-curve and pairing-check precompiles.
- [The proxy](https://etherscan.io/address/0x4a3a6a471e29ca643cf1893e0f93f909129e353b#readProxyContract) holds the same drand public key as 0x656b9c47 and names its own payout token, of which it holds none at the block.

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source). Same drand-verification shape as contract-656b9c47-drand-bls-randomness, under a different implementation family ("Readings": `dayRecord`, `depositOf`, `pool`, `isFinal`, `releaseDeposit`) and a different proxy admin (0x4841eb2b, created by the same factory pattern as the other proxy's admin).

### Checks

- Read from the disassembly (unverified): the drand check is reached only from the payable posting function 0x010bcaa0, whose result goes into the day record; releaseDeposit pays the poster ETH (0.1 ETH plus a stored amount) once 3,600 blocks have passed and the deposit is unsettled, so finality rests on a timer and challenges, not on the round. What the stored randomness selects is not established.
- The game was never used: no posting event before the block, and no deposit or token transfer (Blockscout).
- Upgrade: the proxy accepts upgradeToAndCall only from its fixed admin, a "Repair" contract whose owner 0x594aa03b (a key that has not yet sent a transaction) announces a repair 12 hours ahead. No setter of the drand key was found.
- Who runs it: not established. Its sibling contracts and token carry "Dine" names (DineToken, DineWorkLog), which name contracts, not a team.
- Header facts at block 26,590,000.
- No contract has read this game: XATU traces to block 26,600,041 show only one pool(4) read (0xfe313112) by a Desk constructor. Its deployment's setup 0x14f63914 was never locked.
- Its own payouts do not depend on the round being unknown: releaseDeposit returns a poster's bond once 3,600 blocks pass unchallenged, and a challenge pays only when posted data contradicts the block proofs; a key holder can learn rounds early, not change them.

### Questions

- Does any payment depend on the round this game stores? What the round selects, and whether any reader of this game pays on it, is not established from the bytecode. Severity and impact wait on it.

### History

- 2026-12-10: checked by casparschwa (#1217): its own payouts (bond release, challenge reward) do not depend on the round being unknown, and no contract has read it; what the round selects and whether a reader pays on it is not established. Stays a candidate.
- 2026-12-10: checked by casparschwa (#1048): a forged round cannot pick an outcome (a drand round has one valid signature), only be known early; What happens corrected, impact and action left empty until the question is answered. Stays a candidate.
- 2026-12-09: reported by CPerezz:01a257fe. Its implementation was created at block 26,576,377, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
