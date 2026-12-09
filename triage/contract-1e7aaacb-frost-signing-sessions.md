---
id: contract-1e7aaacb-frost-signing-sessions
format: 2
title: A quantum computer could sign as this custody group's threshold key
status: candidate
severity: MEDIUM
justification: Custody DAOs approve operations on its sessions' group signatures, which a quantum computer could forge.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1e7aaacbda6af49398198e74ad255fea8e159fbd#code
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
impact: funds-loss
action: Move these approvals to a post-quantum scheme in a new deployment before it holds value, and point the custody DAOs at it.
evidence_level: bytecode
checks:
- id: gx
  bytecode: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
  has: "7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798"
  says: the code pushes secp256k1's generator x
  for: [what, evidence-1]
- id: gy
  bytecode: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
  has: "7f483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8"
  says: and its generator y, so it does curve arithmetic in plain code
  for: [what, evidence-1]
- id: bip340-tag
  bytecode: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
  has: "424950303334302f6368616c6c656e6765"
  says: the code holds the BIP0340/challenge tag of BIP340 Schnorr signatures
  for: [what]
- id: embeds-verifier
  bytecode: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
  has: "f06b5cd242098956e3fc28e7a2fc361c44a052bf"
  says: the code holds the BIP340 verifier 0xf06b5cd2's address
  for: [what, evidence-1]
- id: real-session
  tx: "0x0ec0780dd4687cb23d599f830609094753ff6762e8396776d5cf68b69606d822"
  to: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
  ok: true
  says: a real signing session step of 2026-12-06 whose trace checks the signature with that verifier
  for: [evidence-1]
- id: dao-embeds
  bytecode: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  has: "1e7aaacbda6af49398198e74ad255fea8e159fbd"
  says: the custody DAO 0x4e677e6d holds this coordinator's address in its code
  for: [what, evidence-2, justification]
- id: real-approval
  tx: "0x052d9dcf9f6c01a6bc9f536271818bf6b790ddb2c4035b9ce50651e5c168b25f"
  to: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  ok: true
  says: a real approval of 2026-12-07 by that DAO, whose trace reads this coordinator's session
  for: [evidence-2]
- id: group-key
  call: "0x94185d6b576b40d1ed3b3de87ead5001cfea7272"
  data: "0x7c6259c6c8424c141182cf8cb754bdc0d60af6926e20f2a10fea26d5da9fe0f020f7444a"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020800270603fa9be655e04bf0352959867939ab839864a298697caae759f1f777f"
  says: the key-generation coordinator 0x94185d6b publishes that session's x-only group key
  for: [what, justification]
- id: no-proxy
  storage: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable]
- id: no-upgrade
  selector: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification]
- id: no-owner
  call: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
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
a BIP340 signature. Custody DAOs approve operations from its sessions. A quantum computer could recover the
group key from its public key and produce any approval.

## Evidence

- [The code](https://etherscan.io/address/0x1e7aaacbda6af49398198e74ad255fea8e159fbd#code) does secp256k1
  arithmetic and calls the BIP340 verifier `0xf06b5cd2` on each session's result.
- [A real approval](https://etherscan.io/tx/0x052d9dcf9f6c01a6bc9f536271818bf6b790ddb2c4035b9ce50651e5c168b25f) by the
  custody DAO `0x4e677e6d` reads this coordinator's session before it records the operation.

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
- 73 transactions by block 26,591,968 (node logs), from the deployer and two participants (`0x200e2e1c`, `0xba3d6088`).
- Found by the post-snapshot sweep of task #465 (creations holding the generator's x).

### Questions

- Who runs the system is not established; the code is unverified.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #465, filed on the owner's request with the post-snapshot sweep).
