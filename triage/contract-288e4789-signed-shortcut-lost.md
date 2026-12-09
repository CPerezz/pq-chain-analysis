---
id: contract-288e4789-signed-shortcut-lost
format: 2
title: Commitment releases take signed paths beside direct ones
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x288e4789d0bff776bb0c670790f5b801ff0198a8"
  name: "roundmanager"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xddc47f47180db5da25609e419beaa77e772f1b1e#code
  proxy_of:
  copies: 1
  family: "0x1177f8d96bf58b5c3ea6f796ac54b162ae9754f368f1155a6b2e683262b9880a"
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
- id: eip712
  bytecode: "0xddc47f47180db5da25609e419beaa77e772f1b1e"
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

This allocation module releases commitments per round beside direct paths; a signer whose account takes real code loses the signed paths.

## Evidence

- The [bytecode](https://etherscan.io/address/0xddc47f47180db5da25609e419beaa77e772f1b1e#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

A standalone unverified module (no proxy). Its ABI resolves releaseCommitment, rounds, minimums and commitments; the code carries the ecrecover precompile call. The compare target was not resolved.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the compare target of the recovery, and the guard on the entry that reaches it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
