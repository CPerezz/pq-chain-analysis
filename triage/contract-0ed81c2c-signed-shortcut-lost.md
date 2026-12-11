---
id: contract-0ed81c2c-signed-shortcut-lost
format: 2
title: A small module takes signed calls beside direct ones
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b#code
  proxy_of: "0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b"
  copies: 1
  family: "0x34dcd1e55d4e301fed5e7ff45a9ecf01a09fb34cce6090d04a651fed35d10302"
  upgradeable: "no"
  admin: "0xbccbe8af1d71d05f6ea1d9be0e957cad7b487b8f"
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
  bytecode: "0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da"
  has: "732ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b5af4"
  says: the proxy runtime embeds its implementation address as a constant (PUSH20, GAS, DELEGATECALL)
  for:
  - proxy_of
  - upgradeable
- id: eip712
  bytecode: "0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
- id: compare
  bytecode: "0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b"
  has: "161415905038808061023d"
  says: after the recovery the code masks the result to an address and compares it with a caller-supplied argument
  for: [what, evidence-1, evidence-2]
- id: erc1271
  bytecode: "0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b"
  has: "1626ba7e"
  absent: true
  says: the code carries no ERC-1271 isValidSignature branch, so a signer whose account takes real code cannot pass the compare at all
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

This small proxy module recovers a signer beside direct functions; a signer whose account takes real code loses the signed paths.

## Evidence

- The [proxy bytecode](https://etherscan.io/address/0x0ed81c2c08a07ab3ba4eaeb060e91acd39acf0da#code) embeds its implementation address as a constant.
- The [implementation bytecode](https://etherscan.io/address/0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b#code) masks the recovered address and compares it with a caller-supplied argument.

## Reviewer notes

### Mechanism

An unverified proxy whose runtime embeds its implementation 0x2ebd76516c9e22ed17c61bf6c0ac0c0e8154c91b as a constant and dispatches to it. The implementation decompiles to a recovery helper (0x19045a25, ecrecover with the 65-byte and EIP-2 checks) and a signed entry (0x60843031) that requires the signer's account to hold code. The bytes after the recovery mask the result to an address and run an EQ against a caller-supplied argument (error 0x2e9aba93 on mismatch), so the expected signer is named in the call: the compare target is whoever the caller passes, which the signed entry's higher-level context is supposed to pin. No ERC-1271 branch exists, so a signer account that takes real code cannot pass. Path state at the block: live as far as its read guards go — the entry's only read guard is the signer-account code-presence check, and no flag, cap or window guard was found on the path.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The proxy runtime embeds the implementation address as a constant (PUSH20, GAS, DELEGATECALL): no implementation slot, no upgrade path.
- The compare bytes above sit after the recovery and before the revert, with no storage read between.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: proxy_of read from the proxy runtime's embedded implementation constant; upgradeable set from the same read. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-10: read the recovery helper and the entry at the block; the compare is against a caller-supplied address with no storage read between. parithosh:01a25b36-9d47 (Zhipu (GLM)).
