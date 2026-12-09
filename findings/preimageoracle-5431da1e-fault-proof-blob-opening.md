---
id: preimageoracle-5431da1e-fault-proof-blob-opening
format: 2
title: OpenLedger's fault proofs accept blob values on a KZG opening if blobs are used
status: confirmed
severity: LOW
justification: Its batcher posts calldata, so no blob is read today; a batcher setting keeps it so, with no contract change.
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d"
  name: "PreimageOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: Keep the batcher posting calldata, not type-3 blob transactions, while the KZG setup is pre-quantum.
evidence_level: source
checks:
- id: loader
  selector: "0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d"
  fn: loadBlobPreimagePart(uint256,uint256,bytes,bytes,uint256)
  says: "the contract has the function that loads one value of a blob"
  for: [what, evidence-1]
- id: kzg-call
  source: "0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d"
  file: src/cannon/PreimageOracle.sol
  lines: [291, 307]
  has: "0x0A, // point evaluation precompile address"
  says: "the value is accepted when the point-evaluation precompile accepts its KZG opening, and refused otherwise"
  for: [what, evidence-1]
- id: stores-y
  source: "0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d"
  file: src/cannon/PreimageOracle.sol
  lines: [319, 338]
  has: "mstore(add(ptr, 0x08), _y)"
  says: "the claimed value y is what gets stored as the preimage"
  for: [what, evidence-1]
- id: read
  source: "0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d"
  file: src/cannon/PreimageOracle.sol
  lines: [111, 124]
  has: "dat_ = preimageParts[_key][_offset];"
  says: "readPreimage returns the stored value"
  for: [what]
- id: vm-reads
  source: "0xcd732fc73cd9e35bd7d568dfffc51d2296fadf23"
  file: src/cannon/libraries/MIPSSyscalls.sol
  line: 227
  has: "_args.oracle.readPreimage(_args.preimageKey, _args.preimageOffset)"
  says: "the VM's on-chain step takes the preimage from its oracle"
  for: [what, notes]
- id: game-vm-ol
  call: "0xa3367661e838fcb730c010b943aac509482eec80"
  fn: vm()(address)
  is: "0xcd732fc73cd9e35bd7d568dfffc51d2296fadf23"
  says: "OpenLedger's permissioned game type runs this VM"
  for: [what, evidence-2]
- id: vm-oracle-ol
  call: "0xcd732fc73cd9e35bd7d568dfffc51d2296fadf23"
  fn: oracle()(address)
  is: "0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d"
  says: "that VM's oracle is this contract"
  for: [what, evidence-2]
- id: permissioned-ol
  call: "0xa3367661e838fcb730c010b943aac509482eec80"
  fn: proposer()(address)
  is: "0x1eead7493a8ac83db677d13c9c94718851801f89"
  says: "OpenLedger's game names a proposer: only permissioned actors play it"
  for: [justification, evidence-2]
- id: respected-ol
  call: "0xb8e235fcd9b75ac42ad794b790e0f247d06f9746"
  fn: respectedGameType()(uint32)
  is: 1
  says: "OpenLedger's portal trusts game type 1, the permissioned game that uses this oracle"
  for: [justification, notes]
- id: in-use-ol
  logs: "0xb5ec2bdaa984bc96c98d1a2c6fef476231cc799c"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26586001
  to: 26588000
  min: 1
  says: "OpenLedger's factory created dispute games in the day before the block"
  for: [justification, notes]
- id: batcher-ol
  call: "0x953a64f22d42009288ede75f774ee638abefaaf9"
  fn: batcherHash()(bytes32)
  is: "0x000000000000000000000000be5beb749e7fd2be8792140ae0ed1bb623fca63f"
  says: "OpenLedger's SystemConfig names its batcher"
  for: [notes, evidence-3]
- id: batch-ol
  tx: "0x3a61e60905b23e43e10238128040918afd631ccb9b608c08f0de1572bb393e56"
  to: "0x009e55879a79a5e2afa7bc2afe923d8e5e43fe3e"
  ok: true
  says: "a batch to OpenLedger's inbox shortly before the block, sent by that batcher as a type-2 transaction (linked page)"
  for: [evidence-3, notes, action]
- id: no-blob-recent
  call: "0x953a64f22d42009288ede75f774ee638abefaaf9"
  fn: batcherHash()(bytes32)
  is: "0x000000000000000000000000be5beb749e7fd2be8792140ae0ed1bb623fca63f"
  says: "the same batcher is still named at the block"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: KZG-gated y storage (lines 291-338) read by the VM of OpenLedger's respected game type 1; games created the day before; batcher posts calldata (type-2 batch 26,587,794)"
  claims: "8d7d959414cc3701822c0d51281134c96a01a4578e71b4c71edbce9cb13227ec"
related: [preimageoracle-5431da1e-fault-proof-precompile]
---

## What happens

OpenLedger's fault proofs would read L1 blob data from this contract, which stores a value once the KZG
point-evaluation check accepts it. Its batcher posts calldata, so no blob is read today; if it switched to blobs, a
holder of the setup's secret could store a false value.

## Evidence

- Lines 251-339 of the [verified source](https://eth.blockscout.com/address/0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d?tab=contract) store the claimed value once precompile 0x0a accepts its KZG opening.
- OpenLedger's permissioned game runs a VM that reads this contract ([game](https://etherscan.io/address/0xa3367661e838fcb730c010b943aac509482eec80#readContract)).
- OpenLedger's batcher posts its batches as calldata ([a batch before the block](https://etherscan.io/tx/0x3a61e60905b23e43e10238128040918afd631ccb9b608c08f0de1572bb393e56)).

## Reviewer notes

### Mechanism

The fault-proof program rebuilds each blob of a batcher transaction from 4,096 field elements, each asked by a type-5
key (commitment and evaluation point). `loadBlobPreimagePart` stores y for that key once precompile 0x0a accepts the
opening (commitment, z, y, proof); nothing else checks y. The VM's step reads the stored value through `readPreimage`,
and the game's last step settles on it. With the ceremony's secret an opening for any y verifies. Batches sent as
calldata are read by keccak preimages instead, so this path matters only while a chain's batcher posts blobs.

OpenLedger (chain 1612): factory 0xb5ec...799c, permissioned game type 1 (also a type 0 implementation on the same VM),
portal 0xb8e2...9746, SystemConfig 0x953a...aaf9, batcher 0xbe5b...a63f to inbox 0x009e...fe3e: 2,300 batches in the 90
days to the block, all type 2 (XATU).

### Checks

- Block 26,588,000: each of the 56 DisputeGameFactories that created games in the 90 days to block 26,438,999 (the
study's consumers list), each `gameImpls(t)`, its `vm()` and the VM's `oracle()`. This oracle serves OpenLedger only.
- Batch transaction types from XATU's transaction table; the linked batch is one of them.
- Every block of the 2,000 blocks to the block that has a transaction from this batcher is type 2 (calldata); none is
type 3.
- Rating: no blob is read today and one known operator's setting keeps it so. LOW.

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f, a root issue separate from the PQ-22 card on this contract (lead from #417).
