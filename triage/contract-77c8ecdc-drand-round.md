---
id: contract-77c8ecdc-drand-round
format: 2
title: Unverified draw contract picks winners from rounds a quantum computer foresees
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xa5a327221d70daf6b00ccc94c09d0c359da11e5a08e75995a1b1552aeade4636.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x111b15200390ab8744bf7d398e0689bcff9b2b9f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: m-600f6001
  bytecode: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  has: 600f6001600160a01b
  says: the code calls the BLS12-381 pairing precompile 0x0f
  for: [what, evidence-1]
- id: m-60106001
  bytecode: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  has: 60106001600160a01b
  says: and the map-to-G1 precompile 0x10
  for: [what, evidence-1]
- id: m-424c535f
  bytecode: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  has: 424c535f534947
  says: the code carries the BLS signature domain tag ("BLS_SIG")
  for: [what, evidence-1]
- id: m-5f584d44
  bytecode: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  has: 5f584d443a534841
  says: and its hash-to-curve suite ("_XMD:SHA")
  for: [what, evidence-1]
- id: owner
  call: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  fn: owner()(address)
  is: "0x111b15200390ab8744bf7d398e0689bcff9b2b9f"
  says: the contract's owner
  for: [notes]
- id: no-proxy
  storage: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified contract holds a prize pool and draws winners among registered slots from drand rounds it checks with
a BLS12-381 pairing. A quantum computer that recovers drand's key knows each round in advance; whether that lets it
win draws is not established.

## Evidence

- Its [bytecode](https://etherscan.io/address/0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4#code) calls the BLS12-381 pairing and map-to-G1 precompiles and carries the BLS signature domain tag; the decompile shows fundPool, openDraw, register and ticketsOf.

## Reviewer notes

### Mechanism

Read from the decompile: register and registerSelf add slots weighted by tickets, fundPool adds to the pool, openDraw
fixes a future round and a later call settles it after checking the round's signature (0x10, 0x0f). The owner
0x111b...2b9f can withdrawUnallocated and cancelStuckDraw. No call in the 90 days to the block; no ETH held.

### Checks

- Block 26,588,000: the bytecode markers and calls above; the heimdall 0.9.2 decompile under code/.
- Activity from XATU traces of the 90 days to the block.

### Questions

- Does the settled round's value choose the winning slots (the code behind the settle call 0xd65de322)? Registration
  reverts once openDraw sets drawReady, the settlement needs only a valid quicknet signature, and no setter changes the
  round, so the rating and impact turn on whether that value selects winners or only seeds the record.

### History

- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: re-read at block 26,588,000: register and sync revert once drawReady is set, openDraw is permissionless and fixes a future quicknet round from the code's genesis and 3-second period, and the settle call needs only a valid round signature; the owner can withdraw unallocated funds, cancel a stuck draw and transfer ownership, not change the round. Rating still depends on the selection code, so it stays a candidate.
