---
id: contract-826dd08a-drand-bls-work-log
format: 2
title: A standalone work-log game settles rounds on the drand BLS beacon
status: candidate
severity: MEDIUM
justification: Settlement trusts drand's BLS12-381 signature; the deployer key can redeploy to a different source.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x826dd08a0076d0dff4b35779b2dacbda34b4d61c#code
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
  txs_90d: 0
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: pairing
  bytecode: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  has: 600f
  says: the contract calls the BLS12-381 pairing-check precompile (address 0x0f)
  for:
  - what
  - evidence-1
  - justification
- id: drand-key
  call: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  fn: drandPublicKey()(bytes)
  is: "0x000000000000000000000000000000000d1fec758c921cc22b0e17e63aaf4bcb5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a0000000000000000000000000000000003cf0f2896adee7eb8b5f01fcad3912212c437e0073e911fb90022d3e760183c8c4b450b6a0a6c3ac6a5776a2d106451000000000000000000000000000000000e5db2b6bfbb01c867749cadffca88b36c24f3012ba09fc4d3022c5c37dce0f977d3adb5d183c7477c442b1f045152730000000000000000000000000000000001a714f2edb74119a2f2b0d5a7c75ba902d163700a61bc224ededd8e63aef7be1aaf8e93d7a9718b047ccddb3eb5d68b"
  says: the contract holds a 256-byte BLS12-381 G2 public key, drand's unchained format
  for:
  - what
  - evidence-2
- id: genesis
  call: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  fn: DRAND_GENESIS()(uint256)
  is: 1692803367
  says: the stored drand genesis time matches drand's public quicknet chain (genesis 2023-08-23T20:09:27Z)
  for:
  - evidence-2
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This standalone contract ("DineWorkLog") settles rounds of a game on drand's public BLS12-381 randomness beacon, checked against drand's key with the pairing precompile. A quantum computer that recovers drand's BLS key can forge rounds and pick the settlement outcome.

## Evidence

- [The contract](https://etherscan.io/address/0x826dd08a0076d0dff4b35779b2dacbda34b4d61c#code) calls the BLS12-381 pairing-check precompile (address 0x0f) to verify a posted beacon round.
- [It holds](https://etherscan.io/address/0x826dd08a0076d0dff4b35779b2dacbda34b4d61c#readContract) a BLS12-381 G2 public key and a genesis time matching drand's public quicknet chain.

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source). Deployed directly (not behind a proxy, not through the factory that created the already-filed 0x656b9c47 drand card); same deployer (0xcf1959eB8C004C30e4636B05a6dD741f6109f617) as the Lockheads and DineFloorKeys contracts below. Exposes `postBeacon(uint64,bytes)`, `roundAt`, `roundTime`, `settledAt`, `slotOf`, `tickets`, `plan`, `endSetup`, `setup`, `voided`, `runs` — the same shape of "work log settles on drand" game as 0x656b9c47, but complete in its own bytecode rather than behind a beacon proxy. `setup()` names a companion contract (0x14F63914aaC39EeFC8184ecC62A2431CdC676b8a) not otherwise explored.

### Checks

- eth_getCode at block 26,590,000: 24,546 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x826dd08a0076d0dff4b35779b2dacbda34b4d61c: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the contract holds no ETH; Blockscout shows no transactions to it since it deployed

### Questions

- Which project runs this game, what a settlement releases, and what the companion contract at `setup()` (0x14F63914aaC39EeFC8184ecC62A2431CdC676b8a) does.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Created at block 26,576,388, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
