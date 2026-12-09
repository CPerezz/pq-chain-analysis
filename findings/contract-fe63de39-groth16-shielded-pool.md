---
id: contract-fe63de39-groth16-shielded-pool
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
  address: "0xfe63de3917d3f423d3f8f7262b08ef392ac4760f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfe63de3917d3f423d3f8f7262b08ef392ac4760f#code
  proxy_of: "0x36c22174cf30908a4fbfd6567449e305bfb711bf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x47f1f859b2e4912cd4ad93127bad32470e180fe0"
value:
  usd: 4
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
  call: "0xfe63de3917d3f423d3f8f7262b08ef392ac4760f"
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
  call: "0xfe63de3917d3f423d3f8f7262b08ef392ac4760f"
  fn: underlying()(address)
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: the pool shields USDC
  for:
  - what
  - evidence-2
- id: supply
  call: "0xfe63de3917d3f423d3f8f7262b08ef392ac4760f"
  fn: shieldedSupply()(uint256)
  is: 3975000
  says: 3.975 USDC is shielded in the pool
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
  call: "0xfe63de3917d3f423d3f8f7262b08ef392ac4760f"
  data: "0x399f6e240000000000000000000000000000000000000000000000000000000000000001"
  from: "0x47f1f859b2e4912cd4ad93127bad32470e180fe0"
  is: ""
  says: the admin can call setGroth16Verifier
  for:
  - action
  - justification
  - evidence-3
- id: setter-stranger
  call: "0xfe63de3917d3f423d3f8f7262b08ef392ac4760f"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node: the pool's router leads to a Groth16 checker calling the BN254 pairing precompile, the pool's token and balance read as stated, and setGroth16Verifier succeeds from the admin key (a live account without code) and reverts for anyone else. PQ-7 is classical-exposure; MEDIUM fits, as for the confirmed hinkal cards: the admin can switch the verifier, but only after post-quantum circuits are built. The open question (who runs it) bears on no claim."
  claims: "5d01fe01041e1016803df23c48f8141b01b5a52e2834c72a491af5ce7e4bebb2"
related:
- contract-fc8bf8b6-groth16-shielded-pool
- contract-db5bc04a-groth16-shielded-pool
---

## What happens

This beacon proxy is a shielded pool for USDC. It unshields on Groth16 proofs checked by a BN254 pairing verifier it names. A quantum attacker who recovers the setup trapdoor can make false proofs pass and take what the pool holds.

## Evidence

- [The pool's verifier](https://etherscan.io/address/0x2ddff6bd6bb5233f09e465832d6ffd42051df556#code) embeds its own proof checker, which calls the BN254 pairing precompile.
- [The pool](https://etherscan.io/address/0xfe63de3917d3f423d3f8f7262b08ef392ac4760f#readProxyContract) holds 3.975 USDC of shielded balances.
- [The admin key](https://etherscan.io/address/0x47f1f859b2e4912cd4ad93127bad32470e180fe0) can replace the verifier with one call; anyone else is refused.

## Reviewer notes

### Mechanism

Beacon proxy (beacon 0x0ba556e7, owner the key 0x47f1f859) running implementation 0x36c22174 (no verified source), the same as the WETH pool 0xdb5bc04a; a USDC pool distinct from 0xfc8bf8b6 (other beacon, admin and router). It names router 0x2ddff6bd, which embeds the proof checker 0x77791a8e calling ecPairing.

### Checks

- Header facts at block 26,590,000.
- setGroth16Verifier(0x…01) succeeds as an eth_call from the admin and reverts with 0x7bfa4b9f from any other sender.
- Ruled out: the proxy holds no ETH; Blockscout counts no direct transactions (its activity is internal calls).
- Not established: which project runs this pool and who deployed it; it does not change the rating.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Its implementation was created from block 26,445,794 on, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: checked by parithosh:01a257b2-5531 (task #670): MEDIUM kept at step 3 (the admin key can set a new verifier once post-quantum circuits exist, as for the confirmed hinkal cards); the open question on who runs it moved to Checks, as it does not bear on the rating.
