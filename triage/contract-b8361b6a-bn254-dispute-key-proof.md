---
id: contract-b8361b6a-bn254-dispute-key-proof
format: 2
title: Floor's dispute answers rest on BN254 keys a discrete log forges
status: candidate
severity: MEDIUM
justification: A forged key proof decides a dispute against a party; the admin's key can upgrade the checks.
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb8361b6a007ce0ad31a8dbd70cc81037dd10419b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdf54e4797996a43fd0c4607633f501e29e5f4413#code
  proxy_of: "0xdf54e4797996a43fd0c4607633f501e29e5f4413"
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
impact: funds-loss
action: Upgrade the dispute entries so key proofs do not rest on BN254 discrete logs.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xb8361b6a007ce0ad31a8dbd70cc81037dd10419b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000df54e4797996a43fd0c4607633f501e29e5f4413'
  says: the proxy's EIP-1967 slot names the dispute implementation 0xdf54e479
  for: [what]
- id: admin-slot
  storage: '0xb8361b6a007ce0ad31a8dbd70cc81037dd10419b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the proxy's admin slot names 0x4841eb2b, which can upgrade it
  for: [justification, action]
- id: sel-answer-1
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '639a0ce382'
  says: the dispatcher carries the answer entry 0x9a0ce382
  for: [what, evidence-2]
- id: sel-answer-2
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '63afd86264'
  says: the dispatcher carries the answer entry 0xafd86264
  for: [what, evidence-2]
- id: sel-keys
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '6365cb256c'
  says: the dispatcher carries the key entry 0x65cb256c
  for: [what]
- id: ecmul-g1
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '60018252602082019260028452604083015260408260608160075afa'
  says: derives a public key with the ecMul precompile, input 1, 2, a scalar (s times the generator 1,2)
  for: [what, evidence-1]
- id: ecmul-point
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '60405192835260208301938452604083015260408260608160075afa'
  says: a second ecMul call multiplies a point by a scalar on the same path
  for: [what]
- id: r-order
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '7f30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47600381838181819609090891800914'
  says: the code bounds scalars by the alt_bn128 group order r and reduces over r (MULMOD, ADDMOD)
  for: [justification]
- id: rev-ecmul
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '466c6f6f724b6579733a2065634d756c206661696c6564'
  says: 'the ecMul failure revert reads FloorKeys: ecMul failed'
  for: [evidence-1]
- id: rev-keys
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '466c6f6f723a206e6f742074686520636f6d706c61696e742773206b657973'
  says: 'the mismatch revert reads Floor: not the complaint''s keys'
  for: [evidence-2]
- id: rev-secret
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '74119b1bdbdc8e881b9bdd081149dcc81cd958dc995d'
  says: 'the derived-key revert reads Floor: not E''s secret'
  for: [what]
- id: rev-curve
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '466c6f6f723a206e6f742061206b6579206f6e20746865206375727665'
  says: the key entry rejects keys not on the curve
  for: [what]
- id: deal-slot
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '5f527f5dec2e20ce11e73e535344984a21015e55f79a32ffe53966bc728fe6739401b160205260405f20'
  says: keyed storage at base slot 0x5dec2e20 (keccak256(abi.encode(key, base))), the deal state the answers read
  for: [notes]
- id: floor
  call: '0xb8361b6a007ce0ad31a8dbd70cc81037dd10419b'
  fn: floor()(address)
  is: '0xac027c90c045d5b1d918b7ae99cd25bd2d5e9edd'
  says: the dispute contract serves the order book 0xac027c90
  for: [what]
- id: orders
  call: '0xac027c90c045d5b1d918b7ae99cd25bd2d5e9edd'
  fn: orderCount()(uint256)
  is: 0
  says: that book holds no order, so nothing can be disputed yet
  for: [notes]
- id: book-impl
  storage: '0xac027c90c045d5b1d918b7ae99cd25bd2d5e9edd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000006ab0e5c05144e0695204891bbffdf87bebaf4da'
  says: the book is a proxy whose implementation is 0x06ab0e5c
  for: [what]
- id: book-sel
  bytecode: '0x06ab0e5c05144e0695204891bbffdf87bebaf4da'
  has: '63035cbc79'
  says: the book's implementation carries the 0x035cbc79 entry the answers call
  for: [what, evidence-3]
- id: book-domain
  bytecode: '0x06ab0e5c05144e0695204891bbffdf87bebaf4da'
  has: '44696e65466c6f6f72'
  says: the book's code carries the domain name DineFloor
  for: [notes]
- id: key
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: the admin contract's key is 0x594aa03b, an account that has sent no transaction
  for: [justification, action]
- id: key-eoa
  code: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: empty
  says: that key has no code
  for: [justification]
- id: announce-key
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b8361b6a007ce0ad31a8dbd70cc81037dd10419b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000df54e4797996a43fd0c4607633f501e29e5f4413000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: '0x4c002355d82d65083863f5f34573d92b233dd2de0496aa88c2977bf4653ffcf4'
  says: the key can announce an upgrade of this proxy (announce, 0xecec5a55)
  for: [justification, action]
- id: announce-other
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b8361b6a007ce0ad31a8dbd70cc81037dd10419b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000df54e4797996a43fd0c4607633f501e29e5f4413000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x1e629b72'
  says: any other caller is refused with NotKey()
  for: [justification]
- id: delay
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: DELAY()(uint256)
  is: 43200
  says: an announced upgrade waits 12 hours
  for: [notes]
- id: ended
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: ended()(bool)
  is: false
  says: the admin contract's upgrade right has not ended
  for: [justification]
sources:
- who: "skylenet:T-01a263c6-d841-7005-8713-79e3cdd9540a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: ["contract-b8361b6a-ecdsa-only-dispute-signature"]
---

## What happens

Floor's dispute answers must reveal the BN254 secret keys a complaint committed. The contract re-derives each public key with the ecMul precompile and compares it with the stored keys; a matching reveal writes the outcome and acts on the order book. A BN254 discrete log, about 100 bits, forges it.

## Evidence

- [The implementation](https://etherscan.io/address/0xdf54e4797996a43fd0c4607633f501e29e5f4413#code) derives public keys with the ecMul precompile (input 1, 2, a calldata scalar) and reverts "FloorKeys: ecMul failed" when the precompile fails.
- [The same code](https://etherscan.io/address/0xdf54e4797996a43fd0c4607633f501e29e5f4413#code) carries the answer entries 0x9a0ce382 and 0xafd86264, which check the complaint's keys and a revealed secret ("Floor: not the complaint's keys", "Floor: not E's secret").
- [The order book](https://etherscan.io/address/0xac027c90c045d5b1d918b7ae99cd25bd2d5e9edd#code) the answers call holds no order at the block, so the path is live in code and idle today.

## Reviewer notes

### Mechanism

The proxy 0xb8361b6a delegatecalls 0xdf54e479 (EIP-1967 slot). Three of the dispatcher's eleven entries run the BN254 path.

The key entry 0x65cb256c takes a complaint's keys, rejects keys "not a key on the curve", and bounds scalars by the alt_bn128 group order r (PUSH32 0x30644e72…d87cfd47 appears three times) with modular arithmetic over r (MULMOD, ADDMOD).

The answer entries 0x9a0ce382 and 0xafd86264 take an open complaint, hash the caller with other values and compare against storage (a party check), read two scalars from calldata (offsets 0x84 and 0xa4), and derive pk = sk·G1 with the 0x07 precompile: memory holds 1, 2, the scalar, and 0x60 bytes go to the precompile. The precompile's failure reverts "FloorKeys: ecMul failed"; a mismatch reverts "Floor: not the complaint's keys" or "Floor: not E's secret". A second ecMul on the same path multiplies a point by a scalar. Past the checks, the entry writes flags into the packed struct at keccak256(abi.encode(key, 0x5dec2e20…)) (bits 0x80 and 0x88 of two slots) and calls the book 0xac027c90 (floor()) with the entry 0x035cbc79, passing the caller as an argument; the book is a proxy over 0x06ab0e5c (DineFloor), whose code carries that entry beside reverts such as "Floor: that head answers it".

Dormant: the book's orderCount() is 0 at the block. No pairing call exists: enumerating every STATICCALL in the implementation shows the 0x01 recovery of the ECDSA complaint entries, the 0x04 identity precompile, and the two 0x07 ecMul calls, and nothing else. The upgrade path is the sibling card's (admin 0x4841eb2b, key 0x594aa03b, 12-hour delay, right not ended).

### Checks

- Disassembled the runtime code of 0xdf54e479 at block 26,590,000; enumerated every precompile STATICCALL and every PUSH32 constant; the two 0x07 call sites sit at pc 0x3b91 and 0x3c02, both preceded by the (1, 2, scalar) memory setup.
- Walked the call graph from each dispatcher arm (every jump direct except push-return epilogues): the two ecMul sites are reachable from 0x9a0ce382 and 0xafd86264, the r arithmetic from 0x65cb256c, and the 0x01 recovery only from the ECDSA entries 0x0d16f18d and 0x4ca3b384.
- State at the block: floor() is 0xac027c90; the book's implementation slot names 0x06ab0e5c, which carries 0x035cbc79; orderCount() is 0; the upgrade reads re-run the sibling card's.

### Questions

Which side of a dispute must reveal the secrets, and what the stored commitments the answer's hash chains must match cover: the comparison target of the first derived key and the exact operands of the second ecMul are not decoded from bytecode. If answering also requires a fresh signature from a party's ECDSA key, a classical discrete-log attacker needs that key too.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: judged from the runtime bytecode at block 26,590,000 (task #1743).
