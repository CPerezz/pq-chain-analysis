---
id: contract-b02ac96e-frost-signing-sessions
format: 2
title: A quantum computer could sign as this custody group's threshold key
status: confirmed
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
impact: funds-loss
action: Move these approvals to a post-quantum scheme in a new deployment before anything relies on this copy.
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
  says: its deployer set its key-generation coordinator on 2026-12-02 (selector 0xfac20241)
  for: [notes]
- id: renounce
  tx: "0xc89d0821ee304f4ffab045c4bab4cca2f192e1ab24c57338b9e4745a9d95bfd5"
  to: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  ok: true
  says: then renounced its admin role
  for: [notes]
- id: no-admin-role
  call: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x46cbf0964bce33b818bc08e9224bec1e99e9496a"]
  is: false
  says: the deployer holds no admin role at the block
  for: [notes]
- id: dkg-link
  call: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  data: "0x56114c63"
  is: "0x00000000000000000000000051bd8753be21d7c8839095689a8576e9e9325410"
  says: its key-generation coordinator is 0x51bd8753
  for: [notes]
- id: no-sessions
  call: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  fn: "nextSessionId()(uint256)"
  is: 0
  says: it has run no signing session
  for: [evidence-2, notes]
- id: no-group-key
  call: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  data: "0xa527c4ec58cbfcc7e7ff1707b4b9e9393013a9e33fd04e423ee154bb94f491aeaee6e12e685d60f6543e1354dd8f2aa5619500f98bcd054a12de7dd09822b5cb20770bf500000000000000000000000016422b0b34e0d635115819404b43e60a78d20d45000000000000000000000000000000000000000000000000000000006b1f879f"
  reverts_with: "0x7aefad4b"
  says: opening a session on the key-generation session 0x58cbfcc7 reverts with DKGNotComplete
  for: [evidence-2, notes]
- id: factory-frost
  call: "0xa0a4e098efb93af4e4b8dfb12d49d18882e2d87c"
  fn: "frostCoordinator()(address)"
  is: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  says: a factory of the first deployment names this contract as its signing coordinator
  for: [evidence-2, notes]
- id: factory-empty
  call: "0xa0a4e098efb93af4e4b8dfb12d49d18882e2d87c"
  fn: "getFederationCount()(uint256)"
  is: 0
  says: and has built no group
  for: [evidence-2, notes]
- id: second-factory
  call: "0x0e8afec59f4d02afca1eba089004572ab1ca91ba"
  fn: "frostCoordinator()(address)"
  is: "0xb02ac96e55deb71ae94776d31e162a81f49115e6"
  says: a second factory of the first deployment names it too
  for: [notes]
- id: second-factory-empty
  call: "0x0e8afec59f4d02afca1eba089004572ab1ca91ba"
  fn: "getConfederationCount()(uint256)"
  is: 0
  says: and has built nothing either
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
  for: [upgradeable, justification, action]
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
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code holds secp256k1 G, the BIP0340/challenge tag and verifier 0x2d99de1f; dkg-link to 0x51bd8753, nextSessionId 0, admin role renounced (tx 0xc89d0821) settle it"
  claims: "3ef3d427b7d48fc446ce81f9acf9c720aed8185fb6f41bafc64add8b030716a6"
related: []
---

## What happens

This contract runs threshold (FROST) signing sessions for a custody group's secp256k1 key and checks the result as
a BIP340 signature, in the stack's first deployment. A quantum computer could recover a group key from its public key
and sign as the group.

## Evidence

- [The code](https://etherscan.io/address/0xb02ac96e55deb71ae94776d31e162a81f49115e6#code) does secp256k1
  arithmetic and calls the BIP340 verifier `0x2d99de1f` on each session's result.
- [A factory](https://etherscan.io/address/0xa0a4e098efb93af4e4b8dfb12d49d18882e2d87c#code) of the same deployment
  names it as its signing coordinator but has built no group; it has run no session, as no group key exists yet.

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

- Block 26,588,000: unverified, not a proxy, no owner. Its key-generation coordinator `0x51bd8753` was set by the
  deployer, which then renounced its admin role. Holds nothing, as does every contract of the stack at block
  26,590,000.
- Same code as the second coordinator `0x1e7aaacb` (its own entry) but for the verifier address.
- Found by the post-snapshot sweep of task #465 (creations holding the generator's x).
- In use, though idle: no session yet, since `0x51bd8753` has finished no key (DKGNotComplete), but its deployer can
  still open one there (that entry's checks). Two factories of the first deployment (`0xa0a4e098`, `0x0e8afec5`)
  name it and have built nothing; the custody DAO `0x4e677e6d` does not embed it. Whether it will be used again
  cannot be read from the chain; nothing that holds value relies on it at the block, so `impact` is what its sessions
  serve by design.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #465, filed on the owner's request with the post-snapshot sweep).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the team question dropped (`project` stays
  empty, lead on #209); the first deployment is live but idle, so its future use is a note, not an open question;
  the second Evidence bullet now cites the factory that names it; `impact` set to funds-loss; rating unchanged.
