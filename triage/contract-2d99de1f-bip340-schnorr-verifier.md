---
id: contract-2d99de1f-bip340-schnorr-verifier
format: 2
title: A quantum computer could forge the Schnorr signatures this verifier accepts
status: candidate
severity: MEDIUM
justification: Forged group signatures pass here; only the first, unfinished deployment of the stack calls it.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b#code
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
impact: 
action: Move these approvals to a post-quantum scheme in a new deployment before it holds value, and point the custody DAOs at it.
evidence_level: bytecode
checks:
- id: gx
  bytecode: "0x2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  has: "7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798"
  says: the code pushes secp256k1's generator x
  for: [what, evidence-1]
- id: gy
  bytecode: "0x2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  has: "7f483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8"
  says: and its generator y, so it does point arithmetic in plain code
  for: [what, evidence-1]
- id: bip340-tag
  bytecode: "0x2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  has: "424950303334302f6368616c6c656e6765"
  says: the code holds the BIP0340/challenge tag of BIP340 Schnorr signatures
  for: [what, evidence-1]
- id: verify-ok
  call: "0x2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  data: "0xea0d0df000000000000000000000000000000000000000000000000000000000000000809c09ff1172d4038c73983346749be33c0dc81b7d1eacf0b9b40affba1be946bd00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000020554e6746a413c22a31ee4e9e0da5a9d3b42a38f2cdb3fc29d186d30c9320491f000000000000000000000000000000000000000000000000000000000000004005e32c1b7a26cac212445b38214a02bb528839d3e4a89e338bd103b89dd3da1003c76a69c53d0894b164f002d521945bd6cc331b8bca326020afe1fda57e25a400000000000000000000000000000000000000000000000000000000000000075363686e6f727200000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a real approval's message, x-only group key and signature verify
  for: [what, evidence-1]
- id: verify-bad
  call: "0x2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  data: "0xea0d0df000000000000000000000000000000000000000000000000000000000000000809c09ff1172d4038c73983346749be33c0dc81b7d1eacf0b9b40affba1be946bc00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000020554e6746a413c22a31ee4e9e0da5a9d3b42a38f2cdb3fc29d186d30c9320491f000000000000000000000000000000000000000000000000000000000000004005e32c1b7a26cac212445b38214a02bb528839d3e4a89e338bd103b89dd3da1003c76a69c53d0894b164f002d521945bd6cc331b8bca326020afe1fda57e25a400000000000000000000000000000000000000000000000000000000000000075363686e6f727200000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the same with one bit of the message changed does not
  for: [what, evidence-1]
- id: coordinator-embeds
  bytecode: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  has: "2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  says: the first signing coordinator 0xb02ac96e holds this verifier's address in its code
  for: [what, evidence-2]
- id: dao-not
  bytecode: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  has: "2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  absent: true
  says: the custody DAO 0x4e677e6d does not use this copy
  for: [notes]
- id: dao2-not
  bytecode: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  has: "2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  absent: true
  says: nor does the custody DAO 0x2ec0a5a9
  for: [evidence-2, notes]
- id: dao3-not
  bytecode: "0x9ad02a6bf4c092f78f5875c94ec7555e8a0bb25b"
  has: "2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  absent: true
  says: nor the custody DAO 0x9ad02a6b
  for: [evidence-2, notes]
- id: dao-coordinator-not
  bytecode: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  has: "b02ac96e55deb71ae94776d31e162a81f49115e6"
  absent: true
  says: and the custody DAO 0x4e677e6d does not name the first signing coordinator either
  for: [notes]
- id: dao2-coordinator-not
  bytecode: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  has: "b02ac96e55deb71ae94776d31e162a81f49115e6"
  absent: true
  says: nor does 0x2ec0a5a9
  for: [notes]
- id: dao3-coordinator-not
  bytecode: "0x9ad02a6bf4c092f78f5875c94ec7555e8a0bb25b"
  has: "b02ac96e55deb71ae94776d31e162a81f49115e6"
  absent: true
  says: nor 0x9ad02a6b
  for: [notes]
- id: vault-not
  bytecode: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  has: "2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  absent: true
  says: the vault 0xad083319 does not name this verifier
  for: [notes]
- id: vault-coordinator-not
  bytecode: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  has: "b02ac96e55deb71ae94776d31e162a81f49115e6"
  absent: true
  says: nor the first signing coordinator
  for: [notes]
- id: ecrecover-call
  bytecode: "0x2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  has: "60015afa"
  says: the code also holds a call to the ecrecover precompile (address 1)
  for: [notes]
- id: no-proxy
  storage: "0x2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable]
- id: no-upgrade
  selector: "0x2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification]
- id: no-owner
  call: "0x2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  fn: "owner()(address)"
  reverts: true
  says: the contract answers no owner
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This contract checks BIP340 Schnorr signatures on secp256k1 for a threshold-custody system, in its first
deployment. A quantum computer could recover a group key from its public key and make any signature pass.

## Evidence

- [The code](https://etherscan.io/address/0x2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b#code) holds secp256k1's
  generator and the BIP340 tag, and accepts a real approval's signature but not one with its message changed.
- [The first signing coordinator](https://etherscan.io/address/0xb02ac96e55deb71ae94776d31e162a81f49115e6#code) calls this copy;
  no custody DAO does.

## Reviewer notes

### Mechanism

`0xea0d0df0(bytes32 message, bytes key, bytes signature, string scheme)` (layout read from real calls) computes the
BIP340 challenge with SHA-256 and checks the signature with point arithmetic in plain code and `modexp` for
square roots and an inverse (traced with a real approval's input), and returns true or false. Its code also calls `ecrecover` on
a path that approval does not take (the `scheme` argument may select it; not read). Part of a threshold-custody stack deployed twice by `0x46cbf096` after the study's block (68 contracts, all
unverified): a key-generation coordinator publishes the group's x-only secp256k1 key, a signing coordinator runs
FROST sessions, this BIP340 verifier checks signatures, and three custody DAOs (`0x4e677e6d`, `0x2ec0a5a9`,
`0x9ad02a6b`) embed the second coordinator and verifier. A DAO's `0x370a2ab5`, open to anyone, records
`approvedOperations(opHash)` when a session's group signature over it verifies; the vault `0xad083319` embeds the
DAO `0x4e677e6d`. A quantum computer recovers the group secret from the published key and signs any operation.

### Checks

- Block 26,588,000: unverified, not a proxy, no owner, no upgrade function; holds nothing, as does every contract of
  the stack at block 26,590,000.
- Same code as the second deployment's verifier `0xf06b5cd2` (its own entry), which the custody DAOs use.
- Found by the post-snapshot sweep of task #465 (creations holding the generator's x).
- The verifier reads no storage (no `SLOAD`): the caller passes the key. At the block none of the three custody DAOs,
  nor the vault, names this copy or the first signing coordinator that names it. Who runs the system is not established; it rates nothing.

### Questions

- Whether any contract will come to rely on this first deployment is not established; the chain shows only that none
  does at the block. Until it is, `impact` stays empty and the rating (MEDIUM, as filed) is not settled.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #465, filed on the owner's request with the post-snapshot sweep).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): no DAO or vault names this copy or its coordinator; who runs it dropped; the vault question moved to the second copy's card; future reliance stays open.
