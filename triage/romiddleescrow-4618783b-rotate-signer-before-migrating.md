---
id: romiddleescrow-4618783b-rotate-signer-before-migrating
format: 2
title: "RoMiddleEscrow funding stops until the order signer is rotated"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the order signer's account takes real code; the owner can propose another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  name: "RoMiddleEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4618783b7b303acc3f88b1ce52ac54f52ab233dd#code
  proxy_of:
  copies: 1
  family: "0x23a3f5766879c5f7855b26329475b8ac2e1fdf5002158f0af3df941b758627cd"
  upgradeable: "no"
  admin: "0x17bd8ff6ab1dc93cab2c9bcd97dc01e5e8d766ab"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner proposes and applies another order signer before the signer's account takes code."
evidence_level: "source"
checks:
- id: fund-recover
  source: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  file: src/RoMiddleEscrow.sol
  line: 277
  has: "if (ECDSA.recover(orderId, signature) != orderSigner) revert BadSignature();"
  says: funding an order requires the stored orderSigner's signature over the order id
  for: [what, evidence-1]
- id: signer-propose
  source: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  file: src/RoMiddleEscrow.sol
  lines: [577, 580]
  has: "function propose(Param param, bytes32 value) external onlyOwner {"
  says: the owner proposes a new signer through a timelock
  for: [justification, action]
- id: signer-apply
  source: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  file: src/RoMiddleEscrow.sol
  lines: [588, 598]
  has: "if (param == Param.Signer) orderSigner = a;"
  says: applyParam writes the proposed signer after the timelock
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

This middleman escrow for Roblox trades funds a new order only against a signature from its stored order signer, recovered with ecrecover over the order id. A signer whose account takes real code is no longer recovered, so new orders stop funding until the owner proposes another signer and the timelock passes; existing orders continue.

## Evidence

- [fund](https://etherscan.io/address/0x4618783b7b303acc3f88b1ce52ac54f52ab233dd#code) requires the stored orderSigner's signature; [propose and applyParam](https://etherscan.io/address/0x4618783b7b303acc3f88b1ce52ac54f52ab233dd#code) rotate it through a timelock.

## Reviewer notes

### Mechanism

fund(Terms, signature) hashes the terms into the order id and requires ECDSA.recover(orderId, signature) to return the stored orderSigner, then pulls the price from the buyer's box into escrow. The signer is set in the constructor and changed only through propose(Param.Signer, value) by the owner, which schedules it at block.timestamp + TIMELOCK, and applyParam, which anyone may call once the timelock passes and writes orderSigner. Under EIP-8151 an order signer whose account has real code is not recovered, so every new order reverts BadSignature until rotation completes; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 313 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x23a3f576`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
