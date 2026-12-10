---
id: beacon-7e780e16-drand-beacon
format: 2
title: masque's drand beacon checks rounds with a key a classical attacker can recover
status: confirmed
severity: LOW
justification: A recovered drand key foresees rounds, but its one consumer only reveals a stake reclaim; the beacon cannot change.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  name: "Beacon"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7e780e162ab9d682429eb3920c339491cfa8c0c5#code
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
  txs_90d: 0
  last:
impact: funds-loss
action: Consumers move to a post-quantum randomness source; this immutable beacon cannot change its key or check.
evidence_level: source
checks:
- id: key-0
  call: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  fn: PK_0()(uint256)
  is: 17445721109684502320065846767390772171
  says: first word of the deployed public key
  for: [what, notes]
- id: key-1
  call: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  fn: PK_1()(uint256)
  is: 42896196442861635697962956926031896994757161067719855730238181694569014158426
  says: second word of the deployed public key
  for: [what, notes]
- id: key-2
  call: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  fn: PK_2()(uint256)
  is: 5062796888975034184264672583523471650
  says: third word of the deployed public key
  for: [what, notes]
- id: key-3
  call: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  fn: PK_3()(uint256)
  is: 8488318935035409809530934293239718434998457869080554813469311486388564157521
  says: fourth word of the deployed public key
  for: [what, notes]
- id: key-4
  call: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  fn: PK_4()(uint256)
  is: 19095700296605303206866436586268690611
  says: fifth word of the deployed public key
  for: [what, notes]
- id: key-5
  call: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  fn: PK_5()(uint256)
  is: 48915071297241514017010692140885782243899408993703475484116716135224198648435
  says: sixth word of the deployed public key
  for: [what, notes]
- id: key-6
  call: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  fn: PK_6()(uint256)
  is: 2196766466137121751626464936541510569
  says: seventh word of the deployed public key
  for: [what, notes]
- id: key-7
  call: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  fn: PK_7()(uint256)
  is: 1274583027200902810224462053041187195126469201583131855685264506616760620683
  says: eighth word of the deployed public key
  for: [what, notes]
- id: consumer
  bytecode: "0x82339f7bcf6312407b33bcdb5989058447ac7b9a"
  has: 7e780e162ab9d682429eb3920c339491cfa8c0c5
  says: masque's game 0x82339f7b... calls this Beacon, so a consumer exists
  for: [notes, evidence-2]
- id: pairing
  source: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  file: Beacon.sol
  line: 201
  has: "called := staticcall(PAIRING_GAS, PAIRING, pin, 0x300, scratch, 0x20)"
  says: a round's signature is checked with the BLS12-381 pairing precompile
  for: [what, evidence-1]
- id: randomness
  source: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  file: Beacon.sol
  line: 126
  has: "function randomness(uint64 round, bytes calldata signature) external view returns (bytes32) {"
  says: randomness returns sha256 of a signature that passes, so the round's output is the signature's hash
  for: [what, evidence-1]
- id: immutable-key
  source: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  file: Beacon.sol
  line: 86
  has: "uint256 public immutable PK_0;"
  says: the drand public key is an immutable, set once
  for: [justification, action, evidence-2, upgradeable]
- id: no-proxy
  storage: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not a proxy
  for: [justification, action, upgradeable]
- id: period
  call: "0x7e780e162ab9d682429eb3920c339491cfa8c0c5"
  fn: DRAND_PERIOD()(uint256)
  is: 3
  says: rounds every 3 seconds, drand quicknet's period
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Beacon.sol fixes PK_0..PK_7 at construction, pairs the round hash against that key, and returns sha256(signature); the supplied pinned reads confirm the deployed key."
  claims: "3d813f2580fcff73e8db9f62bbbced5bd8721aec2887767897a59f45eb99b49d"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The beacon checks quicknet's key with one pairing, has no owner or storage, and its one consumer's own confirmed card rates the foresight as LOW: a key holder learns which records may reclaim their own stake and takes nothing else; LOW and funds-loss match that consumer."
  claims: "a38e26926ea4d7cdc5ac831dfc9d5f24f8741a6d14674d7db027ca8c23a60075"
related: []
---

## What happens

masque's Beacon checks drand quicknet rounds on chain with a BLS12-381 pairing against drand's public key, fixed in
code. An attacker with classical computing recovers drand's secret key and computes every round in advance.
BLS signatures are unique, so it learns rounds early but cannot choose them.

## Evidence

- In the [verified source](https://etherscan.io/address/0x7e780e162ab9d682429eb3920c339491cfa8c0c5#code), a round's signature passes a BLS12-381 pairing check and its sha256 becomes the randomness.
- The [Beacon](https://etherscan.io/address/0x7e780e162ab9d682429eb3920c339491cfa8c0c5#code) has no owner, setter or upgrade: the key is an immutable.

## Reviewer notes

### Mechanism

_check (Beacon.sol 132-210) decompresses the 48-byte G1 signature, hashes the round to G1 (map_fp_to_g1, 0x10) and
runs the pairing (0x0f, line 201) against the immutable key PK_0..PK_7 (86-93); randomness (126-130) returns
sha256(signature). Holding the trapdoor of drand's key gives foresight of every round to consumers that pay on one.
No proxy, owner or storage, so the beacon cannot change and consumers must move to another source. Its one consumer is masque's game 0x82339f7b, whose confirmed card rates that LOW: a recovered key reveals which records may reclaim their own stake, so nothing beyond that foresight is taken through the beacon.

### Checks

- Block 26,588,000: implementation slot empty, DRAND_PERIOD 3.
- PK_0 through PK_7 match the uncompressed quicknet G2 key from https://api.drand.sh/v2/beacons/quicknet/info (compressed key 83cf0f28…5ece45a). Decompressed with py_ecc.bls.point_compression.decompress_G2, each x/y coefficient split into high and low 256-bit words; all eight match.
- XATU: no call in the 90 days to the block. Value: holds nothing; what a known round moves sits with consumers.
- Consumer: masque's game 0x82339f7b... has the Beacon's address in its bytecode (check consumer). The game is
  unverified, so what a round decides and whether early knowledge takes its payouts could not be read.

### History

- 2026-12-10: judged for #1004: neither the beacon nor its one consumer has ever been called, and the consumer's own confirmed card (contract-82339f7b-drand-round) rates the foresight it grants LOW — a key holder learns which records may reclaim their own stake and takes nothing else; LOW here too.
- 2026-12-09: read for #922 by fradamt-agent:01a25d0c-defe: neither the Beacon nor its one consumer has ever been called.
- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: the consumer named: masque's unverified game 0x82339f7b... carries this Beacon's address in its bytecode,
but its payout rules are not readable, so impact remains empty and the question stands.

