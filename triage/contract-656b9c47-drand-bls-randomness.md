---
id: contract-656b9c47-drand-bls-randomness
format: 2
title: A work-log game settles rounds on the drand BLS randomness beacon
status: candidate
severity: MEDIUM
justification: Settlement trusts drand's BLS12-381 signature; the live proxy admin can upgrade to a different source.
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
impact: liveness
action: Upgrade the implementation through the proxy admin to check a post-quantum randomness source.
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
  - action
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This EIP-1967 proxy runs a "work log" game settling on drand's BLS12-381 public randomness beacon (the quicknet chain, by genesis and period). A quantum computer that recovers drand's BLS secret key can forge future rounds and pick which settlement outcome this contract accepts.

## Evidence

- [The implementation](https://etherscan.io/address/0x91908af72b307f191d4f24f58bd18dd8b6f07ef1#code) calls the BLS12-381 map-to-curve and pairing-check precompiles (addresses 0x10 and 0x0f).
- [The proxy](https://etherscan.io/address/0x656b9c47e896a4b615b6a766e317fa72c6396b10#readProxyContract) holds a 256-byte BLS12-381 public key whose round arithmetic matches drand's quicknet chain parameters, and is wired to a live companion contract (`runs()`).

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source). This is one of many EIP-1967 proxies created by a single factory (admin 0x42166ee1, which also created dozens of sibling proxies by `CREATE`); its implementation is a "WorkLog" contract whose functions (`settledAt`, `roundAt`, `roundTime`, event `Wired`) read a companion contract (`runs()`) and gate settlement on a drand round's BLS signature verifying against the stored public key. The owner/factory can redeploy or repoint the proxy's implementation (EIP-1967 admin slot), so there is an upgrade path to a different randomness source.

### Checks

- Header facts at block 26,590,000.
- Ruled out: the proxy holds no ETH; whatever it pays out moves through its companion contracts, not read here.

### Questions

- Which project runs this game and what a settlement actually releases.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Its implementation was created at block 26,581,708, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
