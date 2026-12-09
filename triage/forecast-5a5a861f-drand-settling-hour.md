---
id: forecast-5a5a861f-drand-settling-hour
format: 2
title: Forecast's settling hour rests on a BLS key a quantum attacker could recover
status: candidate
severity: CRITICAL
justification: A drand key holder learns each book's settling hour early and times a price push to it; nothing can change.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x5a5a861f258f51735291794894d60da6822031d4"
  name: "Forecast"
  project: isobar
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5a5a861f258f51735291794894d60da6822031d4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: There is no upgrade or admin path; staking is open with no warning that the settling hour can be known early.
evidence_level: source
checks:
- id: settle-call
  source: "0x5a5a861f258f51735291794894d60da6822031d4"
  file: Forecast.sol
  lines: [220, 223]
  has: "bytes32 seed = BEACON.randomness(roundFor(id), signature);"
  says: settle() derives the settlement cutoff from the signature of the round that decides the book
  for: [what, evidence-1, justification]
- id: design-unknown-round
  source: "0x5a5a861f258f51735291794894d60da6822031d4"
  file: Forecast.sol
  line: 46
  has: "Nobody can know the round while N is trading"
  says: the contract's defence rests on nobody knowing the round while the book trades
  for: [what, evidence-1, notes]
- id: design-fixed-cutoff
  source: "0x5a5a861f258f51735291794894d60da6822031d4"
  file: Forecast.sol
  line: 52
  has: "where a fixed cutoff would give 40%."
  says: the source's own estimate is that a price push lifts the expected settlement 40% when the cutoff is known, against 5.7% when it is not
  for: [justification, notes]
- id: beacon-key
  source: "0x99b960148ee6df965af85f40124f05cdc4a9b5a4"
  file: Beacon.sol
  lines: [99, 102]
  has: "constructor(uint256[8] memory pk) {"
  says: the Beacon's public key is fixed in its constructor, with no setter
  for: [evidence-2, justification]
- id: pairing-check
  source: "0x99b960148ee6df965af85f40124f05cdc4a9b5a4"
  file: Beacon.sol
  line: 203
  has: "called := staticcall(PAIRING_GAS, PAIRING, pin, 0x300, scratch, 0x20)"
  says: the Beacon verifies the signature with a BLS12-381 pairing check against its fixed key
  for: [what, evidence-2]
- id: owed
  source: "0x5a5a861f258f51735291794894d60da6822031d4"
  file: Forecast.sol
  lines: [279, 284]
  has: "uint256 stormPot = (uint256(b.pot) * b.stormShareX18) / 1e18;"
  says: owed() can pay one side the whole pot once a cutoff is settled against it
  for: [what, justification]
- id: no-admin
  selector: "0x5a5a861f258f51735291794894d60da6822031d4"
  fn: owner()
  absent: true
  says: Forecast has no owner function; its three addresses are immutable, set only in the constructor
  for: [evidence-3, justification, action]
- id: no-stakes
  logs: "0x5a5a861f258f51735291794894d60da6822031d4"
  topic: "0xa2bbda98fa3009930bd060140bbecb085839d1cd7f6a5afc2365a38b51e92211"
  from: 26042626
  to: 26588000
  count: 0
  says: nobody has staked in Forecast since it was deployed
  for: [notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Forecast settles each weather bet at one of seven hours, drawn from a drand round checked with a fixed BLS12-381 key. A
quantum attacker who recovers the drand group's secret key cannot change the round but computes it early: it knows
the hour while the book trades and can time a price push to it.

## Evidence

- [`settle()`](https://etherscan.io/address/0x5a5a861f258f51735291794894d60da6822031d4#code) takes the payout cutoff
  from the round's signature; the source's notes rest the design on nobody knowing that round while the book trades.
- The [Beacon](https://etherscan.io/address/0x99b960148ee6df965af85f40124f05cdc4a9b5a4#code)'s public key is fixed in
  its constructor and checked only with a BLS12-381 pairing.
- Neither [Forecast](https://etherscan.io/address/0x5a5a861f258f51735291794894d60da6822031d4#code) nor the Beacon has
  an owner, an admin or an upgrade function.

## Reviewer notes

### Mechanism

`stake()` takes ETH into a book's CALM or STORM side. `settle()` (lines 220-223) calls `BEACON.randomness(roundFor(id),
signature)`, which reverts unless the signature pairs against the Beacon's immutable key (Beacon.sol lines 139-203)
and returns `sha256(signature)`; `_settle` takes `seed % 7` as the cutoff, reads the realised rate up to it, and
`stormShareX18` turns that into each side's share; `owed()` and `claim()` pay it. A BLS signature has one valid value per round, so the key holder
cannot choose `cut`; what it gains is time. `roundFor(id)` is known from the epoch's end, so whoever holds the drand
group's secret key computes that round's signature, and the cutoff hour, as soon as a book opens, while everyone else
learns it only when the round airs. The design's own notes (lines 36-52) rely on that: a trader pumping the price to
move the realised rate buys "a one-in-seven ticket", and its estimate is that a push worth 40% of a day's variance
lifts the expected settlement 5.7% with the hour unknown and 40% with a fixed, known cutoff. With the hour known, the
key holder stakes one side and pushes the price only inside the counted window, taking the other side's stakes net of
the push's cost. A CRQC recovers the group's secret key from its public key, which is public (in the Beacon's
bytecode and on drand's own API).

### Checks

- Block 26,588,000: Forecast's code is 7,447 bytes, not a proxy; `BEACON()` reads 0x99b9…b5a4, `BAROGRAPH()`
  0xa005…8fc7; balance 0 ETH.
- `openEpoch()` returns 76 at block 26,588,000: the mechanism is live and open to new stakes, not dormant.
- The Beacon's eight `PK_*` words at block 26,588,000 match the constants documented in its own source comment as
  drand quicknet's group public key (its text explains a deploy-time script checks this off-chain; not re-verified
  here).
- Activity: a `Staked` log search over the whole deployed range (block 26,042,606 to 26,588,000) found none; no
  book has ever taken a stake.

### History

- 2026-12-09: filed CRITICAL (quantum-exposure rubric: pooled stakes can be taken by forging the drand group key,
  and neither Forecast nor the Beacon it reads has any owner, admin or upgrade path).
- 2026-12-09: reworded after a second reading (#365): BLS signatures are unique, so the key holder learns the hour
  early rather than choosing it; the stakes are taken through a price push timed to the known hour. Rating step
  unchanged (step 3: pooled stakes, no fix), with the question below.

### Questions

- Taking the stakes now needs a price push whose cost the attacker pays; whether that still meets CRITICAL's "can be
  taken" or reads as HIGH is for the confirming reader.

- The deploy-time check that the Beacon's key is really drand quicknet's (`check_isobar_deploy.js`, named in the
  source comment) was not re-run; the eight words were only compared by eye against the source's own documentation
  of them.
