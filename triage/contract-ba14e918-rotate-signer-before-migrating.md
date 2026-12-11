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
action: Rotate saleSigner with the owner-gated setSaleSigner setter before the current key's account takes real code.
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
  says: the logic never pushes the plain isValidSignature selector; the helper asks ERC-1271 only the address an outside call names
  for:
  - what
  - evidence-1
- id: no-1271-build
  bytecode: '0xe5849b17242850cec05b57665bfeb1c5a9f8d35c'
  has: 630b135d3f60e11b
  says: the logic builds the ERC-1271 selector by the OpenZeppelin 5.6 shift, which the plain-selector absence does not cover
  for:
  - notes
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
- id: setter-tx
  tx: '0xc5a98c98deade6f403853ee32c087990d8c9ab390d2e90d9dbf5aaf7a9dfbef3'
  to: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  ok: true
  says: the owner set the current saleSigner through setSaleSigner on 2026-12-06
  for:
  - action
- id: setter-gated
  call: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  fn: setSaleSigner(address)()
  args:
  - '0x90d451015ee4f4e5759618a5c97d1ecabcff7b0f'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a non-owner's setSaleSigner reverts, so only the owner can rotate the signer
  for:
  - action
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
- id: entry-owner-gate
  call: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  data: '0x5043d3ea00000000000000000000000000000000000000000000000000000000000001040000000000000000000000000000000000000000000000000000000000000124000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000144000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0x82b42900'
  at: 26590000
  says: the only entry to the recovery helper reverts Unauthorized for any caller but the owner
  for:
  - what
  - notes
- id: entry-owner-passes
  call: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  data: '0x5043d3ea00000000000000000000000000000000000000000000000000000000000001040000000000000000000000000000000000000000000000000000000000000124000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000144000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x346a259d7232249861d2372c55a13aec438017bf'
  reverts_with: '0xce09c715'
  at: 26590000
  says: from the owner the entry runs past its guards and the first dependency call refuses the probe
  for:
  - what
  - notes
- id: dep-refuses
  call: '0x2853d8ddabf1d172104447942448c6a23762bb43'
  data: '0x54be1ad600000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000100000000000000000000000000ba14e91804ae0407f8010ac9a58e3138340e2d7b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000051aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040101010100000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0xce09c715'
  at: 26590000
  says: the dependency's first answer reverts for a well-shaped probe with an 81-byte blob, and it reads no storage
  for:
  - notes
- id: sale-slot-804
  storage: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  slot: '0x8f5347fbd5236ebfa53d59e03d9725b9b6dc4236b6416fe74c62beecac8f6804'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 26590000
  says: the namespaced mapping the entry reads before the dependency call is empty
  for:
  - notes
- id: operator-slot-813
  storage: '0xba14e91804ae0407f8010ac9a58e3138340e2d7b'
  slot: '0x8f5347fbd5236ebfa53d59e03d9725b9b6dc4236b6416fe74c62beecac8f6813'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 26590000
  says: the operator slot the unlock arm reads is unset at the block
  for:
  - notes
- id: entry-5043
  bytecode: "0xe5849b17242850cec05b57665bfeb1c5a9f8d35c"
  has: "635043d3ea"
  says: "the logic's dispatcher routes 0x5043d3ea"
  for: [notes]
- id: helper-call
  bytecode: "0xe5849b17242850cec05b57665bfeb1c5a9f8d35c"
  has: "5b61289b935061432356"
  says: "the path of 0x5043d3ea jumps into the recovery helper at 0x4323 (at 0x2897), its only caller"
  for: [notes]
- id: signer-eq
  bytecode: "0xe5849b17242850cec05b57665bfeb1c5a9f8d35c"
  has: "5b7f8f5347fbd5236ebfa53d59e03d9725b9b6dc4236b6416fe74c62beecac8f6814546001600160a01b031614"
  says: "the helper compares the recovered address with the saleSigner slot"
  for: [what, evidence-1, notes]
- id: erc1271-build
  bytecode: "0xe5849b17242850cec05b57665bfeb1c5a9f8d35c"
  has: "630b135d3f60e11b"
  says: "the code builds the ERC-1271 selector 0x1626ba7e by a shift, so the plain selector is absent"
  for: [notes]
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a263b9-2bed-7579-97e8-1379b0874ebe, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery helper's only entry is owner-gated and its dependency refused every probed input at the block; the saleSigner comparison is plain ECDSA (checks)"
  claims: "cefa554c46ceed6101f8bac4ccdc4f575f2238e7399a0dc2cceb6ab9e717e2b3"
related: []
---

## What happens

This LayerZero sale contract accepts a signature ECDSA recovers as its stored saleSigner key, with no ERC-1271 path for that key. The check is dormant at the block: no tested call reaches it. If that key's account takes real code, the calls it signs stop until the owner replaces it.

## Evidence

- The [logic](https://etherscan.io/address/0xe5849b17242850cec05b57665bfeb1c5a9f8d35c#code) compares an ecrecover result with the stored saleSigner 0x90d4...7b0f; it never asks that key for ERC-1271.
- The owner 0x346a...17bf can upgrade the [contract](https://etherscan.io/address/0xba14e91804ae0407f8010ac9a58e3138340e2d7b#code).

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xe5849b17. The sweep found an ecrecover result compared with a stored address; the key is saleSigner (0x90d4...7b0f), returned by saleSigner() and held in the namespaced slot 0x8f5347fb...8f6814, which the logic embeds next to its ecrecover comparison (helper at 0x4349-0x44c0, ecrecover at 0x444f). Before its 65-byte length check the helper loads an address from a computed slot and tests EXTCODESIZE. setSaleSigner (0x5931babf) is Ownable-gated; the owner set the current key on 2026-12-06. Under EIP-8151 a key whose account has real code is not recovered.

The recovery helper's only caller is the entry 0x5043d3ea (bytes, bytes, five uint256, bytes), jumping into it at 0x2897. The entry is owner-gated like the setter: a non-owner reverts Unauthorized (0x82b42900) before any state read. From the owner the arm reads the namespaced slots ...6813 (zero) and ...6804 (an empty mapping), then calls its dependency 0x2853d8dd...bb43: first 0x54be1ad6, a pure validator (no SLOAD in its runtime) that requires an exactly 81-byte first blob and reverts 0xce09c715 for every input probed, then 0x72746372, which returns the digest to sign.

### Checks

- EIP-1967 slot at the block: 0xe5849b17...; owner() 0x346a...17bf; the namespaced slot holds 0x90d4...7b0f. Disassembly: the slot constant appears once, inside the helper; the compare masks 20 bytes and EQs against the recovered address.
- Sweep at the block of all 54 compared selectors, seven shapes each, plus unlock(bytes) (operator-gated through slot ...6813): only the setter and unlock's arm touch the slot; no ecrecover. Replay of the 14 historical transactions at their own blocks: none reaches the helper.
- Fork run at the block: 0x5043d3ea from a non-owner reverts Unauthorized before the first state read; from the owner it reaches the first dependency STATICCALL and reverts 0xce09c715 inside it (checks). The dependency probed directly with an 81-byte first blob reverts 0xce09c715 and reads no storage; a 65-byte blob fails its length check the same way (checks). No check re-runs the fork.

### History

- 2026-12-09: scaffolded; judged from bytecode (task #558, row 106).
- 2026-12-10: read the recovery cluster; swept 54 selectors, unlock and 14 past transactions: none reaches the ecrecover. Path dormant; setter and upgrade live.
- 2026-12-11: second reading for #1640: the carrying entry is 0x5043d3ea; its helper sends ERC-1271 only to the address an outside call names. Stays a candidate.
- 2026-12-11: skylenet:01a263b9 (Z.ai GLM) fork-ran the entry: owner-gated, the dependency call reverts for every probed input and reads no storage. Question narrowed to the 81-byte blob.

### Questions

- Which 81-byte first blob the dependency's 0x54be1ad6 accepts: it reads no chain state and no call of 0x5043d3ea exists on chain to copy, so no check settles it. One read: a blob the project's tooling produces, replayed at the block.

