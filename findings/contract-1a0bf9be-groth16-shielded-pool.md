---
id: contract-1a0bf9be-groth16-shielded-pool
format: 2
title: Transfer-fee gate trusts Groth16 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: A forged proof only skips the transfer fee; the fee governor can swap the proof router with one setting.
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
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Build a post-quantum fee circuit and verifier, then set it with the fee governor's router setter.
evidence_level: bytecode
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
  note: "tools/verify_card.py, another model, from --prepare: fee-tag, forward, pool-verifier and the governor checks settle it: the gate's Groth16 proof is a fee proof the governor can swap; the pool checks its own proof"
  claims: "902b7bb55ce200dd858744b935670dae09d059bcf37b9f60d5588e36956307c6"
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
  - notes
- id: admin-eoa
  code: "0xe9800c616e813a259710d383464e06a608d28be7"
  is: empty
  says: the admin is a key, not a contract
  for:
  - notes
- id: admin-nonce
  nonce: "0xe9800c616e813a259710d383464e06a608d28be7"
  min: 1
  says: the admin key has sent transactions, so it is live
  for:
  - notes
- id: no-value
  code: "0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c"
  is: contract
  bytes: 295
  says: the proxy holds code; it holds no ETH and no priced token balance at the block
  for:
  - evidence-3
- id: fee-tag
  bytecode: "0x379220dcbb0de90cdae54f641d96858fd9a901c1"
  has: 505354435f584645525f4645455f5631
  says: the router's proof carries the domain tag PSTC_XFER_FEE_V1, a transfer-fee proof
  for:
  - what
  - evidence-1
  - justification
- id: forward
  bytecode: "0x12d3b677860e5f0bf593c4c96cb602d8c16ad765"
  has: 635e09e2b1
  says: after the proof, the gate forwards the bundle to the pool (selector 0x5e09e2b1), which runs its own check
  for:
  - what
  - notes
- id: governor
  call: "0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c"
  fn: feeGovernor()(address)
  is: "0x29fbce4354972f2341e1ac37f07f6f78d927b5a0"
  says: the fee governor is 0x29fbce43
  for:
  - evidence-2
  - justification
  - action
- id: governor-eoa
  code: "0x29fbce4354972f2341e1ac37f07f6f78d927b5a0"
  is: empty
  says: the fee governor is a key, one known operator
  for:
  - justification
- id: router-set-governor
  call: "0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c"
  data: "0xd44ed5740000000000000000000000000000000000000000000000000000000000000001"
  from: "0x29fbce4354972f2341e1ac37f07f6f78d927b5a0"
  is: ""
  says: the fee governor can set a new proof router
  for:
  - evidence-2
  - action
  - justification
- id: router-set-stranger
  call: "0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c"
  data: "0xd44ed5740000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc99e5f23"
  says: anyone else is refused
  for:
  - evidence-2
- id: fee-bps
  call: "0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c"
  fn: transferFeeBps(address)(uint16)
  args:
  - "0x955209afd7bf1ba895907f53efc0d7c05643eb6a"
  is: 50
  says: transfers into the pool 0x955209af carry a 0.5% fee
  for:
  - what
  - notes
- id: pool-verifier
  call: "0x955209afd7bf1ba895907f53efc0d7c05643eb6a"
  data: "0x19c813be"
  is: "0x000000000000000000000000a4db4893b4659a33eec494c9b65aa66f77207741"
  says: the pool 0x955209af names its own proof verifier, 0xa4db4893
  for:
  - what
  - notes
- id: pool-verifier-bn254
  bytecode: "0xa4db4893b4659a33eec494c9b65aa66f77207741"
  has: 30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001
  says: that verifier works over BN254
  for:
  - notes
- id: allowed-executor
  call: "0xfdb8f83b3b2e23f05b0e0666857d17c83fb90ef8"
  data: "0x8ec41cf10000000000000000000000001a0bf9beff0ddf40b86f29f3154aa2b385e9434c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the pools' registry lists this gate as an allowed executor
  for:
  - notes
- id: fee-tx
  tx: "0x90c2ab712527b7fb98beea20610060277e10e7e225ead0f6f827e6facd200df7"
  to: "0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c"
  ok: true
  says: a fee-gated transfer succeeded
  for:
  - evidence-3
- id: fee-runs
  logs: "0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c"
  topic: "0x8d54edeb3c746900a45a2bce2e16d6d5839cf63485f3b2e71f23493a41078a76"
  from: 26445842
  count: 43
  says: 43 fee-gated transfers ran from its upgrade to the block
  for:
  - evidence-3
  - notes
---

## What happens

This proxy gates transfers into a shielded pool. It checks a Groth16 proof over BN254 that a transfer pays its fee, then hands the bundle to the pool, which checks its own proof. With the trapdoor of the proof's setup, which a quantum computer could recover, a forged proof only skips the fee.

## Evidence

- [The gate](https://etherscan.io/address/0x1a0bf9beff0ddf40b86f29f3154aa2b385e9434c) holds a proof router whose proof is tagged as a transfer-fee proof and leads to a [checker](https://etherscan.io/address/0xb03cce41f74eb4aa88d6efb687d014dbde4bf658#code) calling the BN254 pairing precompile.
- Only its [fee governor](https://etherscan.io/address/0x29fbce4354972f2341e1ac37f07f6f78d927b5a0), a single key, can set a new router; anyone else is refused.
- [A fee-gated transfer](https://etherscan.io/tx/0x90c2ab712527b7fb98beea20610060277e10e7e225ead0f6f827e6facd200df7) succeeded; 43 ran before the block, and the gate holds no funds.

## Reviewer notes

### Mechanism

Beacon proxy (beacon 0xc7cab88f, owner 0xe9800c61, which can upgrade it) running implementation 0x12d3b677 (unverified; read from heimdall 0.9.2 output and disassembly). Its public function 0x4fb645b4 (token, bundle, ...) has no caller check. It requires the gate initialised and not re-entered, the token listed in the registry 0xfdb8f83b, and a fee rate, the router (slot 9) and a fee key set. It then staticcalls the router 0x379220dc (selector 0xa02ed323) with the proof, chain id, token, fee rate and fee key; the router hashes them into one public signal tagged PSTC_XFER_FEE_V1 and calls the snarkjs-style checker 0xb03cce41 (ecPairing). On success it calls token.0x5e09e2b1(bundle): the pool, here 0x955209af, accepts the gate as an allowed executor and verifies its own proof before moving notes. A forged fee proof therefore only skips the 50 bps fee the operator collects. The fee governor 0x29fbce43 alone sets the router (0xd44ed574), the fee key and the rates.

### Checks

- Header facts at block 26,590,000.
- Ruled out: pooled funds through this check: the pool checks its own proof; the gate never held ETH or tokens (Blockscout coin and token history empty).
- Who runs it: not established; the code names no team.
- Not established: whether a sender can avoid the gate through another allowed executor of the registry.

### History

- 2026-12-10: checked by casparschwa (#1048): the proof-gated call is a transfer-fee check, not a pool's withdrawal. Re-rated MEDIUM to LOW (step 1: nothing pooled can be taken; step 3: one known operator changes a setting). The admin key 0xe9800c61 does not admin the db5bc04a and fe63de39 pools (their admin is 0x47f1f859); it owns this gate's beacon. Confirmed.
- 2026-12-09: reported by CPerezz:01a257fe. Its implementation was created at block 26,445,795, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
