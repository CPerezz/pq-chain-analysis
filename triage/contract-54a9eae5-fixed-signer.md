---
id: contract-54a9eae5-fixed-signer
format: 2
title: The escrow's ERC-1271 answers only its owner key, which no function replaces
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner key's account takes real code; the key is fixed in the code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  name:
  project:
  label:
  code: decompiled
  code_url: code/d4f893e412c2ac8a271997910b73b56ab0ace9348b91c49d504e1970a7e8feea.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x08a767e9f353461d98447dc06471836f72fbd155"
value:
  usd: 1
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a replacement naming a fresh key, and move to it, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: owner-constant
  bytecode: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  has: 7f00000000000000000000000008a767e9f353461d98447dc06471836f72fbd155
  says: the owner 0x08a767e9 is written into the runtime code, the comparison target of the recovery
  for: [what, justification, evidence-1]
- id: signed-other-key
  call: "0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923"
  data: "0x1626ba7e000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  is: "0xffffffff00000000000000000000000000000000000000000000000000000000"
  says: a 65-byte signature by another key returns the ERC-1271 invalid value, not the magic
  for: [what, evidence-2]
- id: owner-account
  code: "0x08a767e9f353461d98447dc06471836f72fbd155"
  is: empty
  says: the owner account has no code today
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-5f1b-756c-ab81-1de2596ade05 (Claude)"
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

This unverified contract answers its signature check only for the key constant written into its code: it
recovers ECDSA and compares the recovered address with that constant. If that account takes real code, the
check stops answering valid; no function changes the constant.

## Evidence

- [The decompiled code](code/d4f893e412c2ac8a271997910b73b56ab0ace9348b91c49d504e1970a7e8feea.sol) recovers the signer and compares it with the constant written
  into the runtime code (the owner 0x08a767e9; row 227's decompile renders the comparison explicitly).
- [The contract](https://etherscan.io/address/0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923#code) is unverified; its constants name its protocol's
  contracts.

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows isValidSignature (0x1626ba7e) requiring a 65-byte
signature, recovering with the ecrecover precompile, and requiring `recovered == owner` (0x08a767e9, a PUSH32
constant; the decompile renders the comparison explicitly), otherwise returning 0xffffffff. setAllowance and sweep
carry the other paths; nothing writes the constant.

### Checks

- Header facts at block 26,590,000; row 227 of the post-snapshot rows (#465, task #534), family `0xd4f893e4`.
- The owner 0x08a767e9 is an account without code at the block; the break needs its account to take real code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728); the handoff's "whose key" question answered from the
  decompile: the constant owner 0x08a767e9.
