---
id: contract-d3ff9f9b-fault-proof-blob-opening
format: 2
title: Chain 84084's fault proofs accept KZG-checked blob values if blobs are used
status: confirmed
severity: LOW
justification: Its configured batcher has never sent a transaction, so no blob is read; a batcher setting keeps it so.
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd3ff9f9b7952e8dff99f89b8a0e67e6f9277e5dc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd3ff9f9b7952e8dff99f89b8a0e67e6f9277e5dc#code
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
  txs_90d:
  last:
impact: funds-loss
action: Keep the batcher off type-3 blob transactions while the KZG setup is pre-quantum.
evidence_level: bytecode
primitive: kzg
checks:
- id: loader
  selector: "0xd3ff9f9b7952e8dff99f89b8a0e67e6f9277e5dc"
  fn: loadBlobPreimagePart(uint256,uint256,bytes,bytes,uint256)
  says: "the contract has the function that loads one value of a blob"
  for: [what, evidence-1]
- id: kzg-call
  bytecode: "0xd3ff9f9b7952e8dff99f89b8a0e67e6f9277e5dc"
  has: "600a5afa"
  says: "the code static-calls precompile 0x0a, the KZG point-evaluation precompile, with all remaining gas"
  for: [what, evidence-1]
- id: game-vm
  call: "0x4d8bf3d8ec6226dca62fc841ed4efe630426504d"
  fn: vm()(address)
  is: "0x99d1235481d9a6e370feed3ed3f56487ca72a447"
  says: "Chain 84084's permissioned game runs this VM"
  for: [what, evidence-2]
- id: vm-oracle
  call: "0x99d1235481d9a6e370feed3ed3f56487ca72a447"
  fn: oracle()(address)
  is: "0xd3ff9f9b7952e8dff99f89b8a0e67e6f9277e5dc"
  says: "that VM's oracle is this contract"
  for: [what, evidence-2]
- id: permissioned
  call: "0x4d8bf3d8ec6226dca62fc841ed4efe630426504d"
  fn: proposer()(address)
  is: "0x17c6d348d9af7a6216636768c1dbaa33dd36f1ed"
  says: "Chain 84084's game names a proposer: only permissioned actors play it"
  for: [justification, evidence-2]
- id: respected
  call: "0xe154a87fb030af033845ee0f58c88956b29c3358"
  fn: respectedGameType()(uint32)
  is: 1
  says: "Chain 84084's AnchorStateRegistry trusts game type 1, the permissioned game that uses this oracle"
  for: [justification, notes]
- id: in-use
  logs: "0xb1d45b0c0e890216528d6f11f9b34477c3359db3"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26586100
  to: 26588000
  min: 1
  says: "the factory created dispute games in the 1,900 blocks before the block"
  for: [justification, notes]
- id: batcher
  call: "0x9586befbee979a49daff35cca478765721e0f4ea"
  fn: batcherHash()(bytes32)
  is: "0x000000000000000000000000ec61f97a1ce7b31e75ed806fe5dda5f19107d042"
  says: "Chain 84084's SystemConfig names its batcher"
  for: [evidence-3, notes]
- id: batcher-silent
  nonce: "0xec61f97a1ce7b31e75ed806fe5dda5f19107d042"
  is: 0
  says: "that batcher has never sent a transaction"
  for: [evidence-3, justification, action]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: loadBlobPreimagePart and the static call to 0x0a are present, the respected permissioned game's VM uses this oracle, and the batcher's nonce is 0; the card says no blob is read today"
  claims: "38cca5e73f2731677a8ae4339c1ea9be27312b1090bad8e06d7521b4a39643bc"
related: [contract-d3ff9f9b-fault-proof-precompile]
---

## What happens

The fault proofs of OP Stack chain 84084 use this contract, whose code loads blob values after calling the KZG
point-evaluation precompile. The batcher its SystemConfig names has never sent a transaction, so no blob is read
today; with blobs, a holder of the setup's secret could store a false value.

## Evidence

- The [bytecode](https://etherscan.io/address/0xd3ff9f9b7952e8dff99f89b8a0e67e6f9277e5dc#code) has the blob loader `loadBlobPreimagePart` and a static call to precompile 0x0a.
- The chain's permissioned game implementation runs a VM that reads this contract ([game](https://etherscan.io/address/0x4d8bf3d8ec6226dca62fc841ed4efe630426504d#readContract)).
- The batcher its [SystemConfig](https://etherscan.io/address/0x9586befbee979a49daff35cca478765721e0f4ea#readProxyContract) names has never sent a transaction.

## Reviewer notes

### Mechanism

The fault-proof program rebuilds each blob of a batcher transaction from 4,096 field elements, each asked by a type-5
key (commitment and evaluation point). `loadBlobPreimagePart` stores y for that key once precompile 0x0a accepts the
opening (commitment, z, y, proof). The VM's step reads the stored value through `readPreimage`, and the game's last
step settles on it. With the ceremony's secret an opening for any y verifies. Batches sent as calldata are read by
keccak preimages instead, so this path matters only while a chain's batcher posts blobs.

The code is not verified; the function and the 0x0a call match the verified PreimageOracle of the same
family. Chain 84084: factory 0xb1d4...9db3, AnchorStateRegistry 0xe154...3358, portal 0x1094...e609, SystemConfig
0x9586...f4ea, batcher 0xec61...d042 (nonce 0); no transaction reached its inbox 0x0092...b567 in the 90 days to the
block (XATU), while the proposer created games.

### Checks

- Block 26,588,000: the factory's newest game (`gameAtIndex(gameCount()-1)`) and the type-1 implementation, its `vm()` and the VM's `oracle()`, as
in #417's walk; this oracle serves one chain. Re-read at this reading: `vm()`, `oracle()`, `proposer()` and
`respectedGameType()` each return exactly the card's claimed value; `batcherHash()` names the same batcher, whose
nonce is 0.
- Batch transactions from XATU's transaction table, 90 days to the block.
- The factory's game-creation logs, re-read in a single 1,900-block window ending at the block (the node bounds a
log read to 2,000 blocks): 3 games created, so the permissioned proposer is still active.
- Rating: no blob is read today, and the chain's single known batcher keeps it so by a setting. LOW, as on the other
blob-opening cards.

### History

- 2026-12-09: filed from issue #630 (PQ-8 on the live OP-stack PreimageOracles) by parithosh:01a257ba-645f, a root issue separate from the PQ-22 card on this contract.
- 2026-12-09: second reading: re-read vm(), oracle(), proposer(), respectedGameType(), batcherHash() and the
batcher's nonce at the block (all match); narrowed the in-use check to a single 1,900-block window (the node refuses
a wider one), 3 games created; rated LOW at the fix step (one known operator, the batcher, keeps the path unused by
a setting).
