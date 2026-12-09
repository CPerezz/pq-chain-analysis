---
id: contract-1434f7cf-rotate-signer-before-migrating
format: 2
title: Executor's owner-signed calls stop if the owner key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code; the owner can hand ownership to another key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1434f7cf509717a9261c83921031b1a4b30e3128"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1434f7cf509717a9261c83921031b1a4b30e3128#code
  proxy_of: "0x17db548e6e12bacd6c015bcaac37fe26066d7c8a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x00000000fb97182623365605dbabf13f416ddd1d"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Transfer ownership to a key that will stay without code before the current owner's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x1434f7cf509717a9261c83921031b1a4b30e3128'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000017db548e6e12bacd6c015bcaac37fe26066d7c8a'
  says: the EIP-1967 slot names the logic 0x17db548e
  for:
  - what
- id: owner
  call: '0x1434f7cf509717a9261c83921031b1a4b30e3128'
  fn: owner()(address)
  is: '0x00000000FB97182623365605DbaBf13f416DdD1d'
  says: the executor stores one owner key, 0x00000000fb97
  for:
  - what
  - evidence-1
- id: owner-code
  code: '0x00000000fb97182623365605dbabf13f416ddd1d'
  is: empty
  says: the owner's account has no code today
  for:
  - justification
- id: signed-fn
  bytecode: '0x17db548e6e12bacd6c015bcaac37fe26066d7c8a'
  has: 6319d4db26
  says: the logic has the function whose body recovers a 65-byte signature
  for:
  - what
  - notes
- id: owner-compare
  bytecode: '0x17db548e6e12bacd6c015bcaac37fe26066d7c8a'
  has: e74c68bb
  says: the logic carries the error it raises when the recovered key is not the owner
  for:
  - what
  - evidence-1
  - notes
- id: no-1271
  bytecode: '0x17db548e6e12bacd6c015bcaac37fe26066d7c8a'
  has: 1626ba7e
  absent: true
  says: the logic never names isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: transfer-owner
  call: '0x1434f7cf509717a9261c83921031b1a4b30e3128'
  fn: transferOwnership(address)()
  args: &id001
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x00000000FB97182623365605DbaBf13f416DdD1d'
  is: []
  says: the owner can hand ownership to another key
  for:
  - justification
  - action
  - evidence-2
- id: transfer-other
  call: '0x1434f7cf509717a9261c83921031b1a4b30e3128'
  fn: transferOwnership(address)()
  args: *id001
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused
  for:
  - action
  - evidence-2
- id: upgrade-owner
  call: '0x1434f7cf509717a9261c83921031b1a4b30e3128'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x17db548e6e12bacd6c015bcaac37fe26066d7c8a'
  - 0x
  from: '0x00000000FB97182623365605DbaBf13f416DdD1d'
  is: []
  says: the owner can also replace the logic
  for:
  - notes
  - upgradeable
  - admin
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L1910
  says: the post-snapshot bytecode sweep found this executor comparing an ecrecover result with a stored address
  for:
  - what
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

This executor runs calls its owner signs, recovered with ECDSA and checked against the stored owner key, with no ERC-1271 path. If the owner moves its own account to real code, those signed calls stop until ownership moves to another key. An EIP-7702 delegation keeps working.

## Evidence

- The [logic](https://etherscan.io/address/0x17db548e6e12bacd6c015bcaac37fe26066d7c8a#code) recovers a signature and compares it with the stored owner 0x00000000fb97, with no ERC-1271 call.
- The owner can transfer ownership on the [executor](https://etherscan.io/address/0x1434f7cf509717a9261c83921031b1a4b30e3128#code); anyone else is refused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0x17db548e (owner, operators, authorizationUsed, sandbox). Its function 0x19d4db26 takes a deadline, an authorization id and a 65-byte signature, recovers the signer, marks the id used (event AuthorizationUsed), runs the payload through the stored sandbox, and reverts with 0xe74c68bb unless the recovered key is the owner. The owner also calls the executor directly (0x331882c4 at block 26,447,918, a swap that ran with no recovery of the owner). Under EIP-8151 an owner key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 1,315 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x17db548e6e12bacd6c015bcaac37fe26066d7c8a
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify/Blockscout for 0x1434f7cf509717a9261c83921031b1a4b30e3128: not verified
- Sourcify/Blockscout for 0x17db548e6e12bacd6c015bcaac37fe26066d7c8a: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Decompiled the logic with heimdall; the ecrecover call sits in 0x19d4db26 (signature length 0x41, s bound, v 27 or 28).
- Traced the owner's direct call 0x726c3d29 (callTracer): the only recovery is in a third-party contract the swap used, not in the executor.
- No call of 0x19d4db26 was found in the 151,000 blocks before the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 131).

### Questions

- Does 0x19d4db26 also accept an operator's signature (the decompile reads a map before the owner check)? If so the operator set is a second kind of signer.
- Is the owner's direct call the same act as the signed one? If so this is a signed shortcut (PQ-19), not PQ-17.
