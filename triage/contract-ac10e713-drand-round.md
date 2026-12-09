---
id: contract-ac10e713-drand-round
format: 2
title: Unverified pot game seeds draws with drand rounds a quantum computer foresees
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xa62560375532562d2e16da0cefb87af54da926b8a1daa239fa6c8ac002442519.sol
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
  txs_90d: 8
  last: 2026-11-01
impact:
action:
evidence_level: bytecode
checks:
- id: m-693cdb92
  bytecode: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  has: 693cdb922c25202a6e0c5e80c98ce7b0f40671bd
  says: the code calls the unverified drand checker 0x693c...71bd
  for: [what, evidence-1]
- id: m-600f5afa
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 600f5afa
  says: that checker calls the BLS12-381 pairing precompile
  for: [what, evidence-1]
- id: hook
  call: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  fn: HOOK()(address)
  is: "0xd010deed88bb9d2717e26ff1e979d3ccc4d0a0cc"
  says: the pot's hook, whose potCum the game reads
  for: [notes, evidence-2]
- id: no-proxy
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
- id: round-now
  call: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  fn: "roundNow()(uint256)"
  is: 34653363
  says: "the round it reads is quicknet's (genesis 1,692,803,367, period 3s): the view returns that round at the block"
  for: [what]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified game reads a drand round through an on-chain BLS check and uses it as the seed for its pot's draws,
then lets players claim. A quantum computer that recovers drand's key knows each round in advance; whether that lets
it take the pot is not established.

## Evidence

- Its [bytecode](https://etherscan.io/address/0xac10e7132e2fb3e72751873d760f3bed4ddc56b3#code) calls the drand checker 0x693c...71bd, whose code runs the BLS12-381 pairing.
- The game reads its pot from a [hook](https://etherscan.io/address/0xd010deed88bb9d2717e26ff1e979d3ccc4d0a0cc) and pays claims (Claimed events in the decompile).

## Reviewer notes

### Mechanism

Read from the decompile: 0xb0fb5363 checks a quicknet round (genesis 1,692,803,367, period 3) through 0x693c...71bd and
stores its hash as a seed; finalize, claim and claimTo pay shares against HOOK.potCum. Commits (commits) are taken
before the seed. 8 transactions called it in the 90 days to the block, from the hook and one account.

### Checks

- Block 26,588,000: the bytecode markers and calls above; the heimdall 0.9.2 decompile under code/.
- Activity from XATU traces of the 90 days to the block.

### Questions

- Do commits close before the round the seed is taken from is fixed? The seed setter 0xb0fb5363 rejects a round whose
  period has already passed and commits are recorded before it, so the rating turns on whether a commit can still be
  added after that round is fixed.

### History

- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: re-read at block 26,588,000: roundNow() returns quicknet round 34,653,363 (genesis 1,692,803,367, 3-second period), the seed setter 0xb0fb5363 takes a round and its signature, and commits are recorded before the seed; the ordering of the commit cutoff against the seed's round is still unestablished, so it stays a candidate.
