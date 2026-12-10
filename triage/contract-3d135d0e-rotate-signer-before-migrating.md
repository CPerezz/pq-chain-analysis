---
id: contract-3d135d0e-rotate-signer-before-migrating
format: 2
title: "The account's ERC-1271 signatures stop when the executor's account takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the executor's account takes real code; the executor can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3d135d0e71daa45ebcac088d73e5880a9b419533#code
  proxy_of:
  copies: 1
  family: "0x21445beeb4719004c6becb39c585cba9db31037fefd5161e573b20469bea66cc"
  upgradeable: "no"
  admin: "0x8d33d13d6fa4d16338d17850f3884442442dce36"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The executor sets another executor before its account takes real code; a 7702 delegation still recovers."
evidence_level: "bytecode"
checks:
- id: erc1271
  bytecode: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  has: "6001546001600160a01b031614"
  says: isValidSignature requires the recovered signer to equal the address stored in slot 1
  for: [what, evidence-1]
- id: recover
  bytecode: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  has: "7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"
  says: the code recovers signatures with the OpenZeppelin ECDSA path (the low-s bound)
  for: [what, evidence-1]
- id: executor
  storage: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  slot: "0x1"
  is: "0x0000000000000000000000008d33d13d6fa4d16338d17850f3884442442dce36"
  says: the stored executor at the block
  for: [what]
- id: executor-plain
  code: "0x8d33d13d6fa4d16338d17850f3884442442dce36"
  is: empty
  says: the executor is a plain account today, so its key still recovers
  for: [justification]
- id: set-executor
  call: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  data: "0x1c3c0ea8000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: only the current executor can set the executor (Unauthorized from an outsider)
  for: [justification, action]
- id: set-executor-code
  bytecode: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  has: "803b156119b257"
  says: the setter requires the new executor to hold code (EXTCODESIZE, an EIP-7702 delegation qualifies)
  for: [action]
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

This unverified account answers ERC-1271 isValidSignature by recovering the signer with ecrecover and requiring it to equal the executor it stores. If the executor's account takes real code, its signatures are no longer recovered and every check fails until it stores another executor; an EIP-7702 delegation still recovers, and the setter requires the new executor to hold code, which a delegation does.

## Evidence

- [The account](https://etherscan.io/address/0x3d135d0e71daa45ebcac088d73e5880a9b419533#code) recovers with the OpenZeppelin ECDSA path and compares the recovered address with the executor at slot 1; only the executor can call the setter.

## Reviewer notes

### Mechanism

isValidSignature (0x1626ba7e, the only signature entry) recovers through an inlined OpenZeppelin ECDSA path (the low-s bound against half the order, a STATICCALL to the ecrecover precompile at pc 0x1bd3) and requires the recovered address to equal slot 1 (the byte pattern 600154…1614), reverting otherwise. The setter (0x1c3c0ea8) requires msg.sender to equal the stored executor (slot 1 compared with CALLER) and the new executor to hold code (EXTCODESIZE), then writes slot 1 and emits ExecutorSet(address,address). The executor at the block, 0x8d33d13d…, is a plain account. A real-code executor stops recovering under EIP-8151; a 7702 delegation holds code for the setter and still recovers, so the holder can rotate before or after migrating. The contract also holds owner/transferOwnership, execute, DOMAIN_SEPARATOR and a swap callback.

### Checks

- Header facts at block 26,590,000; row 310 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x21445bee`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #535).
