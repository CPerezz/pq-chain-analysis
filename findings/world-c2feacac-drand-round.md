---
id: world-c2feacac-drand-round
format: 2
title: 'CWC-1 draws its daily prize cells from a drand round a key holder knows early'
status: confirmed
severity: CRITICAL
justification: 'Whoever recovers drand''s key knows each epoch''s draw before cutoff and can own the prize cells; nothing can change it.'
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xc2feacac4a72a37f83c6164d33e32c2267e62e29"
  name: "World"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc2feacac4a72a37f83c6164d33e32c2267e62e29#code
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
  txs_90d:
  last:
impact: funds-loss
action: 'No setter or upgrade exists for the beacon; a new World with a post-quantum beacon is the only fix.'
evidence_level: source
checks:
- id: seed
  source: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  file: cwc/remix/cwc/World.sol
  line: 387
  has: 'bytes32 r = IBeacon(BEACON).randomness(round, signature);'
  says: an epoch's seed comes from the drand signature the caller supplies
  for:
  - what
  - evidence-1
- id: draw
  source: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  file: cwc/remix/cwc/World.sol
  line: 444
  has: 'return uint256(keccak256(abi.encode(seeds[e], j))) % f.rootCount;'
  says: the seed picks the live cell each prize lands on
  for:
  - what
  - evidence-1
- id: prize
  source: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  file: cwc/remix/cwc/World.sol
  line: 464
  has: 'owed[to] += prize;'
  says: the prize is credited to that cell's owner
  for:
  - what
  - justification
- id: immutable-beacon
  source: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  file: cwc/remix/cwc/World.sol
  line: 123
  has: 'address public immutable BEACON;'
  says: the beacon's address is fixed at deployment
  for:
  - justification
  - action
- id: beacon
  call: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: BEACON()(address)
  is: '0x99b960148ee6df965af85f40124f05cdc4a9b5a4'
  says: World reads the same drand Beacon as the filed Forecast
  for:
  - evidence-2
  - notes
- id: no-epoch
  call: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: frontier()(uint256)
  is: 0
  says: no epoch has been finalized at the block
  for:
  - notes
- id: empty-pot
  call: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: pot()(uint256)
  is: 0
  says: the pot is empty at the block
  for:
  - notes
- id: pairing
  source: '0x99b960148ee6df965af85f40124f05cdc4a9b5a4'
  file: isobar/Beacon.sol
  line: 203
  has: 'called := staticcall(PAIRING_GAS, PAIRING, pin, 0x300, scratch, 0x20)'
  says: the Beacon checks the signature with a BLS12-381 pairing call against its fixed key
  for:
  - what
  - evidence-2
- id: beacon-key
  source: '0x99b960148ee6df965af85f40124f05cdc4a9b5a4'
  file: isobar/Beacon.sol
  line: 88
  has: 'uint256 public immutable PK_0;'
  says: the League's public key is eight immutable words, set once at construction
  for:
  - justification
  - action
- id: beacon-ctor
  source: '0x99b960148ee6df965af85f40124f05cdc4a9b5a4'
  file: isobar/Beacon.sol
  lines: [100, 103]
  has: 'constructor(uint256[8] memory pk)'
  says: the key comes only from the constructor; nothing can set it again
  for:
  - justification
  - action
- id: beacon-code
  code: '0x99b960148ee6df965af85f40124f05cdc4a9b5a4'
  is: contract
  bytes: 4340
  says: the Beacon is a 4,340-byte contract with no proxy in front of it
  for:
  - evidence-2
  - justification
- id: beacon-no-owner
  selector: '0x99b960148ee6df965af85f40124f05cdc4a9b5a4'
  fn: owner()
  absent: true
  says: the Beacon has no owner function
  for:
  - justification
  - action
- id: beacon-no-upgrade
  selector: '0x99b960148ee6df965af85f40124f05cdc4a9b5a4'
  fn: upgradeTo(address)
  absent: true
  says: the Beacon has no upgrade function
  for:
  - justification
  - action
- id: sequencer
  call: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: 'SEQUENCER()(address)'
  is: '0x5505ba5f69f0f04533a934a759a0837e47175044'
  says: the World deployed one Sequencer in its constructor and names it here
  for:
  - notes
- id: sequencer-code
  code: '0x5505ba5f69f0f04533a934a759a0837e47175044'
  is: contract
  bytes: 7204
  says: the Sequencer is a deployed 7,204-byte contract
  for:
  - notes
- id: sequencer-nonce
  nonce: '0x5505ba5f69f0f04533a934a759a0837e47175044'
  is: 1
  says: the Sequencer has never sent a transaction of its own
  for:
  - notes
- id: squeeze-open
  source: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  file: cwc/remix/cwc/Sequencer.sol
  line: 194
  has: 'Anyone may call.'
  says: the trade toll reaches the pot through a squeeze() that anyone may call
  for:
  - notes
- id: squeeze-funds
  source: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  file: cwc/remix/cwc/Sequencer.sol
  line: 204
  has: 'IWorldPort(WORLD).fund{value: e}();'
  says: squeeze() sends the absorbed trade ether to the World's pot
  for:
  - notes
- id: fund-open
  source: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  file: cwc/remix/cwc/World.sol
  line: 483
  has: 'function fund() external payable {'
  says: the pot can also be filled by anyone who calls fund()
  for:
  - notes
- id: genesis
  call: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: 'GENESIS()(uint256)'
  is: 1790553600
  says: the world's clock started on 2026-09-28
  for:
  - notes
- id: epoch
  call: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: 'currentEpoch()(uint256)'
  is: 71
  says: 71 daily epochs had passed at the block
  for:
  - notes
- id: owners
  call: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: 'owners()(uint256)'
  is: 2
  says: two addresses had registered as owners
  for:
  - notes
- id: no-proxy
  storage: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - evidence-2
- id: no-proxy-admin
  storage: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - justification
  - evidence-2
- id: no-beacon-slot
  storage: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon slot is empty (the BEACON immutable is not a proxy)
  for:
  - justification
  - evidence-2
- id: no-eip1822
  storage: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  slot: '0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7'
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for:
  - justification
  - evidence-2
- id: no-zos
  storage: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for:
  - justification
  - evidence-2
- id: no-zos-admin
  storage: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: 0
  says: the ZeppelinOS admin slot is empty
  for:
  - justification
  - evidence-2
- id: no-owner
  selector: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: owner()
  absent: true
  says: the World has no owner function
  for:
  - justification
  - action
- id: no-admin
  selector: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: admin()
  absent: true
  says: the World has no admin function
  for:
  - justification
  - action
- id: no-upgrade
  selector: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: upgradeTo(address)
  absent: true
  says: the World has no upgrade function
  for:
  - justification
  - action
- id: no-upgrade-call
  selector: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the World has no upgrading proxy entry point
  for:
  - justification
  - action
- id: no-transfer-owner
  selector: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: transferOwnership(address)
  absent: true
  says: the World has no ownership function to hand control to another party
  for:
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: World.sol 382-390, 441-465 and Beacon.sol 128-132, 177-203 establish a predictable BLS-backed seed, live-cell prize selection and owner payment with no beacon setter."
  claims: "19bf1d48140971f4ad4fe593d5b46c98d0d9b1cabcf23e2be8d604f8ce69b061"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: seed takes the caller's drand signature (:387), sampleIndex turns it into live cells (:444), collect credits their owner (:464); BEACON is immutable and neither contract has an owner or upgrade selector."
  claims: "9f64e907769bab33fe17b01e9b639d93bea12f2bb5b9ebea00ee62794962b5f9"
related: []
---

## What happens

CWC-1 orders writes to a cellular world and pays 16 prizes an epoch to the owners of live cells drawn with a drand quicknet round one minute after cutoff. An attacker with that classical computing who recovers drand's key knows that round early and writes so the drawn cells are its own.

## Evidence

- [seed and collect](https://etherscan.io/address/0xc2feacac4a72a37f83c6164d33e32c2267e62e29#code) take an epoch's seed from the caller's drand signature and credit each prize to the owner of the cell it picks.
- The seed is checked by the [Beacon](https://etherscan.io/address/0x99b960148ee6df965af85f40124f05cdc4a9b5a4#code) that also settles the filed Forecast, with a BLS12-381 pairing against a fixed key.

## Reviewer notes

### Mechanism

_seed (World.sol 382-391) reads IBeacon(BEACON).randomness for the quicknet round one minute after the epoch's cutoff (387) and stores keccak256(r, e). sampleIndex (441-445) turns the seed into the index of a live cell for each prize (444), and collect (449-466) credits the prize to that cell's owner (464). The design's defence is that nobody knows the round before cutoff (61), and E3 says the last writer before cutoff sees every earlier write, so a key holder knows the seed, simulates the epoch as every node does, and writes last so the drawn cells are its own. BLS signatures are unique, so the holder learns the draw rather than choosing it. BEACON is immutable (123) and the Beacon's eight PK words are immutables written only by its constructor (88-103); neither the World nor the Beacon has an owner, admin, proxy or upgrade function, so the verification cannot be changed. Rated CRITICAL: the pooled pot is releasable through the draw on the attacker's cells, and no fix exists inside either contract.

### Checks

- code at block 26,588,000: 11,019 bytes, verified on Sourcify and Blockscout (World.sol, solc 0.8.x), name World.
- the EIP-1967 implementation and admin slots, the beacon slot, the EIP-1822 slot and both ZeppelinOS slots are empty at the block; no DELEGATECALL opcode and no owner, admin, pause, upgradeTo, upgradeToAndCall, transferOwnership or setter appears in the runtime.
- the Beacon is a 4,340-byte contract behind no proxy, with no owner and no upgrade function; BEACON() is 0x99b96014 and the League's key is the PK_0..PK_7 immutables its constructor writes.
- the question below is answered at the block: SEQUENCER() is the 7,204-byte contract 0x5505ba5f with nonce 1 (it has never sent a transaction) and no balance; the trade toll reaches the pot through squeeze(), which anyone may call (Sequencer.sol 194, 204), and fund() is open to anyone (483), so the pot does not need the Sequencer to act.
- the chain shows the world deployed and dormant: GENESIS 2026-09-28, currentEpoch 71, owners() 2 registrations, frontier 0 (no epoch finalized) and pot 0, base still at its 1,000-ether start. What an address holds and whether anything calls it decide neither the finding nor its rating.
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0.
- Found from the contracts whose code embeds the Beacon's address (XATU canonical_execution_contracts).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #365; proposed CRITICAL.
- 2026-12-09: question answered at block 26,588,000: the pot is filled by a permissionless squeeze() on the Sequencer and by fund(), and the Sequencer is a deployed contract that has never sent a transaction; the world has 2 owners, 71 epochs, no finalized epoch and an empty pot. Wording moved to classical computing, proxy and selector checks added, confirmed CRITICAL.
