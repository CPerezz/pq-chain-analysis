---
id: contract-f21c573e-rotate-signer-before-migrating
format: 2
title: Round payouts rest on stored keys the owner can replace
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9109670719d25b10da5fc42e4e31be0889aee8f5#code
  proxy_of: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  copies: 1
  family: "0x1ebe6908b88efec1b068f9ddec8ff1c036da8c709d1d30467d67277a5696ee6e"
  upgradeable: "yes"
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
- id: selector
  bytecode: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  has: "301cf6e7"
  says: the code dispatches its payoutsPaused getter beside the signed order state
  for: [what, evidence-1]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews: []
related: []
---

## What happens

This UUPS payout module consumes signed orders per round (orderUsed, rounds, redeemed, payoutsPaused); a signer key whose holder migrates stops counting until the owner re-keys.

## Evidence

- The [bytecode](https://etherscan.io/address/0x9109670719d25b10da5fc42e4e31be0889aee8f5#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

The implementation 0x91096707's six entries 0xec6661f0, 0xfd9132c8, 0xc542aebe, 0x88666977, 0xa585ef08 and 0x13f1210d recover an EIP-712 signature with OpenZeppelin ECDSA.recover (the routine at 0x232c, ecrecover staticcall at pc 0x28b5) and compare it with an expected address, else WrongSigner (0xa7932e6a). Where the expected address comes from was not traced.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the manager indirection, the manager's signer and owner, the pause flag and the implementation's verification at the block; the compare target is the manager's stored key, and the signed payout path is live as far as its read guards go. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: confirmed at the stamp; dropped the replace-by-owner wording no check backs, and emptied the action. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: returned to candidate in triage/ per the lead's ruling on #1563; the stamp is removed and the narrowed question (whether any manager function can replace the key, and who may call it) stated. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): runtime read from the node at the block and matched; compare target and guard traced in the disassembly; question narrowed.
- 2026-12-11: rebased on #1563's reading; this reading keeps the open question; the manager's signer() call is the lead for it.

### Questions

- Is the expected signer the manager's signer() (slot 0's contract, a stored key) or a party named in the call? One symbolic pass from 0xec6661f0 through the call to 0x232c (set up at pc 0x16a5) settles it.
