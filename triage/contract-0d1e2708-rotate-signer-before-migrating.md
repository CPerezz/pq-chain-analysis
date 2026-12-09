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

The address is an EIP-1967 proxy for unverified logic 0xdbe66c2f, which delegates on to the logic named by logic() (0xa40dd457). In the traced transaction the owner called router 0x9a370246, which recovered the owner and called the account's 0x0256d692; inside, the second logic recovered 0x5addb9c4 with ecrecover, the stored owner. Neither logic names isValidSignature. Under EIP-8151 an owner key whose account has real code is not recovered. Rows 122 to 126 run the same code: three more have owner 0x5addb9c4, and two have 0x5a8b03cc, an EIP-7702 account.

### Checks

- eth_getCode at block 26,590,000: 69 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xdbe66c2fae4f6a47082dfd6df93cd4a17b793e42
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify/Blockscout for 0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7: not verified
- Sourcify/Blockscout for 0xdbe66c2fae4f6a47082dfd6df93cd4a17b793e42: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- debug_traceTransaction (callTracer) of 0xcf7d3352 read on an archive node; no check re-runs it.
- upgrade(address) reverts for the owner and for others; migrate(address) reverts for the owner (0x8444ea32) and others (0x30cd7471). Who can change the logic was not established.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and one traced transaction (task #558, rows 121 to 126).

### Questions

- Can the owner key be replaced, or the logic changed, and by whom? No setter was found and the upgrade probes revert.
- Can the owner do the same act by a direct call without a signature? If so this is a signed shortcut (PQ-19), not PQ-17.
- What does the signed call 0x0256d692 move or gate? The logic is unverified.
