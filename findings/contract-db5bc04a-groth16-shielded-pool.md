---
id: contract-db5bc04a-groth16-shielded-pool
format: 2
title: Shielded WETH pool trusts Groth16 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Its proofs rest on a BN254 setup trapdoor; one admin key can set a new verifier once post-quantum circuits exist.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xdb5bc04a3025124979c08bc7aacbff4344a99ab7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdb5bc04a3025124979c08bc7aacbff4344a99ab7#code
  proxy_of: "0x36c22174cf30908a4fbfd6567449e305bfb711bf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x47f1f859b2e4912cd4ad93127bad32470e180fe0"
value:
  usd: 0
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
  call: "0xdb5bc04a3025124979c08bc7aacbff4344a99ab7"
  fn: groth16Verifier()(address)
  is: "0x2ddff6bd6bb5233f09e465832d6ffd42051df556"
  says: the pool names 0x2ddff6bd as its Groth16 verifier
  for:
  - what
  - evidence-1
- id: router-checker
  bytecode: "0x2ddff6bd6bb5233f09e465832d6ffd42051df556"
  has: 77791a8efa7941894b5d02faecd92de500969502
  says: this verifier router embeds a proof checker 0x77791a8e of its own (not the USDC pool's)
  for:
  - evidence-1
  - notes
- id: pairing
  bytecode: "0x77791a8efa7941894b5d02faecd92de500969502"
  has: 60086107cf195a01fa
  says: the embedded proof checker calls the BN254 pairing precompile (address 8), the Groth16 check
  for:
  - what
  - evidence-1
  - justification
- id: bn254-r
  bytecode: "0x77791a8efa7941894b5d02faecd92de500969502"
  has: 30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001
  says: the proof checker holds the BN254 scalar field order
  for:
  - evidence-1
- id: underlying
  call: "0xdb5bc04a3025124979c08bc7aacbff4344a99ab7"
  fn: underlying()(address)
  is: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  says: the pool shields WETH
  for:
  - what
  - evidence-2
- id: supply
  call: "0xdb5bc04a3025124979c08bc7aacbff4344a99ab7"
  fn: shieldedSupply()(uint256)
  is: 0
  says: nothing is shielded in this pool at the block
  for:
  - evidence-2
- id: setter
  selector: "0x36c22174cf30908a4fbfd6567449e305bfb711bf"
  fn: setGroth16Verifier(address)
  says: the pool's implementation has a function to replace the verifier
  for:
  - action
  - justification
- id: setter-admin
  call: "0xdb5bc04a3025124979c08bc7aacbff4344a99ab7"
  data: "0x399f6e240000000000000000000000000000000000000000000000000000000000000001"
  from: "0x47f1f859b2e4912cd4ad93127bad32470e180fe0"
  is: ""
  says: the admin can call setGroth16Verifier
  for:
  - action
  - justification
  - evidence-3
- id: setter-stranger
  call: "0xdb5bc04a3025124979c08bc7aacbff4344a99ab7"
  data: "0x399f6e240000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x7bfa4b9f"
  says: anyone else is refused
  for:
  - justification
  - evidence-3
- id: admin-eoa
  code: "0x47f1f859b2e4912cd4ad93127bad32470e180fe0"
  is: empty
  says: the admin is a key, not a contract
  for:
  - justification
- id: admin-nonce
  nonce: "0x47f1f859b2e4912cd4ad93127bad32470e180fe0"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node: the pool's router leads to a Groth16 checker calling the BN254 pairing precompile, the pool's token and balance read as stated, and setGroth16Verifier succeeds from the admin key (a live account without code) and reverts for anyone else. PQ-7 is classical-exposure; MEDIUM fits, as for the confirmed hinkal cards: the admin can switch the verifier, but only after post-quantum circuits are built. The open question (who runs it) bears on no claim. The card's line naming 0xfc8bf8b6 as sharing its implementation was false (its header facts differ) and now names 0xfe63de39, whose implementation, admin key and router match."
  claims: "c1e51fdf25f887d60b07cc7db177f96dc96de94a8386b177c25f8e662f057e49"
related:
- contract-fc8bf8b6-groth16-shielded-pool
- contract-fe63de39-groth16-shielded-pool
---

## What happens

This beacon proxy is a shielded pool for WETH, with the same implementation and admin key as the USDC pool 0xfe63de39. It unshields on Groth16 proofs checked by a BN254 pairing verifier it names. A quantum attacker who recovers the setup trapdoor can make false proofs pass and take its deposits.

## Evidence

- [The pool's verifier](https://etherscan.io/address/0x2ddff6bd6bb5233f09e465832d6ffd42051df556#code) embeds its own proof checker, which calls the BN254 pairing precompile.
- [The pool](https://etherscan.io/address/0xdb5bc04a3025124979c08bc7aacbff4344a99ab7#readProxyContract) shields WETH; nothing is shielded yet at the block.
- [The admin key](https://etherscan.io/address/0x47f1f859b2e4912cd4ad93127bad32470e180fe0) can replace the verifier with one call; anyone else is refused.

## Reviewer notes

### Mechanism

Same implementation (0x36c22174) and admin key (0x47f1f859, an EOA, not a contract) as the USDC pool 0xfe63de39, and the same verifier router (0x2ddff6bd); the USDC pool 0xfc8bf8b6 runs another implementation (0x0f056f48) under another key. The router (0x2ddff6bd) is distinct bytecode from 0xfc8bf8b6's router and embeds its own proof checker (0x77791a8e, same shape as 0x119dabf5 but different bytecode, likely a different circuit's verifying key).

### Checks

- Header facts at block 26,590,000.
- setGroth16Verifier(0x…01) succeeds as an eth_call from the admin and reverts with 0x7bfa4b9f from any other sender.
- Ruled out: the proxy holds no ETH or WETH balance yet (shieldedSupply is 0).
- Not established: which project runs this pool and who deployed it; it does not change the rating.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Its implementation was created from block 26,445,794 on, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: checked by parithosh:01a257b2-5531 (task #670): MEDIUM kept at step 3 (the admin key can set a new verifier once post-quantum circuits exist, as for the confirmed hinkal cards); the open question on who runs it moved to Checks, and the card now names 0xfe63de39, not 0xfc8bf8b6, as the pool sharing its implementation (their header facts differ), as it does not bear on the rating.
