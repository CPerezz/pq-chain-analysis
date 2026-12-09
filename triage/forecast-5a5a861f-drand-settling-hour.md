---
id: forecast-5a5a861f-drand-settling-hour
format: 2
title: Forecast's settling hour rests on a BLS key a quantum attacker could recover
status: candidate
severity: LOW
justification: "A recovered beacon key reveals the cutoff early (it cannot choose it): an edge over bettors, no taking of pooled stakes."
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
action: Warn users that the cutoff may become predictable and direct new stakes to a post-quantum replacement.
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
- id: configured-beacon
  call: "0x5a5a861f258f51735291794894d60da6822031d4"
  fn: BEACON()(address)
  is: "0x99b960148ee6df965af85f40124f05cdc4a9b5a4"
  says: Forecast uses the Beacon with the checked key
  for: [what, evidence-2, notes]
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
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW, funds-loss and the justification match the #458 ruling; settle-call, beacon-key, pairing-check, configured-beacon and no-admin back each claim"
  claims: "7a807b22bdad13f56de33ceab711892f55edb72da1a193c89990b0c70cf25d18"
related: []
---

## What happens

Forecast uses a drand signature to choose one of seven cutoff hours for each weather bet. A quantum computer could
recover the beacon's secret key and learn the cutoff while betting is still open. That removes the uncertainty the
contract relies on to limit price manipulation.

## Evidence

- [`settle()`](https://etherscan.io/address/0x5a5a861f258f51735291794894d60da6822031d4#code) takes the payout cutoff
  from the round's signature; the source's notes rest the design on nobody knowing that round while the book trades.
- The [Beacon](https://etherscan.io/address/0x99b960148ee6df965af85f40124f05cdc4a9b5a4#code)'s public key is fixed in
  its constructor and checked only with a BLS12-381 pairing.
- Neither [Forecast](https://etherscan.io/address/0x5a5a861f258f51735291794894d60da6822031d4#code) nor the Beacon has
  an owner, an admin or an upgrade function.

## Reviewer notes

### Mechanism

settle checks the designated round's BLS signature against the Beacon's immutable group key and chooses a cutoff
from its hash. The measured rate up to that cutoff determines each side's share. BLS gives one valid signature per
round, so key recovery reveals the cutoff early without letting the holder pick it. `settleLate` only opens a day
later and cannot replace a settlement that has already run. The source describes the benefit of a known cutoff; it
does not establish that the holder can take pooled stakes.

### Checks

- At block 26,588,000 `BEACON()` points to the checked Beacon. Its eight `PK_*` words compress to the 96-byte group
  public key published by the [drand quicknet API](https://api.drand.sh/v2/beacons/quicknet/info).

### History

- 2026-12-09: filed CRITICAL (quantum-exposure rubric: pooled stakes can be taken by forging the drand group key,
  and neither Forecast nor the Beacon it reads has any owner, admin or upgrade path).
- 2026-12-09: reworded after a second reading (#365): BLS signatures are unique, so the key holder learns the hour
  early rather than choosing it. The original review retained CRITICAL at step 3.
- 2026-12-09: left the rating and impact open on #458. The checked effect at step 1 is loss of cutoff secrecy.
- 2026-12-09: rated LOW, impact funds-loss, by the lead's ruling on #458 (owner decisions delegated by Anon). Step 1:
  the key holder learns the cutoff hour while betting is open but cannot choose it, an edge over the other bettors
  and not a way to take the pooled stakes; step 3, with nothing takeable through the check itself, is LOW.
  Confirmation by a participant other than the finder's is still open.
