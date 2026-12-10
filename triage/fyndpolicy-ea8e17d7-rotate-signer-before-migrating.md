---
id: fyndpolicy-ea8e17d7-rotate-signer-before-migrating
format: 2
title: "FyndPolicy grants stop until the controller signing key rotates"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the controller's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  name: "FyndPolicy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xea8e17d7709143ebcb08158fe3a70c755c23c778#code
  proxy_of:
  copies: 1
  family: "0x31415895c4be5b49fc00292e251bfc7e1cfcc5fc5b40ab56efbc90d3e91624c5"
  upgradeable: "no"
  admin: "0xb101b2b0aa02b7167d238b98dc1b0b0404a760e8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another controller with set_controller before the controller's account takes code."
evidence_level: "source"
checks:
- id: grant-recover
  source: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  file: contracts/policies/FyndPolicy.vy
  line: 184
  has: "assert ecdsa._recover_sig(digest, signature) == self.controller, \"signature\""
  says: a grant must recover to the stored controller over its EIP-712 digest
  for: [what, evidence-1]
- id: controller-set
  source: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  file: contracts/policies/FyndPolicy.vy
  lines: [291, 294]
  has: "def set_controller(controller: address):"
  says: the owner replaces the controller, which is Fynd's signing key
  for: [justification, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Vyper policy arms a pool operation for the router only against a grant signed by its stored controller key. A controller whose account takes real code is no longer recovered, so grants stop arming until the owner sets another controller; the rest of the policy keeps working.

## Evidence

- [submit_grant](https://etherscan.io/address/0xea8e17d7709143ebcb08158fe3a70c755c23c778#code) requires the stored controller's signature over the grant; [set_controller](https://etherscan.io/address/0xea8e17d7709143ebcb08158fe3a70c755c23c778#code) replaces Fynd's signing key, owner only.

## Reviewer notes

### Mechanism

submit_grant is router-only, checks the taker, deadline window and nonce, hashes the EIP-712 GRANT_TYPEHASH digest and requires ecdsa._recover_sig(digest, signature) to return the stored controller; the armed grant then bounds one pool operation (coin in, slippage, fee). set_controller (ownable._check_owner) writes the controller the next grant must recover. Under EIP-8151 a controller whose account has real code is not recovered, so submit_grant reverts "signature" until rotation; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 334 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x31415895`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
