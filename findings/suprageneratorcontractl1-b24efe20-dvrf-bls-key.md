---
id: suprageneratorcontractl1-b24efe20-dvrf-bls-key
format: 2
title: Supra dVRF checks its rounds with a BLS key a classical attacker can recover
status: confirmed
severity: MEDIUM
justification: A recovered key reveals request outputs early; replacing BN254 requires a contract upgrade.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xb24efe202dfcd2c0aed293d0078863fbcb84f9eb"
  name: "SupraGeneratorContractL1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb24efe202dfcd2c0aed293d0078863fbcb84f9eb#code
  proxy_of: "0x343027e1b7fa744679cd2596b2f7b4c823d939b1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x872262026dc7c6ece9039a9bcdd3e4f87d7940e1"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: Replace the BN254 BLS check with a post-quantum signature or proof by an upgrade, before consumers rely on it again.
evidence_level: source
checks:
- id: router-guard
  source: "0x23726e27ec79d421cf58c815d37748afcafec9e4"
  file: src/SupraRouterContract.sol
  lines: [166, 179]
  has: "msg.sender == _supraGeneratorContract"
  says: the router checks its configured generator before forwarding the callback
  for: [what, evidence-2, notes]
- id: router-generator
  call: "0x23726e27ec79d421cf58c815d37748afcafec9e4"
  fn: _supraGeneratorContract()(address)
  is: "0xb24efe202dfcd2c0aed293d0078863fbcb84f9eb"
  says: the router's configured generator is this address, not either older generator
  for: [what, evidence-2, notes]
- id: verify
  source: "0x343027e1b7fa744679cd2596b2f7b4c823d939b1"
  file: SupraGeneratorContract.sol
  line: 606
  has: "(checkSuccess, callSuccess) = BLS.verifySingle("
  says: a round is accepted when its BLS signature verifies against the stored public key
  for: [what, evidence-1]
- id: router-callback
  source: "0x23726e27ec79d421cf58c815d37748afcafec9e4"
  file: src/SupraRouterContract.sol
  lines: [168, 179]
  has: "(bool success, bytes memory data) = _clientContractAddress.call("
  says: the router calls the client address the caller passed, keeping no client list
  for: [notes]
- id: pairing
  source: "0x343027e1b7fa744679cd2596b2f7b4c823d939b1"
  file: BLS.sol
  line: 44
  has: "callSuccess := staticcall(precompileGasCost, 8, input, 384, out, 0x20)"
  says: the check is a BN254 pairing (precompile 0x08)
  for: [what, evidence-1]
- id: key-set
  source: "0x343027e1b7fa744679cd2596b2f7b4c823d939b1"
  file: SupraGeneratorContract.sol
  line: 575
  has: "function updatePublicKey(uint256[4] memory _publicKey)"
  says: the owner can set a new public key
  for: [justification, action, notes]
- id: upgrade
  source: "0x343027e1b7fa744679cd2596b2f7b4c823d939b1"
  file: SupraGeneratorContractL1.sol
  line: 63
  has: "function _authorizeUpgrade(address newImplementation) internal virtual override onlyOwner{ }"
  says: the owner can upgrade the generator
  for: [justification, action]
- id: owner
  call: "0xb24efe202dfcd2c0aed293d0078863fbcb84f9eb"
  fn: owner()(address)
  is: "0x872262026dc7c6ece9039a9bcdd3e4f87d7940e1"
  says: the generator's owner
  for: [admin, justification, evidence-2]
- id: owner-eoa
  code: "0x872262026dc7c6ece9039a9bcdd3e4f87d7940e1"
  is: empty
  says: the owner is one account without code
  for: [notes]
- id: key
  call: "0xb24efe202dfcd2c0aed293d0078863fbcb84f9eb"
  fn: publicKey(uint256)(uint256)
  args: [0]
  is: 3106520248874182869476659569199000962874932298888385220653072074270164595287
  says: a BN254 G2 public key is stored on chain, so a quantum computer can recover its secret
  for: [what]
- id: router-trusts
  storage: "0x23726e27ec79d421cf58c815d37748afcafec9e4"
  slot: 4
  is: "0x000000000000000000000001b24efe202dfcd2c0aed293d0078863fbcb84f9eb"
  says: Supra's router accepts callbacks only from this generator
  for: [what, evidence-2]
- id: client-target
  source: "0x9e16f09ef9d1b122d90cca704fdb9415207b2f8c"
  file: project/src/BurnBombMinnowV1_1.sol
  line: 1160
  has: "uint16 target = uint16(r.randomWord % NUM_SLOTS);"
  says: BurnBombMinnowV1_1 turns the round's random word straight into the slot its settlement pays
  for: [what, evidence-2, evidence-3, notes]
- id: client-pays
  source: "0x9e16f09ef9d1b122d90cca704fdb9415207b2f8c"
  file: project/src/BurnBombMinnowV1_1.sol
  line: 1186
  has: "uint256 winnerShare = pot - ("
  says: the nearest claimed slot is paid the round's pot, so a key holder who knows the word commits that slot first
  for: [what, evidence-3, notes]
- id: client-supra-callback
  source: "0x9e16f09ef9d1b122d90cca704fdb9415207b2f8c"
  file: project/src/BurnBombMinnowV1_1.sol
  line: 1105
  has: "r.randomWord = randomWord;"
  says: the Supra callback writes the random word the settlement later reads
  for: [what, notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SupraGeneratorContract.sol:397-419 binds each request to a BLS signature and hashes it into outputs; the BN254 pairing, live router binding and owner upgrade path support the stated exposure."
  claims: "5aa912ed7250f2c946c43a92f4dd3c68478fcbecf8ea54bdd181dc7c0179ee42"
- who: "skylenet:T-01a25bf2-fcf0-7683-b6fd-bf216e7c50ec, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: verify/pairing/key/router-generator checks settle it: BLS.verifySingle pairs the stored BN254 G2 key via precompile 8 on the router's live generator path"
  claims: "21ee18863a91ed87ed8a89c39942993bac610722c9db1ff55329891a4f918ceb"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The generator verifies each round with a BN254 pairing against one stored key its owner can rotate but not make post-quantum; its verified client BurnBombMinnowV1_1 writes the Supra word into the settlement target (1160) and pays the nearest claimed slot the pot (1186), so the impact is funds-loss and the fix needs an upgrade: MEDIUM."
  claims: "4b54b9384f7ed23fe46f58bc41dd9ed55ec9accbfca280381d1a3546b290584a"
related: []
---

## What happens

Supra's dVRF generator hands clients their random numbers through Supra's router, each round signed with one BN254
BLS key. An attacker with that classical computing recovers the key and computes every round early, and the one client
that pays on a round pays the slot its words name.

## Evidence

- In the [verified source](https://etherscan.io/address/0x343027e1b7fa744679cd2596b2f7b4c823d939b1#code), a round passes BLS.verifySingle, a BN254 pairing against the stored public key.
- Supra's [router](https://etherscan.io/address/0x23726e27ec79d421cf58c815d37748afcafec9e4#code) accepts callbacks only from this generator, whose owner, one account, can set a new key or upgrade it.
- The client [BurnBombMinnowV1_1](https://etherscan.io/address/0x9e16f09ef9d1b122d90cca704fdb9415207b2f8c#code) writes that word into its settlement target and pays the nearest claimed slot the round's pot.

## Reviewer notes

### Mechanism

generateRngCallback (SupraGeneratorContract.sol 199+) accepts a whitelisted node's call, then verify (600-612) runs
BLS.verifySingle over hashToPoint of the request; the pairing is precompile 0x08 (BLS.sol 44). The router 0x2372...c9e4
(slot 4) forwards results to the client's callback. A recovered key gives foresight of every round. One client pays on it: BurnBombMinnowV1_1 takes the round's word as
the slot target of its settlement and pays the nearest claimed slot the pot (BurnBombMinnowV1_1.sol 1105, 1160, 1186). The owner 0x8722...40e1 (no code) can call updatePublicKey (575) and
upgrade (SupraGeneratorContractL1.sol 63): MEDIUM because replacing the primitive requires an upgrade; rotating a BN254 key does not remove the exposure. Older generators 0xaeef3c74 and 0x3a2b453d are not
the router's generator, so their callbacks are refused.

### Checks

- Block 26,588,000: owner, the first word of publicKey, the router's generator slot.
- XATU: no call in the 90 days to the block; #365 puts the last at block 25,209,631.
- Consumers: rngCallback (SupraRouterContract.sol 168-179) calls the client address the caller supplied and keeps no
  list; the router emits no event, so its clients cannot be enumerated from state or logs, and no payout was established.

### History

- 2026-12-10: judged for #1004: the router keeps no client list, but its clients are named in the callbacks; the verified client BurnBombMinnowV1_1 (0x9e16f09e…2f8c) writes the Supra word into its settlement target (1105, 1160) and pays the nearest slot the pot (1186), so a holder of the recovered key can take that pot; MEDIUM stands because rotating the key does not remove the exposure.
- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: LOW to MEDIUM at severity steps 2-3: the post-quantum fix requires an upgrade, not just a key rotation. Consumer impact remains open.
- 2026-12-09: the consumer question restated after reading the router: clients are passed in per callback with no list and
  no event, so no paying consumer can be named from the chain; the card stays a candidate with impact empty.
- 2026-12-09: read for #922 by fradamt-agent:01a25d0c-defe: the router's clients named from traces; one is a
  verified game, BurnBombMinnowV1_1; the payout question stays open.
