---
id: contract-693cdb92-drand-beacon
format: 2
title: Unverified drand round checker uses a BLS key a quantum computer can recover
status: confirmed
severity: MEDIUM
justification: A recovered drand key gives foresight of rounds; the code has no owner or upgrade, so users must move.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xccc6a73694e0b5f01b789d702871a82b8a377ecd767bf8fd2082a504150e1847.sol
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
  txs_90d: 1
  last: 2026-11-01
impact: funds-loss
action: Contracts that read rounds from it move to a post-quantum randomness source; this code cannot change.
evidence_level: bytecode
checks:
- id: m-600f5afa
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 600f5afa
  says: the code calls the BLS12-381 pairing precompile 0x0f
  for: [what, evidence-1]
- id: m-60105afa
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 60105afa
  says: and the map-to-G1 precompile 0x10, hashing a round to the curve
  for: [what, evidence-1]
- id: m-424c535f
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 424c535f534947
  says: the code carries the BLS signature domain tag ("BLS_SIG")
  for: [what, evidence-1]
- id: m-5f584d44
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 5f584d443a534841
  says: and its hash-to-curve suite ("_XMD:SHA")
  for: [what, evidence-1]
- id: no-proxy
  storage: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [justification, action]
- id: user
  bytecode: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  has: 693cdb922c25202a6e0c5e80c98ce7b0f40671bd
  says: an unverified pot game holds this checker's address in its code
  for: [evidence-2, what]
- id: key-x1
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 03cf0f2896adee7eb8b5f01fcad39122
  says: the first word of the pinned G2 key is quicknet's x coordinate
  for: [notes]
- id: key-x2
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 12c437e0073e911fb90022d3e760183c
  says: and its second x word
  for: [notes]
- id: key-y1
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 0d1fec758c921cc22b0e17e63aaf4bcb
  says: the first y word of the same key
  for: [notes]
- id: key-y2
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a
  says: and its second y word
  for: [notes]
- id: quicknet-key
  source: "0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3"
  file: DrandQuicknet.sol
  lines: [48, 54]
  has: "quicknet group public key (G2)"
  says: the verified DrandQuicknet pins the same four words as drand quicknet's G2 key
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Its four G2 words are the quicknet key the verified DrandQuicknet pins (DrandQuicknet.sol 48-54), the pairing and map-to-G1 calls are in the code, and there is no proxy or owner: MEDIUM as an immutable public verifier."
  claims: "4de08b1b85fde7d6c064226a35ef1be9537853db8f49ee0c20480f08131a0a06"
related: []
---

## What happens

This unverified contract checks drand rounds on chain with a BLS12-381 pairing against drand's public key. A
quantum computer recovers drand's secret key and computes every round in advance; BLS signatures are unique, so it
learns rounds early but cannot choose them.

## Evidence

- Its [bytecode](https://etherscan.io/address/0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd#code) calls the BLS12-381 pairing and map-to-G1 precompiles and carries the BLS signature domain tag.
- An unverified [pot game](https://etherscan.io/address/0xac10e7132e2fb3e72751873d760f3bed4ddc56b3#code) holds its address and checks rounds through it.

## Reviewer notes

### Mechanism

Read from the decompile: roundAt and message build a round's message, and 0x85852ce4 and 0x5cd3f3a1 check a round's
signature (hash to G1 with 0x10, pairing with 0x0f, modexp 0x05 for square roots). No owner, no proxy slot, no
storage setter seen. Its one caller in the window is 0xac10...56b3, filed on its own. Rated MEDIUM as an immutable
verifier, like masque's Beacon.

### Checks

- Block 26,588,000: the bytecode markers and calls above; the heimdall 0.9.2 decompile under code/.
- Activity from XATU traces of the 90 days to the block.

### History

- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: question settled at block 26,588,000: the four G2 words in its code are exactly the quicknet key the verified DrandQuicknet (0x9ab9cbee) pins from drand's own chain info, so the rounds it checks are quicknet's.
- 2026-12-09: confirmed MEDIUM: a public, immutable round checker whose key cannot change.
