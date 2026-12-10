---
id: contract-94185d6b-frost-group-key
format: 2
title: A quantum computer could recover the custody group key this contract publishes
status: confirmed
severity: MEDIUM
justification: The group key it publishes is what custody approvals check, and its secret follows from the key.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x94185d6b576b40d1ed3b3de87ead5001cfea7272"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x94185d6b576b40d1ed3b3de87ead5001cfea7272#code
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
action: Move these approvals to a post-quantum scheme in a new deployment before it holds value, and point the custody DAOs at it.
evidence_level: bytecode
checks:
- id: group-key
  call: "0x94185d6b576b40d1ed3b3de87ead5001cfea7272"
  data: "0x7c6259c6c8424c141182cf8cb754bdc0d60af6926e20f2a10fea26d5da9fe0f020f7444a"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020800270603fa9be655e04bf0352959867939ab839864a298697caae759f1f777f"
  says: its key-generation session publishes a 32-byte x-only group key
  for: [what, evidence-1]
- id: real-session
  tx: "0x92ddcb4023247843e573314a2673f5dbd7b14238c7cebf657ddfae59ab70db59"
  to: "0x94185d6b576b40d1ed3b3de87ead5001cfea7272"
  ok: true
  says: the deployer opened that session
  for: [evidence-1]
- id: real-share
  tx: "0x0134027d7b72e7e67401f567fee344422046877eb831edb82240f4b2f7540163"
  to: "0x94185d6b576b40d1ed3b3de87ead5001cfea7272"
  ok: true
  says: a participant step of that session
  for: [evidence-1]
- id: coordinator-reads
  tx: "0xd429f8f488b1b4d70404d5a5496fe3be5d0b90379d81ab4981d974ff42ee86c3"
  to: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
  ok: true
  says: a signing coordinator step whose trace reads this contract's key shares
  for: [what, evidence-2]
- id: no-proxy
  storage: "0x94185d6b576b40d1ed3b3de87ead5001cfea7272"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable]
- id: no-upgrade
  selector: "0x94185d6b576b40d1ed3b3de87ead5001cfea7272"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: no-owner
  call: "0x94185d6b576b40d1ed3b3de87ead5001cfea7272"
  fn: "owner()(address)"
  reverts: true
  says: the contract answers no owner
  for: [notes]
- id: coordinator-link
  call: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
  data: "0x56114c63"
  is: "0x00000000000000000000000094185d6b576b40d1ed3b3de87ead5001cfea7272"
  says: the signing coordinator 0x1e7aaacb names this contract as its key-generation coordinator
  for: [what, evidence-2, notes, action]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getGroupPublicKey(c8424c14\u2026) returns x-only key 0x800270\u2026; coordinator 0x1e7aaacb names it, has getPublicKeySharePoint, and DAO 0x4e677e6d embeds 0x1e7aaacb"
  claims: "2bedea04ef63b7cfe4896fe8ad4c9d4f1b7be574097a566adfc9f4c453a30f34"
related: []
---

## What happens

This contract runs the distributed key generation of a custody group and publishes the group's secp256k1 public
key. Signing sessions and custody DAOs trust signatures under that key. A quantum computer could compute the
group's secret from it and sign any approval.

## Evidence

- [Its session](https://etherscan.io/address/0x94185d6b576b40d1ed3b3de87ead5001cfea7272#code) publishes the x-only
  group key `0x800270603f…` that the custody stack signs under.
- [A signing session step](https://etherscan.io/tx/0xd429f8f488b1b4d70404d5a5496fe3be5d0b90379d81ab4981d974ff42ee86c3)
  of the coordinator `0x1e7aaacb` reads this contract's key shares.

## Reviewer notes

### Mechanism

Participants submit verifiable secret-sharing commitments and public-key shares (points handled with `modexp`), approve
the group public key, and the coordinator publishes it (`getGroupPublicKey(bytes32 session)`); the signing
coordinator reads key shares from it (`getPublicKeySharePoint`). Part of a threshold-custody stack deployed twice by `0x46cbf096` after the study's block (68 contracts, all
unverified): a key-generation coordinator publishes the group's x-only secp256k1 key, a signing coordinator runs
FROST sessions, a BIP340 verifier checks signatures, and three custody DAOs (`0x4e677e6d`, `0x2ec0a5a9`,
`0x9ad02a6b`) embed the second coordinator and verifier. A DAO's `0x370a2ab5`, open to anyone, records
`approvedOperations(opHash)` when a session's group signature over it verifies; the vault `0xad083319` embeds the
DAO `0x4e677e6d`. A quantum computer recovers the group secret from the published key and signs any operation.

### Checks

- Block 26,588,000: unverified, not a proxy, no owner. Holds nothing, as does every contract of the stack.
- Found with the post-snapshot sweep of task #465 (named by the curves session as part of the same stack).
- The signing coordinator `0x1e7aaacb` returns this address from its getter `0x56114c63`.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #465, filed on the owner's request with the post-snapshot sweep).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the team question dropped (`project` stays
  empty, lead on #209); the signing coordinator's link to this contract checked; rating unchanged.
