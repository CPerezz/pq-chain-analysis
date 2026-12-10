---
id: contract-0000060f-bridge-quote-signer
format: 2
title: Bridge quotes rest on one stored QUOTE_SIGNER key the admin can replace
status: confirmed
severity: LOW
justification: A forged quote signer feeds arbitrary bridge parameters; the admin rotates the role by a call.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0000060f57812b90781cfde286e09cbddec11000"
  name: "SmartBridgeRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x410a6bb0b070781cbb249031afce7cc1f92ec650#code
  proxy_of: "0x410a6bb0b070781cbb249031afce7cc1f92ec650"
  copies: 1
  family: "0x0b81d23fddd6f4d3638c1d409bd4dea87592e02743407a1e65291663535cd273"
  upgradeable: "yes"
  admin: "0x000081ae0ed43d39b2dc585f77c07ad0a87adba0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Grant QUOTE_SIGNER_ROLE to a post-quantum key with grantRole before relaying value.
evidence_level: source
checks:
- id: quote-src
  source: "0x410a6bb0b070781cbb249031afce7cc1f92ec650"
  file: src/SmartBridgeRouter.sol
  lines: [300, 307]
  has: "if (err != ECDSA.RecoverError.NoError || !hasRole(QUOTE_SIGNER_ROLE, signer)) {"
  says: the signed bridge quote must recover to a holder of the stored QUOTE_SIGNER_ROLE
  for: [what, evidence-1, justification, action]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-4
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: _useQuote requires the quote's recovered signer to hold QUOTE_SIGNER_ROLE (source ok at the block); the role is admin-granted and replaceable"
  claims: "0e25f2d33006aa8fbaef39bbe7e3497685a771be029eb7610d394cf4fb542eaf"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: _useQuote requires the quote's recovered signer to hold QUOTE_SIGNER_ROLE (source ok at the block); the role is admin-granted and replaceable"
  claims: "0e038d72ec15884a3742ac02d1792482cbe2c7c2796fb21c3bcd5185366d4f90"
related: []
---

## What happens

This SmartBridgeRouter instance gates its bridged transfers behind signed quotes: the quote's signer must hold the stored QUOTE_SIGNER_ROLE. A forger of that key feeds arbitrary quote parameters; the admin can grant the role to a new key.

## Evidence

- [_useQuote](https://etherscan.io/address/0x410a6bb0b070781cbb249031afce7cc1f92ec650#code) recovers the quote and requires QUOTE_SIGNER_ROLE.

## Reviewer notes

### Mechanism

The address is a minimal-proxy-style account of SmartBridgeRouter 0x410a6bb0b070781cbb249031afce7cc1f92ec650 (verified source). _useQuote (src/SmartBridgeRouter.sol lines 300-307) recovers the quote's EIP-712 signature with ECDSA.tryRecover and requires hasRole(QUOTE_SIGNER_ROLE, signer); the marked quote then authorises the bridge parameters. The role is admin-granted (an OpenZeppelin AccessControl default admin), so the key is replaceable by a call. A forger of the quote signer controls the parameters signed quotes carry; the holder must also rotate before migrating, since its account taking code stops the recovery.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.
- Rating: the role is replaceable by one known operator (LOW).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
