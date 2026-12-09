---
id: poqhook-17121416-drand-round
format: 2
title: 'POQ pays each night''s release on a drand round a key holder knows early'
status: candidate
severity: CRITICAL
justification: 'Whoever recovers drand''s key knows each night''s shutter in advance and can aim at the paid band; nothing can change it.'
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc"
  name: "PoqHook"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc#code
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
action: 'No setter or upgrade exists; a new hook with a post-quantum beacon is the only fix.'
evidence_level: source
checks:
- id: entropy
  source: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  file: src/PoqHook.sol
  line: 598
  has: 'uint256 r = uint256(DRAND.entropy(drandRound(day), signature));'
  says: develop takes the night's randomness from the drand signature the caller supplies
  for:
  - what
  - evidence-1
- id: shutter
  source: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  file: src/PoqHook.sol
  line: 599
  has: 'uint256 shutter = 1 + r % SHUTTER_STOPS;'
  says: the randomness sets the shutter, which decides which photons count
  for:
  - what
  - evidence-1
- id: release
  source: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  file: src/PoqHook.sol
  line: 609
  has: 'release = prizeReserve / NIGHT_DIV;'
  says: a measured night releases part of the reserve to the photons in the measured band
  for:
  - what
  - justification
- id: no-setter
  source: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  file: src/PoqHook.sol
  line: 99
  has: 'No setter, no pause, no upgrade, no withdraw.'
  says: the source states the hook has no setter, pause or upgrade
  for:
  - justification
  - action
- id: drand
  call: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  fn: DRAND()(address)
  is: '0x4f67ee30072aea932f9729e5576b2a45017744c9'
  says: the hook reads the DrandVerifier
  for:
  - evidence-2
  - notes
- id: pairing
  source: '0x4f67ee30072aea932f9729e5576b2a45017744c9'
  file: src/DrandVerifier.sol
  line: 162
  has: 'ok := staticcall(gas(), 0x0f, w, 768, 0x00, 0x20)'
  says: the DrandVerifier checks the signature with a BLS12-381 pairing call
  for:
  - what
  - evidence-2
- id: reserve
  call: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  fn: prizeReserve()(uint256)
  is: 46977033002860447
  says: the prize reserve holds 0.047 ETH at the block
  for:
  - evidence-3
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Uniswap v4 hook turns buys into photons on a nightly plate; at midnight a drand quicknet round sets the shutter and the image, and the photons in the measured band share a seventh of the reserve. A quantum attacker who recovers drand's key knows the shutter early and fires into the paid band.

## Evidence

- [develop](https://etherscan.io/address/0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc#code) sets the night's shutter and image from the caller's drand signature and releases part of the reserve to the measured band.
- The signature is checked by the [DrandVerifier](https://etherscan.io/address/0x4f67ee30072aea932f9729e5576b2a45017744c9#code) with a BLS12-381 pairing call.
- The [hook](https://etherscan.io/address/0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc#readContract)'s prize reserve holds 0.047 ETH at the block.

## Reviewer notes

### Mechanism

develop (PoqHook.sol 565-626) reads DRAND.entropy(drandRound(day), signature) (598), sets the shutter (599) and image (600), sums the light up to the shutter, finds the dimmest visible band and releases prizeReserve / NIGHT_DIV (609), paying the photons in that band in proportion to their light (claim, 709). The design's defence is that the shutter is unknown until midnight (sections 2.5 and 2.10: a colluding drand threshold could know it early). A holder of drand's group key computes every round's signature in advance (BLS signatures are unique: it learns the shutter rather than choosing it) and can fire photons that lie in the band that will be measured, collecting each night's release. DRAND is an immutable (177) and the source says there is no setter, pause, upgrade or withdraw (99). CRITICAL, as for the drand-settled Forecast.

### Checks

- eth_getCode at block 26,588,000: 19,605 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc: verified, name PoqHook
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- DRAND() is 0x4f67ee30 (DrandVerifier, quicknet); loaded() is true; prizeReserve() 0.047 ETH and prizesDue() 0 at block 26,588,000. The reserve is held as PoolManager claims, so value.usd does not count it.
- Found from the curve census (DrandVerifier, bls_map_fp and bls_pairing) and the contracts whose code embeds its address (XATU canonical_execution_contracts).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #365; proposed CRITICAL.

### Questions

- The DrandVerifier's key was not compared with drand quicknet's published key here.
