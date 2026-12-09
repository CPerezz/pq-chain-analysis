---
id: contract-5cedc19a-drand-bls-deposits
format: 2
title: A second pooled-deposit game settles payouts on the drand BLS beacon
status: candidate
severity: MEDIUM
justification: Settlement trusts drand's BLS12-381 signature; the live proxy admin can upgrade to a different source.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5cedc19aa610de2ad2e88695a956122bc7a8d14f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5cedc19aa610de2ad2e88695a956122bc7a8d14f#code
  proxy_of: "0x4520fa79f4a2fa69d8e97c427a421125518075f9"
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
impact: liveness
action: Upgrade the implementation through the proxy admin to check a post-quantum randomness source.
evidence_level: bytecode
checks:
- id: pairing
  bytecode: "0x4520fa79f4a2fa69d8e97c427a421125518075f9"
  has: 600f5afa
  says: the implementation calls the BLS12-381 pairing-check precompile (address 0x0f)
  for:
  - what
  - evidence-1
  - justification
- id: map
  bytecode: "0x4520fa79f4a2fa69d8e97c427a421125518075f9"
  has: 60105afa
  says: the implementation calls the BLS12-381 map-to-curve precompile (address 0x10)
  for:
  - what
  - evidence-1
- id: pubkey
  call: "0x5cedc19aa610de2ad2e88695a956122bc7a8d14f"
  fn: drandPublicKey()(bytes)
  is: "0x000000000000000000000000000000000d1fec758c921cc22b0e17e63aaf4bcb5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a0000000000000000000000000000000003cf0f2896adee7eb8b5f01fcad3912212c437e0073e911fb90022d3e760183c8c4b450b6a0a6c3ac6a5776a2d106451000000000000000000000000000000000e5db2b6bfbb01c867749cadffca88b36c24f3012ba09fc4d3022c5c37dce0f977d3adb5d183c7477c442b1f045152730000000000000000000000000000000001a714f2edb74119a2f2b0d5a7c75ba902d163700a61bc224ededd8e63aef7be1aaf8e93d7a9718b047ccddb3eb5d68b"
  says: the contract holds the same 256-byte BLS12-381 public key as the other two proxies in this family
  for:
  - what
  - evidence-2
- id: supply-token
  call: "0x5cedc19aa610de2ad2e88695a956122bc7a8d14f"
  fn: supplyToken()(address)
  is: "0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c"
  says: the contract pays out in a dedicated token it names
  for:
  - what
- id: no-deposit
  call: "0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c"
  fn: balanceOf(address)(uint256)
  args:
  - "0x5cedc19aa610de2ad2e88695a956122bc7a8d14f"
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
- contract-4a3a6a47-drand-bls-deposits
---

## What happens

This EIP-1967 proxy is a third deployment of the same pooled-deposit game as 0x4a3a6a47, settling on the same drand BLS12-381 randomness beacon. A quantum computer that recovers drand's BLS secret key can forge a round and choose which deposits this contract treats as final or voided.

## Evidence

- [The implementation](https://etherscan.io/address/0x4520fa79f4a2fa69d8e97c427a421125518075f9#code) calls the BLS12-381 map-to-curve and pairing-check precompiles.
- [The proxy](https://etherscan.io/address/0x5cedc19aa610de2ad2e88695a956122bc7a8d14f#readProxyContract) holds the same drand public key as the other two proxies in this family and names its own payout token, of which it holds none at the block.

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source). Identical "Readings" shape to contract-4a3a6a47-drand-bls-deposits, a separate deployment with its own payout token and proxy admin (0x42166ee1, the same admin as the work-log game 0x656b9c47).

### Checks

- Header facts at block 26,590,000.

### Questions

- Which project runs this game, and whether other pools/days hold deposits.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Its implementation was created at block 26,581,699, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
