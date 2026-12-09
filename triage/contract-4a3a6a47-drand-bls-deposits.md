---
id: contract-4a3a6a47-drand-bls-deposits
format: 2
title: A pooled-deposit game settles payouts on the drand BLS randomness beacon
status: candidate
severity: MEDIUM
justification: Settlement trusts drand's BLS12-381 signature; the live proxy admin can upgrade to a different source.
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
impact: liveness
action: Upgrade the implementation through the proxy admin to check a post-quantum randomness source.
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
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-656b9c47-drand-bls-randomness
- contract-5cedc19a-drand-bls-deposits
---

## What happens

This EIP-1967 proxy runs a pooled-deposit game that settles each day's pool using the same drand BLS12-381 randomness beacon as the work-log game at 0x656b9c47. A quantum computer that recovers drand's BLS key can forge a round and choose which deposits this contract treats as final or voided.

## Evidence

- [The implementation](https://etherscan.io/address/0xb912b351a9ef89463c946c214ee0aa776967eea6#code) calls the BLS12-381 map-to-curve and pairing-check precompiles.
- [The proxy](https://etherscan.io/address/0x4a3a6a471e29ca643cf1893e0f93f909129e353b#readProxyContract) holds the same drand public key as 0x656b9c47 and names its own payout token, of which it holds none at the block.

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source). Same drand-verification shape as contract-656b9c47-drand-bls-randomness, under a different implementation family ("Readings": `dayRecord`, `depositOf`, `pool`, `isFinal`, `releaseDeposit`) and a different proxy admin (0x4841eb2b, created by the same factory pattern as the other proxy's admin).

### Checks

- Header facts at block 26,590,000.

### Questions

- Which project runs this game, and whether other pools/days hold deposits.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Its implementation was created at block 26,576,377, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
