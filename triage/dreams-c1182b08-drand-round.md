---
id: dreams-c1182b08-drand-round
format: 2
title: 'Dreams grades minds on samples from a drand round a key holder knows early'
status: candidate
severity:
justification: 'A recovered beacon key reveals the sampling seed early; an advantage over sealed competitors is not established.'
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f"
  name: "Dreams"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f#code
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
impact:
action: 'No owner, setting or upgrade exists; a new Dreams with a post-quantum beacon is the only fix.'
evidence_level: source
checks:
- id: seed
  source: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  file: engram/Dreams.sol
  line: 232
  has: 'bytes32 rnd = BEACON.randomness(lockRound(r), signature);'
  says: seed takes the round's randomness from the drand signature the caller supplies
  for:
  - what
  - evidence-1
- id: picks
  source: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  file: engram/Dreams.sol
  line: 255
  has: 'uint32 k = uint32(kFirst + 1 + uint256(keccak256(abi.encode(rnd, i, j))) % n);'
  says: the randomness picks the trade segments candidates are graded on
  for:
  - what
  - evidence-1
- id: bounty
  source: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  file: engram/Dreams.sol
  line: 344
  has: 'if (bounty != 0) HOOK.payPot(address(this), bounty);'
  says: the round's winner is paid a bounty from the hook's pot
  for:
  - what
  - justification
- id: no-owner
  source: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  file: engram/Dreams.sol
  line: 61
  has: 'No owner, no settings, no pause, no upgrade.'
  says: the source states Dreams has no owner, setting, pause or upgrade
  for:
  - justification
  - action
- id: beacon
  call: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  fn: BEACON()(address)
  is: '0xaea57aa43db8960f13ff366d1d8fd83f340fa7d9'
  says: Dreams reads ENGRAM's drand Beacon
  for:
  - evidence-2
  - notes
- id: pairing
  source: '0xaea57aa43db8960f13ff366d1d8fd83f340fa7d9'
  file: engram/Beacon.sol
  line: 173
  has: 'called := staticcall(PAIRING_GAS, PAIRING, pin, 0x300, scratch, 0x20)'
  says: the Beacon checks the signature with a BLS12-381 pairing call
  for:
  - what
  - evidence-2
- id: clock
  call: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  fn: clock()(uint256)
  is: 63
  says: Dreams is 63 rounds past its genesis
  for:
  - notes
- id: submit-before-window
  source: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  file: engram/Dreams.sol
  line: 196
  has: 'if (r != clock() + 1) revert NotOpen();'
  says: a candidate is sealed in the day before its window, so the graded segments do not exist yet
  for:
  - what
  - notes
- id: reveal-after-window
  source: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  file: engram/Dreams.sol
  line: 210
  has: 'if (block.timestamp < end || block.timestamp >= end + REVEAL_FOR) revert NotOpen();'
  says: every mind is opened and created only after the window closes, in public
  for:
  - what
  - notes
- id: drawn-exist-later
  source: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  file: engram/Dreams.sol
  line: 244
  has: 'uint256 n = kLast > kFirst ? uint256(kLast) - kFirst : 0;'
  says: the segment count the picks are drawn from is set by segments that complete inside the window
  for:
  - what
  - notes
- id: bounty-cap
  source: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  file: engram/Dreams.sol
  line: 342
  has: 'bounty = BOUNTY_PER_UNIT * windowPot * (bar - R.bestLoss) / bar;'
  says: the winner is paid by how far it beats the bar, capped at the pot owed, not by the draw
  for:
  - evidence-1
  - notes
- id: hook
  call: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  fn: HOOK()(address)
  is: '0x0ee851f1fe2f4bdba79fee78969e329c136ca0cc'
  says: Dreams pays its bounty out of this hook's pot
  for:
  - evidence-1
  - notes
- id: hook-pot
  call: '0x0ee851f1fe2f4bdba79fee78969e329c136ca0cc'
  fn: pot()(uint256,uint256)
  is: [229278149451068461, 229278149451068461]
  says: the pot the bounty draws on holds 0.2293 ETH at the block
  for:
  - notes
- id: no-proxy-impl
  storage: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
- id: no-proxy-admin
  storage: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: no-proxy-beacon
  storage: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon slot is empty
  for:
  - notes
- id: no-owner-getter
  selector: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  fn: 'owner()'
  absent: true
  says: the code has no owner getter
  for:
  - notes
- id: no-upgrade-and-call
  selector: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  fn: 'upgradeToAndCall(address,bytes)'
  absent: true
  says: the code has no upgrade-and-call function either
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
  note: "tools/verify_card.py, another model, from --prepare: Dreams commits before the window, samples completed segments using Beacon's BLS-checked signature hash, and pays qualifying winners; the candidate does not claim a proven profitable advantage."
  claims: "e5de1b3cc3ca8064a17b0f9331941d4828c55dc12c31ed12f8e20d72dba46f81"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A candidate whose claims hold: the YAML duplicate-key defect is fixed, the graded segments' count is set inside the window (Dreams.sol:244), entries close before it opens (196) and every mind is public at reveal (210), so the open question is narrowed to the only advantage the key grants, a rival's time-locked payload read early, and is stated as not shown."
  claims: "48b3ac768dd0cea2e89d511ddcd74dd504ae3a5473dd73b45e9b8b4f76f02682"
related: []
---

## What happens

Dreams grades sealed trading minds on segments sampled with a BLS-verified beacon round. Recovering the beacon key reveals the seed early, but candidates commit before the trading window and the sample also depends on the segments completed in that window.

## Evidence

- [seed](https://etherscan.io/address/0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f#code) draws the graded segments from the drand randomness the caller supplies; finalize pays the winner a bounty from the pot.
- The randomness comes from ENGRAM's [Beacon](https://etherscan.io/address/0xaea57aa43db8960f13ff366d1d8fd83f340fa7d9#code), which checks drand's signature with a BLS12-381 pairing.

## Reviewer notes

### Mechanism

submit (195-202) takes a bonded commitment for the next window; an optional time-locked payload must name lockRound(r). seed (226-262) reads BEACON.randomness(lockRound(r), signature) and selects up to four segments out of the count n that completed inside the window (243-255); with n of four or fewer the draw is a permutation of the same segments and the summed loss cannot depend on it. The traces graded are those segments' recorded trades, which exist only after the window, and every mind is opened and created in public after it closes (208-224). So early seed knowledge cannot be fitted to the samples that decide the winner, and rivals' time-locked payloads are public at the same point anyway. finalize (312-357) pays the best qualifying mind by how far it beats the bar, capped at the hook's owed pot. The source states there is no owner, setting, pause or upgrade (61).

### Checks

- eth_getCode at block 26,588,000: 10,618 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f: verified, name Dreams
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- BEACON() is 0xaea57aa4; clock() is 63. Sampling a few empty rounds does not establish that no round has had a candidate.
- Found from the curve census (Beacon 0xaea57aa4, bls_map_fp and bls_pairing) and the contracts whose code embeds its address (XATU canonical_execution_contracts).

### History

- 2026-12-10: judged for #1004: the graded segments' traces are recorded after entries close (196, 244) and every mind is public at reveal (210), and the bounty pays an improvement over the bar rather than treating the draw as a prize pot, so no funds are shown to follow from the round value; the YAML duplicate-key defect in this file is fixed here. Recommended for removal once a second reader agrees.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #365; proposed CRITICAL.
- 2026-12-09: withdrew CRITICAL and funds-loss at severity step 1: the sample is not fixed before candidates commit.
- 2026-12-09: read again for #850: the pot question is answered — HOOK() is 0x0Ee851f1…A0cc and its `pot()` is
  0.2293 ETH owed and cumulative at the block, so the bounty is funded; the profitable-strategy question stays open, so
  no rating and a candidate.

### Questions

- The only thing the recovered key grants here is reading a rival's time-locked mind before its round is published: is
  that early read convertible into funds, given that the commitment is sealed before the window and the segments and
  their traces exist only after it? It is not shown to be, so the card stays a candidate for a second reader rather than
  a finding today.

