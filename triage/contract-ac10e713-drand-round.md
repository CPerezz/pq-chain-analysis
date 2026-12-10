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
- id: hook-read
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
- id: seed-window
  bytecode: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  has: 6364ef5ba7018091116102ae57421015610bef57
  says: the seed setter requires timestamp < 1692803367 + 604800 + 3*(round-1) (and >= the round's time just above)
  for: [what, evidence-1]
- id: genesis-const
  bytecode: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  has: 6364e62127
  says: the round time is computed from drand quicknet's genesis 1692803367 with a 3-second step
  for: [what, evidence-1]
- id: hook-pot
  call: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  fn: HOOK()(address)
  is: "0xd010deed88bb9d2717e26ff1e979d3ccc4d0a0cc"
  says: the pot the game pays from is the hook's potCum
  for: [what]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"]
  is: 0
  says: the contract holds no ETH at the block
  for: [notes]
- id: impl-slot
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [notes]
- id: admin-slot
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [notes]
- id: beacon-slot
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: eip1822-slot
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes]
- id: zos-impl
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: zos-admin
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes]
- id: no-upgrade
  selector: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for: [notes]
- id: no-upgrade-call
  selector: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: there is no upgrading proxy entry point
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

The seed setter 0xb0fb5363 accepts a round only while 1692803367 + 3*(round-1) <= block.timestamp < that
+ 604800 (bytes at 0x0a48-0x0a75; the earlier reading that it refuses a passed period is wrong), so the round it takes
has already been published at most a week earlier. Whether the epoch pins one round (then the seed is public when set)
and whether the commits close before that round is published are still open; the disassembly, not the decompile, is
the evidence.

### History

- 2026-12-10: re-read at block 26,588,000: the seed setter's window is [genesis + 3*(round-1), +604800) by the
  disassembly at 0x0a48-0x0a75, so it takes a published round of the last week, not a future one (the 2026-12-09 line
  above misreads it). Six proxy slots and the upgrade selectors are empty/absent. Commits versus that round stay open.
- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: re-read at block 26,588,000: roundNow() returns quicknet round 34,653,363 (genesis 1,692,803,367, 3-second period), the seed setter 0xb0fb5363 takes a round and its signature, and commits are recorded before the seed; the ordering of the commit cutoff against the seed's round is still unestablished, so it stays a candidate.
