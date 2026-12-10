---
id: contract-403f8367-signed-shortcut-lost
format: 2
title: Governance token holders lose permit and signed votes on migration
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x403f8367d6a00218c9d966da65adc37e06a188d4"
  name: "pcemainnettoken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9a38929ad09922ba09198cc2806f38267a130b71#code
  proxy_of: "0x9a38929ad09922ba09198cc2806f38267a130b71"
  copies: 1
  family: "0xeece38678eec5181e0963dc1863d0a2225c80613d05dc8a75a83f1004e500a58"
  upgradeable: "yes"
  admin: "0x208983f723245c765b4f9e57faab2633c9ddac6b"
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
- id: eip712
  bytecode: "0x9a38929ad09922ba09198cc2806f38267a130b71"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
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

This governance token instance carries EIP-2612 permit and delegateBySig beside approve, transfer and direct votes. A holder whose account takes real code loses the signed paths and keeps the direct ones.

## Evidence

- The [bytecode](https://etherscan.io/address/0x9a38929ad09922ba09198cc2806f38267a130b71#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified token (no proxy). The decompilation resolves permit (0xd505accf) and delegateBySig (0xc3cda520) with ecrecover, beside delegate (0x5c19a95c-ish family) and the ERC-5805 checkpoint views; an UUPS upgrade path (0x4f1ef286) and a distribution module sit beside.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
