---
id: world-c2feacac-drand-round
format: 2
title: 'CWC-1 draws its daily prize cells from a drand round a key holder knows early'
status: candidate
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
- id: pairing
  source: '0x99b960148ee6df965af85f40124f05cdc4a9b5a4'
  file: isobar/Beacon.sol
  line: 203
  has: 'called := staticcall(PAIRING_GAS, PAIRING, pin, 0x300, scratch, 0x20)'
  says: the Beacon checks the signature with a BLS12-381 pairing call against its fixed key
  for:
  - what
  - evidence-2
- id: no-epoch
  call: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: frontier()(uint256)
  is: 0
  says: no epoch has been claimed yet
  for:
  - notes
- id: empty-pot
  call: '0xc2feacac4a72a37f83c6164d33e32c2267e62e29'
  fn: pot()(uint256)
  is: 0
  says: the pot is empty at the block
  for:
  - notes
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
related: []
---

## What happens

CWC-1 orders writes to a cellular world and pays 16 prizes an epoch to the owners of live cells drawn with a drand quicknet round one minute after cutoff. A quantum attacker who recovers drand's key knows that round before cutoff and can write so that the drawn cells are its own.

## Evidence

- [seed and collect](https://etherscan.io/address/0xc2feacac4a72a37f83c6164d33e32c2267e62e29#code) take an epoch's seed from the caller's drand signature and credit each prize to the owner of the cell it picks.
- The seed is checked by the [Beacon](https://etherscan.io/address/0x99b960148ee6df965af85f40124f05cdc4a9b5a4#code) that also settles the filed Forecast, with a BLS12-381 pairing against a fixed key.

## Reviewer notes

### Mechanism

_seed (World.sol 382-391) reads IBeacon(BEACON).randomness for the quicknet round one minute after the epoch's cutoff (387) and stores keccak256(r, e). sampleIndex (441-445) turns the seed into the index of a live cell for each prize (444), and collect (449-466) credits the prize to that cell's owner (464). The design's defence is that nobody knows the round before cutoff (61). A holder of drand's group key computes the round's signature early (BLS signatures are unique: it learns the draw rather than choosing it), simulates the epoch off chain as every node does, and writes before cutoff so that the drawn cells are its own. BEACON is immutable (123); the Beacon's key is fixed in its constructor. CRITICAL, as for the Forecast that reads the same Beacon.

### Checks

- eth_getCode at block 26,588,000: 11,019 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xc2feacac4a72a37f83c6164d33e32c2267e62e29: verified, name World
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- BEACON() is 0x99b96014, the Beacon the filed Forecast reads; frontier() 0 and pot() 0 at block 26,588,000: no epoch has been claimed and the pot is empty.
- Found from the contracts whose code embeds the Beacon's address (XATU canonical_execution_contracts).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #365; proposed CRITICAL.

### Questions

- No epoch has been claimed and the pot is empty: is the Sequencer that funds it live?
