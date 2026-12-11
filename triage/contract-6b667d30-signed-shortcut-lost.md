---
id: contract-6b667d30-signed-shortcut-lost
format: 2
title: A tiny module takes a signed call beside a direct one
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6b667d30b7c5c204b3053259b9da831a5026a5f5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5fe31dbb68cb1a7c1616454fd967b0525c5f976c#code
  proxy_of: "0x5fe31dbb68cb1a7c1616454fd967b0525c5f976c"
  copies: 1
  family: "0x07196cc4cc9c9540e0dc5f0b001b5052f47b0bd7bba87a0b8a11691d80fece5c"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use the direct path once the signer's account takes code.
evidence_level: bytecode
checks:
- id: impl-constant
  bytecode: "0x6b667d30b7c5c204b3053259b9da831a5026a5f5"
  has: "735fe31dbb68cb1a7c1616454fd967b0525c5f976c5af4"
  says: the proxy runtime embeds its implementation address as a constant (PUSH20, GAS, DELEGATECALL)
  for:
  - proxy_of
  - upgradeable
- id: eip712
  bytecode: "0x5fe31dbb68cb1a7c1616454fd967b0525c5f976c"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
- id: compare
  bytecode: "0x5fe31dbb68cb1a7c1616454fd967b0525c5f976c"
  has: "6001600160a01b031614919050"
  says: after the recovery the code masks both sides to addresses and compares them
  for: [what, evidence-1, evidence-2]
- id: role
  bytecode: "0x6b667d30b7c5c204b3053259b9da831a5026a5f5"
  has: "6002141591505f90565b60011491"
  says: the router gates its verdict on a role value that must be 1 or 2, so only two role holders reach the compare
  for: [what, justification]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews: []
related: []
---

## What happens

This tiny proxy module recovers a signer beside direct functions; a signer whose account takes real code loses the signed path.

## Evidence

- The [proxy bytecode](https://etherscan.io/address/0x6b667d30b7c5c204b3053259b9da831a5026a5f5#code) embeds its implementation address as a constant.
- The [implementation bytecode](https://etherscan.io/address/0x5fe31dbb68cb1a7c1616454fd967b0525c5f976c#code) recovers a signer and compares it against the expected address its caller passes in, behind a role gate.

## Reviewer notes

### Mechanism

An unverified proxy whose runtime embeds its implementation 0x5fe31dbb68cb1a7c1616454fd967b0525c5f976c as a constant and dispatches to it. The implementation is 861 bytes: a helper that recovers (0x60015afa staticcall), masks both sides to addresses, and EQ-compares the result against an expected address passed by its caller, gated on a role value that must be 1 or 2. The router at 0x6b667d30b7c5c204b3053259b9da831a5026a5f5 (23 KB) delegatecalls this helper, reads the expected address from a keccak-mapped storage entry (slot-8 shape), and role-gates the call, so the compare target is the address the router's mapping holds for the caller. The signed entry requires the signer's account to hold no code, so code accounts are locked out; the migration premise holds only for entries whose mapped signer is an EOA. Path state at the block: live as far as its read guards go — the role gate admits roles 1 and 2 and the helper answers the router's delegatecall, with no flag, cap or window guard read on the path.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The proxy runtime embeds the implementation address as a constant (PUSH20, GAS, DELEGATECALL): no implementation slot, no upgrade path.
- The helper's compare bytes above and the role gate sit between the recovery and the verdict.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: proxy_of read from the proxy runtime's embedded implementation constant; upgradeable set from the same read. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-10: read the helper and the router's call into it at the block; the compare target is the router's per-caller mapped signer. parithosh:01a25b36-9d47 (Zhipu (GLM)).
