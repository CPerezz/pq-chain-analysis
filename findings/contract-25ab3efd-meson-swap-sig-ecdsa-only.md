---
id: contract-25ab3efd-meson-swap-sig-ecdsa-only
format: 2
title: Meson swap requests are checked with ECDSA only
status: candidate
severity: MEDIUM
justification: A forged user key posts swaps of that user's approved tokens; the owner EOA can fix it only by upgrade.
category: quantum-exposure
pattern: PQ-1
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25ab3efd52e6470681ce037cd546dc60726948d3'
  code: decompiled
  code_url: code/0xd393abfa63b48fd71a2f7079d0987b35352d073ce9ed6664d53b96d0eb81b47d.sol
  proxy_of: '0xf7dace615099950410bd07f52427a0448429518a'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 110527
  whose: users
  basis: held
activity:
  txs_90d: 10481
impact: funds-loss
action: Upgrade to check requests and releases through ERC-1271 for accounts with code, and stop accepting ECDSA
  for them.
evidence_level: bytecode
checks:
- id: sel-post
  selector: '0xf7dace615099950410bd07f52427a0448429518a'
  fn: postSwapWithSignature(uint256,bytes32,bytes32,address,uint40)
  says: the signed swap request entry
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecrec
  bytecode: '0xf7dace615099950410bd07f52427a0448429518a'
  has: 60015afa
  says: the implementation calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xf7dace615099950410bd07f52427a0448429518a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - action
  - evidence-1
  - what
- id: post-open
  call: '0x25ab3efd52e6470681ce037cd546dc60726948d3'
  data: '0x0ffad9c00100000f4240000000000000000000000000000000006afd230f000001003c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: Invalid signature
  says: a plain caller reaches the signature check
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: rel-gate
  call: '0x25ab3efd52e6470681ce037cd546dc60726948d3'
  data: '0xa5c9c66c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: Caller is not the premium manager
  says: release is open only to the premium manager
  for:
  - notes
- id: owner
  storage: '0x25ab3efd52e6470681ce037cd546dc60726948d3'
  slot: '0x134'
  is: '0x000000000000000000000000000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-live
  code: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-act
  call: '0x25ab3efd52e6470681ce037cd546dc60726948d3'
  fn: transferOwnership(address)()
  args:
  - '0x0000000000000000000000000000000000001234'
  from: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  is: []
  says: the owner can act
  for:
  - notes
- id: sel-upgrade
  selector: '0xf7dace615099950410bd07f52427a0448429518a'
  fn: upgradeTo(address)
  says: the implementation can be replaced
  for:
  - action
  - justification
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review15 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (study families read or judged, the registry text read; not executed; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-1
reviews:
- who: r-25ab3efd, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Quantum exposure (PQ-1): anyone can post a swap request checked by ECDSA only (no ERC-1271, no gate
    before the signature), which pulls the user''s approved tokens; only the owner (a plain account) can fix it
    by upgrade, and no pause or setting closes the path: MEDIUM. The $110,527 held is mostly LP liquidity (users'').
    Kept MEDIUM. Refuter agreed.'
related: []
---

## What happens

Anyone can post a Meson swap request signed by a user with ECDSA; Meson then pulls the amount from that user's approved tokens. A quantum attacker with a user's key can post that user's tokens into swaps, even after the user moves to post-quantum code.

## Evidence

- The [implementation](https://etherscan.io/address/0xf7dace615099950410bd07f52427a0448429518a#code) has postSwapWithSignature and calls the ecrecover precompile, with no ERC-1271 selector.
- From a plain address, [postSwapWithSignature](https://etherscan.io/address/0x25ab3efd52e6470681ce037cd546dc60726948d3#code) reaches the signature check: no caller gate comes first.

## Reviewer notes

### Mechanism

Proxy 0x25ab3efd (EIP-1967) runs unverified implementation 0xf7dace61. postSwapWithSignature(encodedSwap, r, yParityAndS, initiator, poolIndex) checks version, chain, token, amount (at most 100k), expiry window, the caller against the pool index, then recovers the initiator with ecrecover and pulls the amount from the initiator (the verified predecessor, Flattened.sol lines 2151-2180 and 1981, does the same). Called from a plain address with pool index 0 it reverts only at Invalid signature. release(...) pays a recipient against the initiator's release signature but reverts for any caller but the premium manager (slot 0x135), so a forged release goes through Meson's own relayer. The owner (slot 0x134, 0x39ddcf1f, no code, nonce 237) can transfer ownership and upgrade (upgradeTo).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct exposure of LP liquidity: release from a plain address reverts with Caller is not the premium manager.
- Ruled out: an ERC-1271 path: the implementation has no 0x1626ba7e selector.

### Questions

- Which tokens and amounts users have approved to Meson (Approval logs of the supported tokens to 0x25ab3efd) measures what a forged request reaches.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
