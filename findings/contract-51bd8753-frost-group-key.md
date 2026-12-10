---
id: contract-51bd8753-frost-group-key
format: 2
title: A quantum computer could recover the custody group key this contract publishes
status: confirmed
severity: MEDIUM
justification: Any group key it publishes could be broken; none of its three sessions has one yet.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x51bd8753be21d7c8839095689a8576e9e9325410#code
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
action: Move these approvals to a post-quantum scheme in a new deployment before anything relies on this copy.
evidence_level: bytecode
checks:
- id: group-key
  call: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  data: "0x7c6259c658cbfcc7e7ff1707b4b9e9393013a9e33fd04e423ee154bb94f491aeaee6e12e"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: its first key-generation session 0x58cbfcc7 has no group key
  for: [what, evidence-1]
- id: group-key-2
  call: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  data: "0x7c6259c631089e2b78a61df3998991ee7adff79c1ff872d422f82990629d3fa1743a072f"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: its second session 0x31089e2b has no group key
  for: [what, evidence-1]
- id: group-key-3
  call: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  data: "0x7c6259c6dade28ef1edb1e6adc94d3584bca568ed07d8948e746dc495ffcd3b8371a7088"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: its third session 0xdade28ef has no group key
  for: [what, evidence-1]
- id: real-session
  tx: "0x5e567aaa5616bea1d7a000865039a21e8c181be97e6f706df1d6def06091df1a"
  to: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  ok: true
  says: the deployer opened session 0x58cbfcc7 (block 26,545,397)
  for: [evidence-1, evidence-2]
- id: real-session-2
  tx: "0xb1af445b69dda2f8236e5419c8b1aa4d16313cd5ae4c91c24dcee81066399ada"
  to: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  ok: true
  says: the deployer opened session 0x31089e2b (block 26,545,398)
  for: [evidence-1, evidence-2]
- id: real-session-3
  tx: "0x8fd737f9cbaadc4041c95142efc68be263f0fd08a2aa1607c8929942f7fafb05"
  to: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  ok: true
  says: the deployer opened session 0xdade28ef (block 26,545,398)
  for: [evidence-1, evidence-2]
- id: session-logs
  logs: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  topic: "0x9dc778181641dcdc2094dff67b80b76df569e93a52f6327f35fa46adfced1607"
  from: 26544819
  to: 26546818
  count: 3
  says: three session-opened events in the 2,000 blocks from its creation
  for: [evidence-1, notes]
- id: real-share
  tx: "0x972d64ae3e37c31e4fd091350d8d294b22d5f8f972fe2d8a966e8a12fbeccf34"
  to: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  ok: true
  says: a participant step of session 0x58cbfcc7
  for: [evidence-1]
- id: no-proxy
  storage: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable]
- id: no-upgrade
  selector: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgradeTo function, so a fix needs a new deployment
  for: [upgradeable, justification, action]
- id: no-owner
  call: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  fn: "owner()(address)"
  reverts: true
  says: the contract answers no owner
  for: [notes]
- id: no-key-yet
  call: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  data: "0x4c54880a58cbfcc7e7ff1707b4b9e9393013a9e33fd04e423ee154bb94f491aeaee6e12e"
  reverts_with: "0x7aefad4b"
  says: reading session 0x58cbfcc7's key reverts with DKGNotComplete
  for: [what, evidence-1, notes]
- id: no-key-yet-2
  call: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  data: "0x4c54880a31089e2b78a61df3998991ee7adff79c1ff872d422f82990629d3fa1743a072f"
  reverts_with: "0x7aefad4b"
  says: reading session 0x31089e2b's key reverts with DKGNotComplete
  for: [what, evidence-1, notes]
- id: no-key-yet-3
  call: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  data: "0x4c54880adade28ef1edb1e6adc94d3584bca568ed07d8948e746dc495ffcd3b8371a7088"
  reverts_with: "0x7aefad4b"
  says: reading session 0xdade28ef's key reverts with DKGNotComplete
  for: [what, evidence-1, notes]
- id: coordinator-link
  call: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  data: "0x56114c63"
  is: "0x00000000000000000000000051bd8753be21d7c8839095689a8576e9e9325410"
  says: the first signing coordinator 0xb02ac96e names this contract as its key-generation coordinator
  for: [what, notes]
- id: factory-link
  call: "0xa0a4e098efb93af4e4b8dfb12d49d18882e2d87c"
  fn: "dkgCoordinator()(address)"
  is: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  says: a factory of the same first deployment names this contract too
  for: [notes]
- id: factory-empty
  call: "0xa0a4e098efb93af4e4b8dfb12d49d18882e2d87c"
  fn: "getFederationCount()(uint256)"
  is: 0
  says: and has built no group yet
  for: [notes]
- id: new-session-deployer
  call: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  from: "0x46cbf0964bce33b818bc08e9224bec1e99e9496a"
  data: "0xf543f54c000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000016072152b4c19346c60fe7e3e2742764c268715c88b452e6c28c8969a99ceaece4498c2e550e6824cd19ac74ddc51d6560be6ca93feaf26adae49faa8f0214d7a000000000000000000000000000000000000000000000000000000000000000300000000000000000000000046cbf0964bce33b818bc08e9224bec1e99e9496a000000000000000000000000ba3d60883b35eb8836b38af0d4780833805bf5be000000000000000000000000200e2e1cefd40708a43fa4ec88d6c9c3fcbebc580000000000000000000000000000000000000000000000000000000000000003e706601ebbca38b73b0d5ae364119380d5ea0bed7005a8a05b099b9495bfd8301478387a5a91ed1587836916fb6d8da086d6e8ea4917b1cb5b4f04f8c1ede15a168a74ca1846ff9df2d777cf8f83c19b688dc04411e73139c1715f36a31f477b"
  is: "0x"
  says: the deployer can still open a new key-generation session (the first session's arguments, a new session id)
  for: [notes]
- id: new-session-others
  call: "0x51bd8753be21d7c8839095689a8576e9e9325410"
  from: "0x000000000000000000000000000000000000dead"
  data: "0xf543f54c000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000016072152b4c19346c60fe7e3e2742764c268715c88b452e6c28c8969a99ceaece4498c2e550e6824cd19ac74ddc51d6560be6ca93feaf26adae49faa8f0214d7a000000000000000000000000000000000000000000000000000000000000000300000000000000000000000046cbf0964bce33b818bc08e9224bec1e99e9496a000000000000000000000000ba3d60883b35eb8836b38af0d4780833805bf5be000000000000000000000000200e2e1cefd40708a43fa4ec88d6c9c3fcbebc580000000000000000000000000000000000000000000000000000000000000003e706601ebbca38b73b0d5ae364119380d5ea0bed7005a8a05b099b9495bfd8301478387a5a91ed1587836916fb6d8da086d6e8ea4917b1cb5b4f04f8c1ede15a168a74ca1846ff9df2d777cf8f83c19b688dc04411e73139c1715f36a31f477b"
  reverts_with: "0x2a09fdb7"
  says: while another address is refused
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Logs from creation to the block show exactly three deployer-opened sessions (58cbfcc7, 31089e2b, dade28ef), each reverting DKGNotComplete; links from 0xb02ac96e and factory 0xa0a4e098 hold"
  claims: "c5e4265a4f858d3bc5d3d716605e68edf812b71622a8abce631a0db74441ae2f"
related: []
---

## What happens

This contract runs the distributed key generation of a custody group and publishes the group's secp256k1 public
key (none of its three sessions has one yet). A quantum computer could compute the secret of any group key it
publishes.

## Evidence

- [Its three sessions](https://etherscan.io/address/0x51bd8753be21d7c8839095689a8576e9e9325410#code) have no
  group key at the block; the deployer and two participants ran steps of the first.
- [The deployer opened the first session](https://etherscan.io/tx/0x5e567aaa5616bea1d7a000865039a21e8c181be97e6f706df1d6def06091df1a)
  on 2026-12-02, and two more in the next block.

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
- Same code as the second coordinator `0x94185d6b` (its own entry).
- Found with the post-snapshot sweep of task #465 (named by the curves session as part of the same stack).
- Sessions: three opened by the deployer at blocks 26,545,397-398 (`0x58cbfcc7`, `0x31089e2b`, `0xdade28ef`);
  session-opened logs read in 2,000-block windows from creation to block 26,588,000 show no other.
- In use: none of the three has a key (DKGNotComplete), but the deployer can still open a new session (simulated
  at the block; another address is refused). The first signing coordinator `0xb02ac96e` and the factory
  `0xa0a4e098`, which has built no group, name it. Whether the deployer will use it again cannot be read from the
  chain; nothing that holds value relies on it at the block, so `impact` is what its keys serve by design.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #465, filed on the owner's request with the post-snapshot sweep).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the team question dropped (`project` stays
  empty, lead on #209); the first deployment is live (new sessions open to its deployer), so its future use is a
  note, not an open question; `impact` set to funds-loss; rating unchanged.
- 2026-12-09: corrected by fradamt-agent:01a25d0c-d6be after an independent check: the deployer opened three
  sessions, not one, all without a key; checks for each added; rating unchanged.
