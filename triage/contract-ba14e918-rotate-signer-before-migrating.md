---
id: contract-ba14e918-rotate-signer-before-migrating
format: 2
title: Sale contract's signed purchases stop if its sale signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key's holder moves its account to real code; the owner can upgrade the contract first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xba14e91804ae0407f8010ac9a58e3138340e2d7b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xba14e91804ae0407f8010ac9a58e3138340e2d7b#code
  proxy_of: "0xe5849b17242850cec05b57665bfeb1c5a9f8d35c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x346a259d7232249861d2372c55a13aec438017bf"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace saleSigner, by a setter or an upgrade, before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e5849b17242850cec05b57665bfeb1c5a9f8d35c'
  says: the EIP-1967 slot names the logic 0xe5849b17
  for:
  - what
- id: signer
  call: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  fn: saleSigner()(address)
  is: '0x90d451015ee4f4e5759618a5c97d1ecabcff7b0f'
  says: the contract stores one saleSigner, 0x90d4...7b0f
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0x90d451015ee4f4e5759618a5c97d1ecabcff7b0f'
  is: empty
  says: that key's account has no code today
  for:
  - justification
- id: no-1271
  bytecode: '0xe5849b17242850cec05b57665bfeb1c5a9f8d35c'
  has: 631626ba7e
  absent: true
  says: the logic never calls isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L1134
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
  - evidence-1
- id: upgrade-owner
  call: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0xe5849b17242850cec05b57665bfeb1c5a9f8d35c'
  - 0x
  from: '0x346a259d7232249861d2372c55a13aec438017bf'
  is: []
  says: the owner can upgrade the logic
  for:
  - justification
  - action
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This LayerZero sale contract trusts one stored saleSigner key, recovered with ECDSA. If that key's account takes real code, the calls it signs stop until the owner replaces it. An EIP-7702 delegation keeps working.

## Evidence

- The [logic](https://etherscan.io/address/0xe5849b17242850cec05b57665bfeb1c5a9f8d35c#code) compares an ecrecover result with the stored saleSigner 0x90d4...7b0f, with no ERC-1271 path.
- The owner 0x346a...17bf can upgrade the [contract](https://etherscan.io/address/0xba14e91804ae0407f8010ac9a58e3138340e2d7b#code).

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xe5849b17. The bytecode sweep of #524 found an ecrecover result compared with a stored address; the stored key is saleSigner (0x90d4...7b0f). The logic has no isValidSignature call. No signed transaction was found to trace in the 20,000 blocks before the block. Under EIP-8151 a key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 82 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xe5849b17242850cec05b57665bfeb1c5a9f8d35c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x346a259d7232249861d2372c55a13aec438017bf
- Sourcify/Blockscout for 0xba14e91804ae0407f8010ac9a58e3138340e2d7b: not verified
- Sourcify/Blockscout for 0xe5849b17242850cec05b57665bfeb1c5a9f8d35c: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: holds nothing priced; saleSigner 0x90d4...7b0f has no code.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 106).

### Questions

- Which call does saleSigner sign, and what does it move or gate? The logic is unverified and no signed call was traced.
