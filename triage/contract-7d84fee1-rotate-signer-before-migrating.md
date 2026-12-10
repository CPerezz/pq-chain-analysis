---
id: contract-7d84fee1-rotate-signer-before-migrating
format: 2
title: Module accounts' ERC-1271 signatures stop when a stored signer takes code
status: candidate
severity: INFORMATIONAL
justification: The signature check trusts stored keys; a live owner can set another before a holder migrates.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7d84fee1ff55e7b8c5e3e9e26f3d947b02556999"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0x303a66801177d08b3cf70b9fee51c7c8d01e408a3ef16fee3cffd2bd6a883c29.sol
  proxy_of: "0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7"
  copies: 3
  family: "0x303a66801177d08b3cf70b9fee51c7c8d01e408a3ef16fee3cffd2bd6a883c29"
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
action: Set a replacement key before the current signer key's account takes code.
evidence_level: bytecode
checks:
- id: eip712
  bytecode: "0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7"
  has: "60015afa"
  says: the implementation staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
- id: sig-selector
  bytecode: "0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7"
  has: "1626ba7e"
  says: the implementation dispatches the ERC-1271 isValidSignature selector
  for: [what]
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

This ERC-1967 module account checks ERC-1271 signatures by recovering a signer and requiring it among the account's stored authorised keys. A signer key whose holder's account takes real code stops recovering until a replacement key is set.

## Evidence

- The implementation's [bytecode](https://etherscan.io/address/0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7#code) carries the ERC-1271 selector and calls the ecrecover precompile.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of an unverified module implementation 0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7, decompiled under code/ (heimdall 0.9.2). The implementation dispatches isValidSignature (0x1626ba7e), whose decompiled body parses a signature with a packed expiry word, staticcalls the ecrecover precompile (60015afa), and compares the recovered signer against a stored authorisation (an AccountUnauthorized error and a stored-contract staticcall at 0x4f6fea29 appear beside it). Setter functions write the authorisation; the account also exposes an upgrade path (0x4f1ef286, UUPS-shaped) and a transfer of native balance to msg.sender. Which stored key or registry the recovered address is finally matched against was not fully established from the decompilation.

### Checks

- Header facts: the family counts 3 addresses running this implementation at block 26,590,000; this one is the first row in file order and holds nothing.
- Questions: the exact stored comparison the recovered signer must pass, and who can write it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
