---
id: contract-c835c809-entry-by-own-signature-only
format: 2
title: Bridge refuses senders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Sending needs the sender's own ECDSA signature; it stops only if the sender moves its account to
  real code.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc835c809087728316f59dfc0bb4d0b4a8bdab19b'
  code: decompiled
  code_url: code/0x975ae572a61abc67c4dc2a386ce7acd27ecae82aab433a6a8ddda753b94f8384.sol
  proxy_of: '0x6cc445b6f2f95d8543f42628b06310b982723898'
  copies: 2
  family: 1c72ffcfc641b1ea410a4078e71d68c2
  upgradeable: 'yes'
  admin: '0x7986b2b559abe6369307b755509ee468a9afed87'
value:
  usd: 5064
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Let a sender bridge on its own call, without requiring its ECDSA signature to match it.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xc835c809087728316f59dfc0bb4d0b4a8bdab19b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006cc445b6f2f95d8543f42628b06310b982723898'
  says: the proxy runs implementation 0x6cc445b6
  for:
  - what
- id: paused
  call: '0xc835c809087728316f59dfc0bb4d0b4a8bdab19b'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - what
- id: sel
  bytecode: '0x6cc445b6f2f95d8543f42628b06310b982723898'
  has: 63b8a3cddd
  says: the implementation dispatches selector 0xb8a3cddd, the send function
  for:
  - justification
  - what
- id: self
  bytecode: '0x6cc445b6f2f95d8543f42628b06310b982723898'
  has: 5b336001600160a01b0390911603611b7257
  says: the recovered address is compared with the caller, jumping to the revert otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x6cc445b6f2f95d8543f42628b06310b982723898'
  has: 5b604051638baa579f60e01b8152600490fd
  says: the jump target reverts with InvalidSignature()
  for:
  - evidence-1
  - what
- id: ec
  bytecode: '0x6cc445b6f2f95d8543f42628b06310b982723898'
  has: 60015afa
  says: the precompile 0x01 is called with all remaining gas
  for:
  - what
- id: no-1271
  bytecode: '0x6cc445b6f2f95d8543f42628b06310b982723898'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation
  for:
  - what
- id: bsc
  call: '0xc835c809087728316f59dfc0bb4d0b4a8bdab19b'
  fn: supportedChains(uint256)(bool)
  args:
  - 56
  is: 'true'
  says: chain 56 is a supported destination
  for:
  - what
- id: quote56
  call: '0xc835c809087728316f59dfc0bb4d0b4a8bdab19b'
  data: '0x4843c6900000000000000000000000000000000000000000000000000000000000000038'
  is: '0x000000000000000000000000000000000000000000000000000000006a228e5f'
  says: chain 56's fee quote was posted about 166 days before the block; send needs one at most 300 s old
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c835c809-b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the bridge is not ''live'': every send reverts because the fee quote for its one supported
    destination (chain 56) is about 166 days old against a 300 s limit, and nothing called it in 90 days. It should
    say the bridge is dormant until the operator posts a new quote.'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDT bridge proxy (implementation 0x6cc445b6, unverified): sending needs a signature that recovers
    to the caller itself, no ERC-1271 path; deposit is owner-only, so users have no other way to send; neither pause
    flag is set. Re-rated from LOW to INFORMATIONAL PQ-21 (entry by own signature only); the owner is the proxy
    admin and can upgrade. Holds its own $5,064 USDT; no calls in 90 days. Stays a candidate (bytecode only). The
    refuter agreed.'
related: []
---

## What happens

This bridge is not paused; its send function requires a signature that recovers to the caller itself. Sends revert today until a new fee quote is posted for its one destination. A sender whose account takes real code can no longer send; an EIP-7702 delegation keeps working.

## Evidence

- The [send function's code](https://etherscan.io/address/0x6cc445b6f2f95d8543f42628b06310b982723898#code) reverts with InvalidSignature unless the recovered signer is the caller.

## Reviewer notes

### Mechanism

Proxy (EIP-1967) to unverified implementation 0x6cc445b6. Selector 0xb8a3cddd (bridge send: recipient, destination chain, amounts, signature) checks pause and blacklist, builds an EIP-712 digest over the quote fields, CALLER, chainid and this address (pc ~6520-6650), recovers it (OZ ECDSA, STATICCALL to 0x01 with all gas, pc 21509), and at pc 6674 jumps to revert InvalidSignature (0x8baa579f) when the recovered address is not CALLER; then it marks a per-caller nonce used. The only other path moving tokens in, deposit(uint256) (0xb6b55f25), is owner-only, so a user has no send path without its own signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery passes GAS to the precompile (pc 21509-21512).
- Ruled out: a stored quote signer: the recovered address is compared with CALLER, not a stored key.
- Ruled out: a direct-call alternative: deposit(uint256) requires the owner (decompiled, Ownable check).
- Ruled out: dormancy: paused() is false at the block, though no call reached it in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
