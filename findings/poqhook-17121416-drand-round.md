---
id: poqhook-17121416-drand-round
format: 2
title: 'POQ pays each night''s release on a drand round a key holder knows early'
status: confirmed
severity: LOW
justification: 'A recovered beacon key reveals the shutter and image early: an edge over other photons, capped at 8% of the light.'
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
  lines: [609, 619]
  has: 'paid = release < limit ? release : limit;'
  says: the measured band's payout is capped and the rest of the release goes to burning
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
- id: no-proxy-impl
  storage: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
- id: no-proxy-admin
  storage: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: no-proxy-beacon
  storage: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon slot is empty
  for:
  - notes
- id: no-owner-getter
  selector: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  fn: 'owner()'
  absent: true
  says: the code has no owner getter
  for:
  - notes
- id: no-upgrade-and-call
  selector: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  fn: 'upgradeToAndCall(address,bytes)'
  absent: true
  says: the code has no upgrade-and-call function either
  for:
  - notes
- id: witness-key
  bytecode: '0x4f67ee30072aea932f9729e5576b2a45017744c9'
  has: 5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a
  says: the witness contract's runtime carries drand quicknet's published G2 key
  for:
  - evidence-2
  - notes
- id: cap-economics
  source: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  file: src/PoqHook.sol
  lines: [79, 91]
  has: 'Why 1%: a photon spread evenly over the E bands in play has 1/E of its light on the'
  says: the source itself prices the cap at 1% of a photon's light per visible band and the entry cost at 2.3%
  for:
  - justification
  - what
- id: paid-is-capped
  source: '0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc'
  file: src/PoqHook.sol
  line: 612
  has: 'paid = release < limit ? release : limit;'
  says: a night pays the smaller of a seventh of the reserve and the measured band's capped limit
  for:
  - what
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: DrandVerifier hashes a pairing-verified round signature; PoqHook uses it for shutter/image and caps payouts at min(release, limit), supporting early knowledge without claiming profit."
  claims: "9f2d8210d3f5e0aeb22025cf4081ec0a845951889f3f0d794da108a70a215d02"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: DrandVerifier's runtime carries quicknet's key limb, the payout is min(release, limit) at PoqHook.sol:612, and the source's own \u00a72.7 prices the cap at 1% of a photon's light per visible band against 2.3% cost, so the key holder gains an edge over other photons and not the pooled stakes; LOW is the forecast-shape rating."
  claims: "98711af4cb9fec86c7f8d1eb12ef39c44449a3f1300a8889d4184654610deaf3"
related: []
---

## What happens

PoqHook uses a BLS-verified beacon round to set a nightly shutter and image, then pays a capped prize to the dimmest visible band. Recovering the beacon key reveals shutter and image early. Whether that knowledge yields a profit after fees and the payout cap is not established.

## Evidence

- [develop](https://etherscan.io/address/0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc#code) sets the night's shutter and image from the caller's drand signature and releases part of the reserve to the measured band.
- The signature is checked by the [DrandVerifier](https://etherscan.io/address/0x4f67ee30072aea932f9729e5576b2a45017744c9#code) with a BLS12-381 pairing call.
- The [hook](https://etherscan.io/address/0x1712141608ec19cf4cbf2fbc80a584d6ebdb98cc#readContract)'s prize reserve holds 0.047 ETH at the block.

## Reviewer notes

### Mechanism

develop (565-626) reads DRAND.entropy, derives shutter and image, and finds the dimmest visible band. It releases a seventh of the reserve but pays only min(release, limit), burning the rest (605-624); limit depends on the dimmest band's light and the number of visible bands, and the attacker's own photons raise the band they aimed at. The source prices the cap at 1% of a photon's light per visible band, 8% at most, against 2.3% to hold that light, and its own simulation puts a perfect reader of a naive crowd at 2.50% back for 2.30% cost: an edge, not a take. DRAND is immutable (177), and the source states there is no setter, pause or upgrade (99).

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

- 2026-12-10: judged for #1004: the witness's runtime carries the quicknet key, and the payout is min(release, limit) priced by the source's own simulation at 2.50% back against 2.30% cost, so a key holder gains an edge over other photons and not the pooled stakes; LOW.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #365; proposed CRITICAL.
- 2026-12-09: withdrew CRITICAL and funds-loss at severity step 1: the capped payout and changing dimmest band leave profit unestablished.
- 2026-12-09: read again for #850: the prize reserve (0.047 ETH) and the pairing check stand, but the key was not
  compared (it is a constructor immutable) and the profit question stays open, so no rating and a candidate.
