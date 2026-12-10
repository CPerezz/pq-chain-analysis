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
- id: signer-slot
  storage: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  slot: '0x8f5347fbd5236ebfa53d59e03d9725b9b6dc4236b6416fe74c62beecac8f6814'
  is: '0x00000000000000000000000090d451015ee4f4e5759618a5c97d1ecabcff7b0f'
  says: the namespaced slot the recovery path reads holds the saleSigner 0x90d4...7b0f
  for:
  - what
  - notes
- id: slot-constant
  bytecode: '0xe5849b17242850cec05b57665bfeb1c5a9f8d35c'
  has: 8f5347fbd5236ebfa53d59e03d9725b9b6dc4236b6416fe74c62beecac8f6814
  says: the logic embeds that namespaced slot's constant next to its ecrecover comparison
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

The address is an EIP-1967 proxy for unverified logic 0xe5849b17. The bytecode sweep of #524 found an ecrecover result compared with a stored address; the stored key is saleSigner (0x90d4...7b0f). saleSigner() returns that key as a constant, and the same key sits in the namespaced slot 0x8f5347fb...8f6814, which the logic embeds as a constant next to its ecrecover comparison (helper cluster at 0x4349-0x44c0, with a real ecrecover at 0x444f: PUSH32 slot, SLOAD, AND, EQ against the recovered address). The logic has no isValidSignature call. No dispatcher arm reaches the recovery cluster statically (stack-based jumps) and no live transaction in the 90 days before the block used the signature path: the 17 logs in the 90-day window came through selectors 0x467d5fc9, 0xf0dcc8e3, 0x4febf872, 0x4f1ef286 and pause/unpause, none of which reach ecrecover. The logic has no error strings and no ERC-1271 bytes; its two external dependencies (0x2853d8ddabf1d172104447942448c6a23762bb43 and 0x11780b940f7c02c8d1fc72af7e414b853b515c58) are unverified on Sourcify. Under EIP-8151 a key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 82 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xe5849b17242850cec05b57665bfeb1c5a9f8d35c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x346a259d7232249861d2372c55a13aec438017bf
- Sourcify/Blockscout for 0xba14e91804ae0407f8010ac9a58e3138340e2d7b: not verified
- Sourcify/Blockscout for 0xe5849b17242850cec05b57665bfeb1c5a9f8d35c: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: holds nothing priced; saleSigner 0x90d4...7b0f has no code.
- eth_getStorageAt(namespaced slot) at block 26,590,000: 0x90d451015ee4f4e5759618a5c97d1ecabcff7b0f.
- Disassembly of the runtime bytecode: the constant 0x8f5347fb...8f6814 appears once, inside the recovery cluster; the cluster's compare loads that slot, masks 20 bytes and EQs against the recovered address.
- eth_getLogs over the 90 days to the block, paged in 30,000-block ranges (17 logs): every emitter is the proxy; the traced selectors do not reach the recovery cluster.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 106).
- 2026-12-10: read the recovery cluster from bytecode (real ecrecover at 0x444f comparing the namespaced signer slot), traced the 90-day logs; the carrying entry stays unidentified, so the card stays a candidate with the question narrowed.

### Questions

- Which entry carries the ecrecover comparison of the namespaced signer slot 0x8f5347fb...8f6814? The dispatcher reaches the cluster only through stack-based jumps, and no live call in the 90 days before the block used it.
