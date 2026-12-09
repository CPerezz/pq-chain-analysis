---
id: forecast-5a5a861f-drand-settling-hour
format: 2
title: Forecast settles a weather bet on a BLS key a quantum attacker could forge
status: candidate
severity: CRITICAL
justification: Forging the drand group key lets anyone pick who wins the whole pot, and neither contract can be changed.
category: quantum-exposure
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
action: There is no upgrade or admin path; staking is open with no warning that the settling key is forgeable.
evidence_level: source
checks:
- id: settle-call
  source: "0x5a5a861f258f51735291794894d60da6822031d4"
  file: Forecast.sol
  lines: [220, 223]
  has: "bytes32 seed = BEACON.randomness(roundFor(id), signature);"
  says: settle() accepts any signature the caller supplies and derives the settlement cutoff from it
  for: [what, evidence-1, justification]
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

Forecast settles a weather bet by checking a drand BLS12-381 signature, then uses it to pick which of seven hours
decides the payout. A quantum attacker who recovers the League of Entropy secret key can forge it for any round,
picking the hour that pays the whole pot to one side.

## Evidence

- [`settle()`](https://etherscan.io/address/0x5a5a861f258f51735291794894d60da6822031d4#code) derives the payout
  cutoff from whatever signature the caller supplies.
- The [Beacon](https://etherscan.io/address/0x99b960148ee6df965af85f40124f05cdc4a9b5a4#code)'s public key is fixed in
  its constructor and checked only with a BLS12-381 pairing.
- Neither [Forecast](https://etherscan.io/address/0x5a5a861f258f51735291794894d60da6822031d4#code) nor the Beacon has
  an owner, an admin or an upgrade function.

## Reviewer notes

### Mechanism

`stake()` (line 160) takes ETH into `books[id].calm` or `.storm`. `settle()` (lines 220-223) calls
`BEACON.randomness(roundFor(id), signature)`, which reverts unless `signature` pairs against the Beacon's immutable
key for `sha256(round)` (Beacon.sol `_check`, lines 139-203); on success it returns `sha256(signature)` as the seed.
`_settle` (lines 225-262) uses `uint8(uint256(seed) % 7)` as `cut` and reads `BAROGRAPH.rate(id, cut)` as the
realised rate, which `stormShareX18` (lines 198-210) turns into each side's share of `b.pot`. `owed()` (lines
272-284) and `claim()` pay out from that share. A forged signature is a free choice of `cut` for any `round`, so
whoever holds the drand group's secret key picks the realised rate and therefore the winning side, for every book
still open when they act. drand's own threshold signers (today, honestly) are the only way a valid signature exists
before the real round airs; a CRQC breaks that by recovering the group's secret key from its public key, which is
public (posted in the Beacon's bytecode and on drand's own API).

### Checks

- Block 26,588,000: Forecast's code is 7,447 bytes, not a proxy (EIP-1967/1822/beacon/ZeppelinOS slots and
  `DELEGATECALL` all absent); `BEACON()` reads 0x99b960148ee6df965af85f40124f05cdc4a9b5a4, `BAROGRAPH()`
  0xa0058482c5ae7349435d88a8f0e727d454d88fc7, `BALLAST()` 0x8322b49d0b56e7ae5e9250d007d11772160960bd; balance 0 ETH.
- `openEpoch()` returns 76 at block 26,588,000: the mechanism is live and open to new stakes, not dormant.
- The Beacon's eight `PK_*` words at block 26,588,000 match the constants documented in its own source comment as
  drand quicknet's group public key (its text explains a deploy-time script checks this off-chain; not re-verified
  here).
- Activity: a `Staked` log search over the whole deployed range (block 26,042,606 to 26,588,000) found none; no
  book has ever taken a stake.

### History

- 2026-12-09: filed CRITICAL (quantum-exposure rubric: pooled stakes can be taken by forging the drand group key,
  and neither Forecast nor the Beacon it reads has any owner, admin or upgrade path).

### Questions

- The deploy-time check that the Beacon's key is really drand quicknet's (`check_isobar_deploy.js`, named in the
  source comment) was not re-run; the eight words were only compared by eye against the source's own documentation
  of them.
