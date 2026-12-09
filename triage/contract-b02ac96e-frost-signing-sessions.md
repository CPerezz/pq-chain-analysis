---
id: contract-b02ac96e-frost-signing-sessions
format: 2
title: A quantum computer could sign as this custody group's threshold key
status: candidate
severity: MEDIUM
justification: Its sessions' group signatures could be forged; only the stack's unfinished first deployment uses it.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb02ac96e55deb71ae94776d31e162a81f49115e6#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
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
  bytecode: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  has: "7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798"
  says: the code pushes secp256k1's generator x
  for: [what, evidence-1]
- id: gy
  bytecode: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  has: "7f483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8"
  says: and its generator y, so it does curve arithmetic in plain code
  for: [what, evidence-1]
- id: bip340-tag
  bytecode: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  has: "424950303334302f6368616c6c656e6765"
  says: the code holds the BIP0340/challenge tag of BIP340 Schnorr signatures
  for: [what]
- id: embeds-verifier
  bytecode: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  has: "2d99de1ff1381e1f5ec0dae10a6d20bd3a87857b"
  says: the code holds the BIP340 verifier 0x2d99de1f's address
  for: [what, evidence-1]
- id: real-tx
  tx: "0x28f619c5de5af2e65399bff1c92d112aa42c1c7564270f04a04e3fe936e6e5fe"
  to: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  ok: true
  says: its deployer called it on 2026-12-02
  for: [notes]
- id: dao-not
  bytecode: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  has: "b02ac96e55deb71ae94776d31e162a81f49115e6"
  absent: true
  says: the custody DAO 0x4e677e6d does not use this copy
  for: [notes]
- id: no-proxy
  storage: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable]
- id: no-upgrade
  selector: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification]
- id: no-owner
  call: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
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

This contract runs threshold (FROST) signing sessions for a custody group's secp256k1 key and checks the result as
a BIP340 signature, in the stack's first deployment. A quantum computer could recover a group key from its public key
and sign as the group.

## Evidence

- [The code](https://etherscan.io/address/0xb02ac96e55deb71ae94776d31e162a81f49115e6#code) does secp256k1
  arithmetic and calls the BIP340 verifier `0x2d99de1f` on each session's result.
- No custody DAO holds [this copy's](https://etherscan.io/address/0xb02ac96e55deb71ae94776d31e162a81f49115e6#code) address;
  its key-generation session never produced a group key.

## Reviewer notes

### Mechanism

Participants register public-key shares, commit nonces and submit signature shares (`0x93999aa6` checks each share with
curve arithmetic); `0xe0ca204c` checks the aggregate as a BIP340 signature with the verifier; the session's result is
read by the DAOs (`getAuthorizationResult`, `getSessionParticipants`). Part of a threshold-custody stack deployed twice by `0x46cbf096` after the study's block (68 contracts, all
unverified): a key-generation coordinator publishes the group's x-only secp256k1 key, a signing coordinator runs
FROST sessions, a BIP340 verifier checks signatures, and three custody DAOs (`0x4e677e6d`, `0x2ec0a5a9`,
`0x9ad02a6b`) embed the second coordinator and verifier. A DAO's `0x370a2ab5`, open to anyone, records
`approvedOperations(opHash)` when a session's group signature over it verifies; the vault `0xad083319` embeds the
DAO `0x4e677e6d`. A quantum computer recovers the group secret from the published key and signs any operation.

### Checks

- Block 26,588,000: unverified, not a proxy, no owner; custodians and thresholds are set by its deployer. Holds
  nothing, as does every contract of the stack at block 26,590,000.
- Same code as the second coordinator `0x1e7aaacb` (its own entry) but for the verifier address.
- Found by the post-snapshot sweep of task #465 (creations holding the generator's x).

### Questions

- Who runs the system is not established; the code is unverified.
- Whether the first deployment will be used again is not established.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #465, filed on the owner's request with the post-snapshot sweep).
