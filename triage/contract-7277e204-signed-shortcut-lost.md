---
id: contract-7277e204-signed-shortcut-lost
format: 2
title: Token holders lose permit if their account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7277e20423d62b5bc0511c2546b168a80c0b4633"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d#code
  proxy_of: "0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d"
  copies: 1
  family: "0xed8e879f72a9b7369f0ac7c85d01b748f7c5af287cb511c0cd79a1e6250c68a7"
  upgradeable: "yes"
  admin: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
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
  bytecode: "0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d"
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

This token instance lets a holder set an allowance with an EIP-2612 permit. A holder whose account takes real code stops recovering in permit; approve and transfer stay direct.

## Evidence

- The [bytecode](https://etherscan.io/address/0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified token (no proxy). The decompilation resolves permit (0xd505accf) with ecrecover over the EIP-2612 digest, beside approve (0x095ea7b3) and transfer (0xa9059cbb), with a minter window (MINT_WINDOW, FLOOR_RATE, INITIAL_RATE constants).

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
