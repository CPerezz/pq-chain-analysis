---
id: contract-0d1e2708-rotate-signer-before-migrating
format: 2
title: Account's signed calls stop if its owner key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code; nothing is taken and the account holds nothing.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7#code
  proxy_of: "0xdbe66c2fae4f6a47082dfd6df93cd4a17b793e42"
  copies: 6
  family: "0x3599f0a8028dba7df2b10951c14cab3918a74889b7b7dd7398b2f069b83766a5"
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
action:
evidence_level: trace
checks:
- id: impl-slot
  storage: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000dbe66c2fae4f6a47082dfd6df93cd4a17b793e42'
  says: the EIP-1967 slot names the logic 0xdbe66c2f
  for:
  - what
- id: inner-logic
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  fn: logic()(address)
  is: '0xa40dD457422Fc22be05d1a9D1DD73Af616a2C016'
  says: the account names a second logic 0xa40dd457, which its logic delegates to
  for:
  - what
  - notes
- id: owner
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  fn: owner()(address)
  is: '0x5addB9C41b71C3E16e371C7330913358BA4CcA41'
  says: the account stores one owner key, 0x5addb9c4
  for:
  - what
  - evidence-1
- id: owner-code
  code: '0x5addb9c41b71c3e16e371c7330913358ba4cca41'
  is: empty
  says: the owner's account has no code today
  for:
  - justification
- id: no-1271-logic
  bytecode: '0xdbe66c2fae4f6a47082dfd6df93cd4a17b793e42'
  has: 1626ba7e
  absent: true
  says: the first logic never pushes the plain isValidSignature selector (it builds it by the shift, see outer-erc1271-build)
  for:
  - what
- id: no-1271-inner
  bytecode: '0xa40dd457422fc22be05d1a9d1dd73af616a2c016'
  has: 1626ba7e
  absent: true
  says: the second logic never names isValidSignature, so the owner's own recovery is ECDSA only
  for:
  - what
  - evidence-1
- id: signed-call
  tx: '0xcf7d3352053f1103701ab7f5ac73ba51de8f73b822340a63c757c5cdf5c84af7'
  to: '0x9a370246c6384a6ca27aee4c9cf1459d874c9096'
  ok: true
  says: the owner's call through router 0x9a370246 succeeded; its call trace shows the account recovering the owner key
  for:
  - what
  - evidence-2
  - notes
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L1268
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for:
  - what
- id: family
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-families.tsv#L86
  says: six accounts run this code, the family of this one
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: handler-window
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0xd955ae4f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a400000000000000000000000000000000000000000000000000000000000000c40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5addb9c41b71c3e16e371c7330913358ba4cca41'
  reverts_with: '0x203d82d8'
  at: 26590000
  says: the outer handler 0xd955ae4f runs for the owner and reverts on its timestamp-window check when the instruction is stale
  for:
  - notes
- id: handler-successor-slot
  bytecode: '0xdbe66c2fae4f6a47082dfd6df93cd4a17b793e42'
  has: 5e13cf88e962784cfce2e9f2a13554b7867a5217fe5c03a1c5c3ee2222d21d04
  says: the handler's only SSTORE writes the namespaced slot ...21d04, beside the owner slot ...21d00 and the registry ...21d01
  for:
  - notes
- id: owner-writer-gate
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0x69715f2a000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0x5cc94ca0'
  at: 26590000
  says: the module entry that writes the owner slot refuses a stranger, the owner key and the sibling alike
  for:
  - notes
- id: outer-erc1271-build
  bytecode: '0xdbe66c2fae4f6a47082dfd6df93cd4a17b793e42'
  has: 630b135d3f60e11b
  says: the outer logic builds the ERC-1271 selector by the OpenZeppelin 5.6 shift, which the plain-selector absence does not cover
  for:
  - notes
- id: module-erc1271-build
  bytecode: '0x08c641fa636d2598e39d90a4e763598bb4853fda'
  has: 630b135d3f60e11b
  says: the module too carries an ERC-1271-only checker (a signer with code is asked, one without is refused)
  for:
  - notes
- id: no-1271-inner-build
  bytecode: '0xa40dd457422fc22be05d1a9d1dd73af616a2c016'
  has: 630b135d3f60e11b
  absent: true
  says: the inner logic builds the ERC-1271 selector neither plainly nor by the shift
  for:
  - what
  - evidence-1
- id: migrate-owner
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0xce5494bb000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x5addb9c41b71c3e16e371c7330913358ba4cca41'
  reverts_with: '0x8444ea32'
  at: 26590000
  says: migrate from the owner passes the owner check and is refused only by the successor check
  for:
  - notes
- id: migrate-stranger
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0xce5494bb000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0x30cd7471'
  at: 26590000
  says: migrate from any other address is refused by the owner check
  for:
  - notes
- id: owner-slot
  storage: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  slot: '0x5e13cf88e962784cfce2e9f2a13554b7867a5217fe5c03a1c5c3ee2222d21d00'
  is: '0x0000000000000000000000005addb9c41b71c3e16e371c7330913358ba4cca41'
  at: 26590000
  says: the owner sits in the namespaced slot that ends 21d00
  for:
  - notes
- id: registry-slot
  storage: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  slot: '0x5e13cf88e962784cfce2e9f2a13554b7867a5217fe5c03a1c5c3ee2222d21d01'
  is: '0x00000000000000000000000092e1189b02019427fd2b697b736b8c76fb3e4fe5'
  at: 26590000
  says: the slot that ends 21d01 holds the registry the upgrade paths consult
  for:
  - notes
- id: module-in-inner
  bytecode: '0xa40dd457422fc22be05d1a9d1dd73af616a2c016'
  has: 08c641fa636d2598e39d90a4e763598bb4853fda
  says: the second logic embeds the fixed module 0x08c641fa636d2598e39d90a4e763598bb4853fda that its fallback routes to
  for:
  - notes
- id: module-gate
  storage: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  slot: '0x244c09985b22786d4759ad579d507f85fa72404909209e441c50396ef6b71701'
  is: '0x000000000000000000000000737a5f685aa2564ef195b14f2fc8bdd59f9ac6fa'
  at: 26590000
  says: the module's caller gate names the account's sibling 0x737a5f68
  for:
  - notes
- id: replay-used
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0x0256d69200000000000000000000000000000000000000000000000000000000000000600a29ec274bd13cfa4f90c5075540549e3e375d2da5e86c3872a3ddce63beb24400000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b10379f000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000d1e270898cc4b82dc71a12ec157f7ea30ef5dd7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000fce31de779b0f91248a6c8519dece7699e53b6c400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bb419e7e681bb0fa5cd64241d7499b9a75c3864bf9945f9db72f04982d0faee14e4d6fb4ed4898dba752cd1abc9e52214594c99b6db3558034a978f8791ea1821c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5addb9c41b71c3e16e371c7330913358ba4cca41'
  reverts_with: '0x811ff142'
  at: 26536135
  says: the traced instruction, replayed at its own block from the owner, is refused with the module's fixed error
  for:
  - notes
- id: replay-stranger
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0x0256d69200000000000000000000000000000000000000000000000000000000000000600a29ec274bd13cfa4f90c5075540549e3e375d2da5e86c3872a3ddce63beb24400000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b10379f000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000d1e270898cc4b82dc71a12ec157f7ea30ef5dd7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000fce31de779b0f91248a6c8519dece7699e53b6c400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bb419e7e681bb0fa5cd64241d7499b9a75c3864bf9945f9db72f04982d0faee14e4d6fb4ed4898dba752cd1abc9e52214594c99b6db3558034a978f8791ea1821c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0x811ff142'
  at: 26536135
  says: the same call from an unrelated address is refused by the same error, so the refusal is not caller-specific
  for:
  - notes
- id: pre-code
  code: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  is: empty
  at: 26536134
  says: the account held no code one block before the traced transaction, which deploys it by CREATE2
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
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block: the owner's recovery is plain ECDSA, the instruction entry is verification-only, and the owner-slot writer is caller-gated (checks)"
  claims: "1753392a476c972851dd0947b9c273681e87c1b4259bf029d8db8611b22846ec"
related: []
---

## What happens

This account acts on calls its stored owner key signs, recovered with ECDSA and no ERC-1271 path. If the owner moves its own account to real code, those signed calls stop working for this account. An EIP-7702 delegation keeps working.

## Evidence

- The account's [logic](https://etherscan.io/address/0xa40dd457422fc22be05d1a9d1dd73af616a2c016#code) has no ERC-1271 call; the account stores owner 0x5addb9c4.
- A [signed call](https://etherscan.io/tx/0xcf7d3352053f1103701ab7f5ac73ba51de8f73b822340a63c757c5cdf5c84af7) relayed through a router ran on the account with the owner's signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xdbe66c2f, which delegates on to logic() (0xa40dd457); the state sits in namespaced slots, 21d00 the owner, 21d01 the registry, 21d03 the inner logic. The inner logic's fallback routes unknown selectors to module 0x08c641fa, which recovers the signer with ecrecover inside the instruction's validity window and refuses a used one; its other entries take calls only from the account or its caller gate (the sibling). Under EIP-8151 the owner key of an account with real code is not recovered.

This reading settles the two #1146 questions. The owner slot is written by the initializer and by the module's caller-gated entry 0x69715f2a, which refused everyone probed (checks). The handler 0xd955ae4f does not write the owner slot: its single SSTORE writes the successor slot ...21d04, behind a timestamp window and two checks in an ERC-1271-only checker, which asks a signer with code and refuses one without. The instruction entry 0x0256d692 is verification-only: the traced successful call returned with no state change and no value moved. The owner's signature is still ECDSA-recovered (the inner logic names no isValidSignature, plainly or by the shift), so the owner key's migration stops it.

### Checks

- Outer logic and module disassembled: the signed path ends in one ecrecover; its caller comparisons are two self-guards and the sibling gate; migrate and upgrade share the NotProxied guard.
- This reading, on an anvil fork at 26,590,000 and by disassembly: the handler's single SSTORE writes ...21d04; its guards are a TIMESTAMP window (error 0x203d82d8, checks) and two jumps into the ERC-1271-only checker at pc 10036, whose no-code branch returns false (pcs 10055-10172); the owner-slot writer refused every caller probed (checks); the instruction arm spans 3682-4335 and holds no SSTORE and no CALL (disassembly).
- Trace of 0xcf7d3352 re-read: the router call deploys the sibling and the account by CREATE2, then calls 0x0256d692, which returns after the recovery with no state change; the USDC moved by the router itself. Replays at the instruction's own block: it reverts a fixed error from the owner and from an unrelated address, and corrupting its digest word or signature bytes changes nothing (checks).

### History

- 2026-12-09: scaffolded and judged from bytecode and one traced transaction (task #558); #1146 re-ran the guards on an archive node.
- 2026-12-11: skylenet:01a263b9 (Z.ai GLM) settled the two #1146 questions: the instruction entry is verification-only; the handler writes the successor slot ...21d04, not the owner slot, behind a window and two ERC-1271-only checks; the owner slot's other writer is gated.

### Questions

- Whose accounts the handler's two ERC-1271-only checks verify (it writes the successor slot ...21d04): the digest could not be rebuilt from bytecode and no handler call exists on chain to copy. One read: a handler call signed by the account's controller, replayed.

