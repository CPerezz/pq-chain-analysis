---
id: contract-1a0bf9be-groth16-shielded-pool
format: 2
title: Shielded pool trusts Groth16 proofs a quantum computer could forge
status: candidate
severity: MEDIUM
justification: The proof check rests on a BN254 setup trapdoor; one live admin key can set a new verifier.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c#code
  proxy_of: "0x12d3b677860e5f0bf593c4c96cb602d8c16ad765"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe9800c616e813a259710d383464e06a608d28be7"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Build post-quantum circuits and a hash-based verifier, then point the pool at it through the beacon's admin key.
evidence_level: bytecode
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-fc8bf8b6-groth16-shielded-pool
checks:
- id: verifier-slot
  storage: "0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c"
  slot: "0x9"
  is: "0x000000000000000000000000379220dcbb0de90cdae54f641d96858fd9a901c1"
  says: the pool holds the verifier router 0x379220dc in a settable storage slot
  for:
  - what
  - evidence-1
- id: router-pairing
  bytecode: "0x379220dcbb0de90cdae54f641d96858fd9a901c1"
  has: b03cce41f74eb4aa88d6efb687d014dbde4bf658
  says: the verifier router embeds the address of the proof checker 0xb03cce41
  for:
  - evidence-1
  - notes
- id: pairing
  bytecode: "0xb03cce41f74eb4aa88d6efb687d014dbde4bf658"
  has: 60086107cf195a01fa
  says: the proof checker calls the BN254 pairing precompile (address 8), the Groth16 check
  for:
  - what
  - evidence-1
  - justification
- id: bn254-r
  bytecode: "0xb03cce41f74eb4aa88d6efb687d014dbde4bf658"
  has: 30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001
  says: the proof checker holds the BN254 scalar field order
  for:
  - evidence-1
- id: beacon-owner
  call: "0xc7cab88febd05d98a17d532b0e3ab435a6b56b7c"
  fn: owner()(address)
  is: "0xe9800c616e813a259710d383464e06a608d28be7"
  says: the beacon's owner, who can repoint the implementation
  for:
  - action
  - justification
  - evidence-2
- id: admin-eoa
  code: "0xe9800c616e813a259710d383464e06a608d28be7"
  is: empty
  says: the admin is a key, not a contract
  for:
  - justification
- id: admin-nonce
  nonce: "0xe9800c616e813a259710d383464e06a608d28be7"
  min: 1
  says: the admin key has sent transactions, so it is live
  for:
  - justification
- id: no-value
  code: "0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c"
  is: contract
  bytes: 295
  says: the proxy holds code; it holds no ETH and no priced token balance at the block
  for:
  - evidence-2
---

## What happens

This beacon proxy shares its admin key with the shielded USDC pool 0xfc8bf8b6, but runs different code. It stores a verifier router's address in its own storage, which today resolves to a chain checking a BN254 pairing. A quantum attacker who recovers the setup trapdoor can make false proofs pass.

## Evidence

- [The pool](https://etherscan.io/address/0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c#readProxyContract) holds the verifier router 0x379220dc in storage slot 9, settable by an admin function of its implementation.
- [The router](https://etherscan.io/address/0x379220dcbb0de90cdae54f641d96858fd9a901c1#code) leads to a [proof checker](https://etherscan.io/address/0xb03cce41f74eb4aa88d6efb687d014dbde4bf658#code) that calls the BN254 pairing precompile; the pool holds no funds of its own at the block.

## Reviewer notes

### Mechanism

Beacon proxy (beacon 0xc7cab88f, owned by the same key 0xe9800c61 that admins the fc8bf8b6/db5bc04a/fe63de39 pools) running implementation 0x12d3b677 (decompiled with heimdall 0.9.2; no verified source). The implementation is a fee-governed registry (feeGovernor, transferFeeBps) distinct from the USDC/WETH pool code, but one of its functions (selector 0x4fb645b4, a state-machine-gated payable call) makes a staticcall to the address held in storage slot 9 (store_j), which is 0x379220dc at this block. That router embeds 0xb03cce41, a snarkjs-style Groth16 checker calling ecPairing with all gas less 2,000 (same shape as the proof checker 0x119dabf5 used by the other three pools, different deployment).

### Checks

- Header facts at block 26,590,000.
- Ruled out: the proxy holds no ETH or token balance at the block (shielded balance, if any, sits in the funds this verifier gates, not read here).

### Questions

- Which asset or action this pool's deposit/withdraw path moves, and whether it has held value before.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Its implementation was created at block 26,445,795, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.

