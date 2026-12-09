---
id: contract-9b6743d1-fixed-signer
format: 2
title: Signed calls stop if this contract's fixed signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; no function is known to replace it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9b6743d128055182c09ae5230d94dae9f79eaa6e#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep SIGNER's account on an EIP-7702 delegation, or deploy a new contract before it takes real code.
evidence_level: onchain
checks:
- id: recover
  bytecode: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  has: "60015afa"
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: signed-tx
  tx: "0x5f3f8bb71e3498a911863b3c4b3107256fcb2beee57bdc258102ebc13629d9fd"
  to: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  ok: true
  says: a real call of 0xfe463611 succeeded; in its trace the precompile returned the signer
  for: [what, evidence-1]
- id: signer
  call: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  fn: "SIGNER()(address)"
  is: "0x05208eb95846a6c32f4e9e89a137ee5317f3e52c"
  says: the signer is 0x0520...e52c
  for: [evidence-2]
- id: signer-code
  code: "0x05208eb95846a6c32f4e9e89a137ee5317f3e52c"
  is: "delegation"
  says: the signer has an EIP-7702 delegation, so it still signs with its key
  for: [justification]
- id: no-1271
  bytecode: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified contract accepts 0xfe463611 calls only with a signature from its SIGNER, an EIP-7702 delegated account,
recovered with ECDSA. SIGNER is fixed in the code, so if that account takes real code, those calls stop for good.

## Evidence

- [A real call](https://etherscan.io/tx/0x5f3f8bb71e3498a911863b3c4b3107256fcb2beee57bdc258102ebc13629d9fd) of 0xfe463611
  recovered SIGNER with the ecrecover precompile.
- [The contract](https://etherscan.io/address/0x9b6743d128055182c09ae5230d94dae9f79eaa6e#readContract) names its signer, an EIP-7702 delegated key.

## Reviewer notes

### Mechanism

The code is unverified; SIGNER, PRIMARY, EXECUTOR and OPERATOR are constants. In the two real calls (both sent by
`0xa18fd8b6`) the precompile returns SIGNER `0x05208eb9`, which is also PRIMARY. Under EIP-8151 a signer whose account
has real code is not recovered; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 230 of the post-snapshot rows (#465, task #534), family `0xe009e2b6`.
- SIGNER has an EIP-7702 delegation and nonce 1,176. The contract holds nothing; sweepToken empties it.

### Questions

- What does 0xfe463611 move (the selector is not public)?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).
