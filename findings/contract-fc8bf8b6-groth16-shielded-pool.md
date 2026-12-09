---
id: contract-fc8bf8b6-groth16-shielded-pool
format: 2
title: Shielded USDC pool trusts Groth16 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Its proofs rest on a BN254 setup trapdoor; one admin key can set a new verifier once post-quantum circuits exist.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xfc8bf8b613cae37db53003ec6a306a62d5a0b7c5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfc8bf8b613cae37db53003ec6a306a62d5a0b7c5#code
  proxy_of: "0x0f056f48c84acdde00bc8603170b42d65e87c395"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe9800c616e813a259710d383464e06a608d28be7"
value:
  usd: 93
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Build post-quantum circuits and a hash-based verifier, then point the pool at it with setGroth16Verifier.
evidence_level: bytecode
checks:
- id: verifier
  call: "0xfc8bf8b613cae37db53003ec6a306a62d5a0b7c5"
  fn: groth16Verifier()(address)
  is: "0xa4db4893b4659a33eec494c9b65aa66f77207741"
  says: the pool names 0xa4db4893 as its Groth16 verifier
  for:
  - what
  - evidence-1
- id: router-settle
  bytecode: "0xa4db4893b4659a33eec494c9b65aa66f77207741"
  has: 6395efb429652a6951ec0a6962b058fe97012304
  says: the verifier router embeds the address of the settle verifier 0x6395efb4
  for:
  - evidence-1
  - notes
- id: settle-pairing-verifier
  bytecode: "0x6395efb429652a6951ec0a6962b058fe97012304"
  has: 119dabf52fbe8377a7123de6931536a7a7831aa8
  says: the settle verifier embeds the address of the proof checker 0x119dabf5
  for:
  - evidence-1
  - notes
- id: pairing
  bytecode: "0x119dabf52fbe8377a7123de6931536a7a7831aa8"
  has: 60086107cf195a01fa
  says: the proof checker calls the BN254 pairing precompile (address 8), the Groth16 check
  for:
  - what
  - evidence-1
  - justification
- id: bn254-r
  bytecode: "0x119dabf52fbe8377a7123de6931536a7a7831aa8"
  has: 30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001
  says: the proof checker holds the BN254 scalar field order
  for:
  - evidence-1
- id: underlying
  call: "0xfc8bf8b613cae37db53003ec6a306a62d5a0b7c5"
  fn: underlying()(address)
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: the pool shields USDC
  for:
  - what
  - evidence-2
- id: supply
  call: "0xfc8bf8b613cae37db53003ec6a306a62d5a0b7c5"
  fn: shieldedSupply()(uint256)
  is: 93335574
  says: 93.34 USDC is shielded in the pool
  for:
  - evidence-2
- id: setter
  selector: "0x0f056f48c84acdde00bc8603170b42d65e87c395"
  fn: setGroth16Verifier(address)
  says: the pool's implementation has a function to replace the verifier
  for:
  - action
  - justification
- id: setter-admin
  call: "0xfc8bf8b613cae37db53003ec6a306a62d5a0b7c5"
  data: "0x399f6e240000000000000000000000000000000000000000000000000000000000000001"
  from: "0xe9800c616e813a259710d383464e06a608d28be7"
  is: ""
  says: the admin can call setGroth16Verifier
  for:
  - action
  - justification
  - evidence-3
- id: setter-stranger
  call: "0xfc8bf8b613cae37db53003ec6a306a62d5a0b7c5"
  data: "0x399f6e240000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x7bfa4b9f"
  says: anyone else is refused
  for:
  - justification
  - evidence-3
- id: admin-eoa
  code: "0xe9800c616e813a259710d383464e06a608d28be7"
  is: empty
  says: the admin is a key, not a contract
  for:
  - justification
  - notes
- id: admin-nonce
  nonce: "0xe9800c616e813a259710d383464e06a608d28be7"
  min: 1
  says: the admin key has sent transactions, so it is live
  for:
  - justification
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node: the pool's router leads to a Groth16 checker calling the BN254 pairing precompile, the pool's token and balance read as stated, and setGroth16Verifier succeeds from the admin key (a live account without code) and reverts for anyone else. PQ-7 is classical-exposure; MEDIUM fits, as for the confirmed hinkal cards: the admin can switch the verifier, but only after post-quantum circuits are built. The open question (who runs it) bears on no claim."
  claims: "2a8c5357920a87df4d8dfa636ab0910c32521cf69739759f4d82b151ed65351e"
related:
- contract-db5bc04a-groth16-shielded-pool
- contract-fe63de39-groth16-shielded-pool
---

## What happens

This beacon proxy is a shielded pool for USDC. It accepts its users' private transfers and unshields on Groth16 proofs, checked by a BN254 pairing verifier it names. A quantum attacker who recovers the setup trapdoor can make false proofs pass and take what the pool holds.

## Evidence

- [The pool's verifier](https://etherscan.io/address/0xa4db4893b4659a33eec494c9b65aa66f77207741#code) leads to a [proof checker](https://etherscan.io/address/0x119dabf52fbe8377a7123de6931536a7a7831aa8#code) that calls the BN254 pairing precompile.
- [The pool](https://etherscan.io/address/0xfc8bf8b613cae37db53003ec6a306a62d5a0b7c5#readProxyContract) holds 93.34 USDC of shielded balances.
- [The admin](https://etherscan.io/address/0xe9800c616e813a259710d383464e06a608d28be7) can replace the verifier with one call; anyone else is refused.

## Reviewer notes

### Mechanism

Beacon proxy (beacon 0xc5dfad82, whose owner is the same key) running implementation 0x0f056f48 (decompiled with heimdall 0.9.2; no verified source). The implementation keeps a note tree and spent nullifiers (isSpent, isValidAnchor, treeSize) and calls the address stored as groth16Verifier. That is 0xa4db4893, a router that embeds three verifier addresses (legacy 0x2ddff6bd, settle 0x6395efb4, and a settlement gateway); settle embeds 0x119dabf5, a snarkjs-style Groth16 checker calling ecPairing with all gas less 2,000. The implementation's modexp calls are BabyJubJub arithmetic (its revert text says so), not RSA.

### Checks

- Header facts at block 26,590,000.
- setGroth16Verifier(0x…01) succeeds as an eth_call from the admin and reverts with 0x7bfa4b9f from any other sender.
- Ruled out: the proxy holds no ETH; the shielded token is USDC only.
- Not established: which project runs it, and which of the router's verifiers each pool action uses; every path named leads to a BN254 pairing check, so it does not change the rating.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Its implementations were created from block 26,445,794 on, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: checked by parithosh:01a257b2-5531 (task #670): MEDIUM kept at step 3 (the admin key can set a new verifier once post-quantum circuits exist, as for the confirmed hinkal cards); the open question on who runs it moved to Checks, as it does not bear on the rating.
