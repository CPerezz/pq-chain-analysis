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
  says: the first logic never names isValidSignature
  for:
  - what
- id: no-1271-inner
  bytecode: '0xa40dd457422fc22be05d1a9d1dd73af616a2c016'
  has: 1626ba7e
  absent: true
  says: the second logic never names isValidSignature, so the check is ECDSA only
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
  has: 08c641fa
  says: the second logic embeds the fixed module 0x08c641fa that its fallback routes to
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
reviews: []
related: []
---

## What happens

This account acts on calls its stored owner key signs, recovered with ECDSA and no ERC-1271 path. If the owner moves its own account to real code, those signed calls stop working for this account. An EIP-7702 delegation keeps working.

## Evidence

- The account's [logic](https://etherscan.io/address/0xa40dd457422fc22be05d1a9d1dd73af616a2c016#code) has no ERC-1271 call; the account stores owner 0x5addb9c4.
- A [signed call](https://etherscan.io/tx/0xcf7d3352053f1103701ab7f5ac73ba51de8f73b822340a63c757c5cdf5c84af7) relayed through a router ran on the account with the owner's signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xdbe66c2f, which delegates on to logic() (0xa40dd457). In the traced transaction the owner called router 0x9a370246, which recovered the owner before calling 0x0256d692. Neither logic names isValidSignature. Under EIP-8151 the owner key of an account with real code is not recovered. Rows 122 to 126 run the same code: three more have owner 0x5addb9c4, and two have 0x5a8b03cc, an EIP-7702 account.

The state sits in namespaced slots: 21d00 the owner, 21d01 the registry, 21d03 the inner logic. The owner can change the logic: migrate(address) and upgrade(bytes32) revert NotOwner() for anyone else, and migrate then reverts NotSuccessor() unless the target is the registered successor. The inner logic's fallback routes unknown selectors to module 0x08c641fa, which reads the owner slot, recovers the signer with ecrecover inside the instruction's validity window and refuses a used instruction; its other entries take calls only from the account itself or from its caller gate, which holds the sibling 0x737a5f68. No path was found where the owner acts on the account without a signature.

### Checks

- Outer logic disassembled: migrate(address) and upgrade(bytes32) share the NotProxied guard and a helper that loads the owner slot and reverts NotOwner(); upgrade resolves a registry name and writes the EIP-1967 slot; the owner slot is written by the initializer and by handler 0xd955ae4f, whose guard is not traced.
- Module 0x08c641fa disassembled: the signed path ends in one ecrecover; its three caller comparisons are two self-guards and the sibling gate, none against the owner.
- Trace of 0xcf7d3352 re-read: the owner's router call deploys the sibling and the account by CREATE2, then calls 0x0256d692, which delegates outer, inner, module and returns after the recovery with no state change; the USDC moved by the router's permit and transferFrom.
- Replays at the transaction's own block: the traced instruction reverts a fixed error from the owner and from an unrelated address; corrupting its digest word or signature bytes changes nothing (checks).
- debug_traceTransaction (callTracer) of 0xcf7d3352 read on an archive node; no check re-runs it.

### History

- 2026-12-09: scaffolded and judged from bytecode and one traced transaction (task #558).
- 2026-12-10: parithosh:01a25f3a (GLM) re-ran the guards on an archive node (task #1146): the logic changes only by the owner's migrate or upgrade; the signed path recovers the owner with no caller comparison; the traced transaction created the account and moved nothing through it.

### Questions

- Who can pass the guards of the outer handler 0xd955ae4f, the one path besides the initializer that writes the owner slot (21d00)? The initializer only runs while the owner slot is empty.
- Can a 0x0256d692 instruction other than the traced one move the account's funds, or is the entry verification-only? In the traced transaction it moved nothing.
