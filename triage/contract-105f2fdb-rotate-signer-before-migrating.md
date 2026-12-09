---
id: contract-105f2fdb-rotate-signer-before-migrating
format: 2
title: "Signed operations stop for allowed signers whose accounts take real code"
status: candidate
severity: "INFORMATIONAL"
justification: "Operations verify against a stored allowed-signer map; only the owner grants or revokes it."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x105f2fdb5bf29842fb96c34593716bedddc7b5ef"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x105f2fdb5bf29842fb96c34593716bedddc7b5ef#code
  proxy_of: "0x0f63f87797ce39c5f846a20eb80bd7dcaf809b7e"
  copies: 6
  family: "0xe4092722ff051393fecd466f71c0b7f3d7f5d8fcb8032b9eb5723ddc17213a61"
  upgradeable: "yes"
  admin: "0x477ecb7b245d45f904a15e6d4263b177bf2806d0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Re-grant a signer whose account will take real code, or replace it, before the account migrates."
evidence_level: "bytecode"
checks:
- id: owner
  call: "0x105f2fdb5bf29842fb96c34593716bedddc7b5ef"
  fn: owner()(address)
  is: "0x477ecb7b245d45f904a15e6d4263b177bf2806d0"
  says: one owner manages the account
  for: [justification, action]
- id: allowed
  call: "0x105f2fdb5bf29842fb96c34593716bedddc7b5ef"
  data: "0x114a8819000000000000000000000000477ecb7b245d45f904a15e6d4263b177bf2806d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the owner is an allowed signer at the block
  for: [what]
- id: bytecode
  bytecode: "0x0f63f87797ce39c5f846a20eb80bd7dcaf809b7e"
  has: 82805260015afa
  says: the runtime calls the ecrecover precompile on operation signatures
  for: [what, evidence-1]
- id: foreign
  call: "0x105f2fdb5bf29842fb96c34593716bedddc7b5ef"
  data: "0xa1964390000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000003e8"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: an operation from an outside caller is refused
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
---

## What happens

This operation account executes signed operations only from addresses in its stored allowed-signer map, which the owner manages. An allowed signer whose account takes real code stops verifying; the owner can re-grant or replace the entry.

## Evidence

- [The account](https://etherscan.io/address/0x0f63f87797ce39c5f846a20eb80bd7dcaf809b7e#code) recovers operation signatures and looks the signer up in a storage map.
- [getSignerAllowed](https://etherscan.io/address/0x105f2fdb5bf29842fb96c34593716bedddc7b5ef#readContract) reports the owner as allowed at the block.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of an operation account. Executed operations (selector 0xa1964390) carry a signature that the runtime recovers with the ecrecover precompile and accepts from an address in the stored allowed-signer map, which getSignerAllowed reports; the owner manages the map and the custom entry point. Under EIP-8151 an allowed signer whose account has real code stops verifying; the owner can re-grant or replace the entry, so the account's signed operations pause until then.

### Checks

- Header facts at block 26,590,000; row 208 of the post-snapshot proxy rows (#524, task #559), family `0xe4092722`, 6 addresses of the sweep run this code.


### Questions

- The runtime also reads Arbitrum's chain id (0xa4b1) and ArbSys in its operation paths; whether the signed path runs on mainnet at all was not settled.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).