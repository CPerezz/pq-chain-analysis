---
id: contract-8fd93633-rotate-signer-before-migrating
format: 2
title: Contract's co-signed calls stop if a stored signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the pinned signer cannot be swapped out, so the stop is permanent.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8fd93633233b7d1a7ee95b1db931960779337054"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8fd93633233b7d1a7ee95b1db931960779337054#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Keep the pinned signer''s account free of contract code: the setter refuses it and the one-shot configuration cannot run again.'
evidence_level: trace
checks:
- id: modules
  bytecode: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  has: 0133e97c97fa96dcae1cf24461bf440e4d1e9a45
  says: the contract's code names the module 0x0133e97c that its signed call delegates to
  for:
  - what
- id: signed-call
  tx: '0x6632b984975e56513d7e48716125139b610b934184feab0b323959f006df180d'
  to: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  ok: true
  says: a signed call 0xbddcbc1e succeeded; its call trace shows two ecrecover results, 0x108070a4 and 0xaec25aa2
  for:
  - what
  - evidence-1
  - notes
- id: signer-set
  logs: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  topic: '0x75a49e957f43d95592091951b766351cc4707650952d75eaeb9ea17c17867bb8'
  topics:
  - '0x000000000000000000000000108070a4c32ac94f31205b23bc5c70239782461c'
  from: 26515143
  to: 26515143
  count: 1
  says: the contract recorded 0x108070a4 as an enabled signer at setup
  for:
  - what
  - evidence-1
- id: signer-a-code
  code: '0x108070a4c32ac94f31205b23bc5c70239782461c'
  is: empty
  says: the first signer's account has no code today
  for:
  - justification
- id: signer-b-code
  code: '0xaec25aa2fc1159317ea7a75f28a731823e3a64fc'
  is: empty
  says: the second signer's account has no code today
  for:
  - justification
- id: no-1271
  bytecode: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  has: 1626ba7e
  absent: true
  says: the contract never names isValidSignature
  for:
  - what
- id: no-1271-module
  bytecode: '0x0133e97c97fa96dcae1cf24461bf440e4d1e9a45'
  has: 1626ba7e
  absent: true
  says: the signing module never names isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: admin-role
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  is: true
  says: 0xf7a915b7 holds the default admin role
  for:
  - action
  - evidence-2
- id: set-admin
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x5e6d7110000000000000000000000000108070a4c32ac94f31205b23bc5c70239782461c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  is: 0x
  says: the admin can call the signer setter 0x5e6d7110
  for:
  - justification
  - action
  - evidence-2
- id: set-other
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x5e6d7110000000000000000000000000108070a4c32ac94f31205b23bc5c70239782461c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0xe2517d3f'
  says: anyone without the role is refused
  for:
  - action
  - evidence-2
- id: co-sign-log
  logs: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  topic: '0x97a030b82e42c147dc6a653e582559de2045218537577a6e4255e094463669ea'
  topics:
  - '0x000000000000000000000000dad0356a6a240acc7b490884598b5bac038af111'
  from: 26531782
  to: 26531782
  min: 1
  says: the co-signed call records a timestamped entry about its subject address; the traced call moved no value
  for:
  - notes
- id: pinned-slot
  storage: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  slot: '0x2dd208e12cf7497f9cd891edc67712ac58ad12a18d4d425a8397af83dd6a7005'
  is: '0x000000000000000000000001aec25aa2fc1159317ea7a75f28a731823e3a64fc'
  says: the fixed slot the signer setter guards on holds the pinned signer 0xaec25aa2 with a flag byte above it
  for:
  - what
  - notes
- id: pinned-disable
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x5e6d7110000000000000000000000000aec25aa2fc1159317ea7a75f28a731823e3a64fc0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  reverts_with: '0x77576900'
  says: the admin's setter refuses to disable the pinned signer with SameSigner
  for:
  - what
  - justification
  - action
  - evidence-3
- id: pinned-enable
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x5e6d7110000000000000000000000000aec25aa2fc1159317ea7a75f28a731823e3a64fc0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  reverts_with: '0x77576900'
  says: the admin's setter refuses to enable the pinned signer with SameSigner
  for:
  - what
  - justification
  - action
- id: swap-other
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x5e6d7110000000000000000000000000108070a4c32ac94f31205b23bc5c70239782461c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  is: 0x
  says: the admin can disable the other signer, so the swap path is open for it alone
  for:
  - what
  - action
- id: config-call
  tx: '0x3c26d67819247ff8b283871a059598c45240cccf39676535b17efd38f57c6f55'
  to: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  ok: true
  says: the one-shot configuration ran at setup and its calldata names 0xaec25aa2 as its fourth address
  for:
  - evidence-3
  - notes
- id: config-spent
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x1a047d3f0000000000000000000000002f0f844c566df08b3042ba99e8b69449b11d2cbe000000000000000000000000000000000022d473030f116ddee9f6b43ac78ba3000000000000000000000000e35141b2881c6a56c0e988a1e8b68abcc69fa5a5000000000000000000000000aec25aa2fc1159317ea7a75f28a731823e3a64fc0000000000000000000000000000000000000000000000000000000000015180000000000000000000000000000000000000000000000000000000000000c4e00000000000000000000000000000000000000000000000000000000000000258'
  from: '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  reverts_with: '0x11b61b6a'
  says: replaying the original configuration at the block reverts AlreadyConfigured, so nobody can rewrite the pinned signer
  for:
  - what
  - justification
  - action
  - evidence-3
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L6610
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: record-entry-role
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x0f0a3433000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000440000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0xe2517d3f00000000000000000000000000000000000000000000000000000000dead111187b06b2de9d95f5176a73924c43c23f09636c30ba953fd8b3a868a60cb97fe6d'
  at: 26590000
  says: the record-writing entry 0x0f0a3433 refuses a caller without AccessControl role 0x87b06b2d...fe6d
  for:
  - what
  - notes
- id: record-entry-role-holder
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x0f0a3433000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000440000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbce0e4fb3831078cb188d82a0680cf951b3836b1'
  reverts: true
  at: 26590000
  says: the same call from a role holder passes the role gate and fails later on the payload shape
  for:
  - notes
- id: role-flag
  storage: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  slot: '0xc44fb5c6f477dc7107a61e0d1aa4af4f231760c3e5d4e972f420825c40df1709'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  at: 26590000
  says: the gate flag the role helper reads, at keccak(holder ++ role id), is set for 0xbce0e4fb
  for:
  - notes
- id: grants
  logs: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x87b06b2de9d95f5176a73924c43c23f09636c30ba953fd8b3a868a60cb97fe6d'
  from: 26515143
  to: 26515200
  count: 4
  says: role 0x87b06b2d...fe6d was granted exactly four times, at setup, to 0xbce0e4fb, 0x2cccb6c7, 0xf6fcee9c and 0xb5694816
  for:
  - notes
sources:
- who: "skylenet:T-01a25c2a-91a3-73fa-85c0-fa914438ea25 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a263b9-2bed-7579-97e8-1379b0874ebe, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block: the co-signers are ECDSA-recovered, the pinned signer cannot be replaced, and the second writer's entries are role-gated (checks)"
  claims: "deef5e8d63d31845330fbb0a9311275cb2c942d25c8c8328e2af5639d07f9d84"
related: []
---

## What happens

This contract runs calls co-signed by two stored signer keys, each recovered with ECDSA and no ERC-1271 path. The path is live: both signer accounts hold no code. If a signer's account takes real code, those calls stop; the admin can swap one signer out, but the pinned one cannot be replaced.

## Evidence

- A [signed call](https://etherscan.io/tx/0x6632b984975e56513d7e48716125139b610b934184feab0b323959f006df180d) recovered signers 0x108070a4 and 0xaec25aa2, both accounts without code.
- The [contract](https://etherscan.io/address/0x8fd93633233b7d1a7ee95b1db931960779337054#code) lets only its admin 0xf7a915b7 call the signer setter; others are refused.
- The [initial configuration](https://etherscan.io/tx/0x3c26d67819247ff8b283871a059598c45240cccf39676535b17efd38f57c6f55) set the pinned signer; replayed it reverts AlreadyConfigured and the setter refuses it both ways.

## Reviewer notes

### Mechanism

The contract's code names unverified modules it delegates to by function (0x0133e97c, 0xd1ee1148, 0x5033b62d, 0xf2999450, 0x5e207ea0, 0xe5ffddd0). In the traced call 0xbddcbc1e (755 calls in the 151,000 blocks before it) module 0x0133e97c recovered 0x108070a4 and 0xaec25aa2; call 0xdcf230c9 recovered the same two. The traced call moves no value: one event and three writes. The pinned signer sits in the fixed slot 0x2dd2...7005, where the setter's entry in module 0xd1ee1148 reverts SameSigner (0x77576900) both ways and the one-shot configuration cannot rerun (0x11b61b6a). Under EIP-8151 a signer whose account has real code is not recovered; an EIP-7702 delegation still recovers.

The two other entries that write the record slot, 0x17e094a3 and 0x0f0a3433, are role-gated first: their arms check a flag at keccak(caller ++ role id), the storage role id 0xcd626e66...e7b7, the public role 0x87b06b2d...fe6d, and revert AccessControlUnauthorizedAccount otherwise. That role was granted exactly four times, at setup, to 0xbce0e4fb, 0x2cccb6c7, 0xf6fcee9c and 0xb5694816. The flows then delegate through modules 0xf2999450, 0x5033b62d, 0xe5ffddd0 and 0x0133e97c; the record-writing entry they reach there (0x18cce055) holds no caller check and no ecrecover of its own. Neither the contract nor that module makes a direct ecrecover call (the traced call's two ecrecover results happen deeper in the tree).

### Checks

- eth_getCode at the block: 22,251 bytes; proxy and clone slots empty; unverified anywhere. callTracer of 0x6632b984 read on an archive node (not re-run by a check); its prestate diff: no balance change, one event, three writes.
- Disassembly of the contract and its modules for the pinned-slot constant: six load sites, two write sites, nothing else stores to it.
- This reading: the role helper at pc 19429 hashes (CALLER ++ 0xcd626e66...) and SLOADs it; the flag reads 1 only for the four setup-granted accounts (checks). 0x0f0a3433 from a non-holder reverts AccessControlUnauthorizedAccount; from a holder it passes the gate and fails on the payload (checks). No STATICCALL in the contract or that module is fed the ecrecover precompile (disassembly).

### History

- 2026-12-09: scaffolded; judged from bytecode and two traced calls (#558).
- 2026-12-10: answered #1146: pinned signer refused both ways, configuration one-shot, call moves no value.
- 2026-12-11: second reading for #1640: a second record writer found; stays a candidate.
- 2026-12-11: skylenet:01a263b9 (Z.ai GLM): the second writer's entries are role-gated, four setup holders; the record entry they reach has no caller check and no ecrecover. Question narrowed.

### Questions

- Whether the two role-gated entries also pass a signature check in the modules after their role gate: the record write they reach has no caller check and no ecrecover, and no call of either exists on chain. One read: replay one call from a role holder, whose payload shape only the project's tooling makes.

