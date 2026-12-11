---
id: contract-6d367e9d-signed-shortcut-lost
format: 2
title: A gated-call module takes signed permissions beside direct ones
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6d367e9d7e160a38dd593d1d41eb3c9d4f8930a6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1#code
  proxy_of: "0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1"
  copies: 1
  family: "0x3628f947ef36e7c23fef764332410a56abff02dfa88d82c5cb2e8fe9190d5c39"
  upgradeable: "yes"
  admin: "0x5fdbec90d8b00a4b83e2fc0cccddcd1e2a1b34e2"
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
  bytecode: "0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1"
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

This UUPS module gates handler calls behind stored permissions and signed entries; a signer whose account takes real code loses the signed paths.

## Evidence

- The [bytecode](https://etherscan.io/address/0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

The implementation 0xb245bfe0's 0x6b195f6d recovers a signature (ecrecover at pc 0x2427) and requires it to equal its first argument, an account (SUB at pc 0xf33), then bumps that account's nonce. The permission setters 0x1a635e24, 0x3fd864eb, 0x7b23b694 and 0x830e0dcf key their writes by CALLER, and 0x4063b606 is open only to the ACL module 0xfaf57a0b.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the owner, the sibling compare and the recovery path at the block; the permitTransient flow's expected address is the narrowed read. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): runtime read from the node at the block and matched; compare target and guard traced in the disassembly; question narrowed.
- 2026-12-11: rebased on #1563's reading; this reading keeps the signed nonce bump reading; the expected address is the account in the call.

### Questions

- Is 0x6b195f6d only a signed nonce bump (cancel-by-signature), with the permission setters as the direct twins keyed by CALLER? If so the card is a signed shortcut; if it also grants a permission, name it.
