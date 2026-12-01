---
id: contract-a7323e45-binance-wallet-vault-signer
format: 2
title: Binance Wallet vault takes orders signed by one forgeable ECDSA key
status: candidate
severity: LOW
justification: 'One ECDSA key signs orders spending inventory; the owner can revoke its roles by a setting: LOW.'
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  project: binance-wallet
  code: decompiled
  code_url: code/0xeb18c11f8ec99b6ecac52cfa87b05b1601ebfc2f78fbfac8453061ca2b9a00fa.sol
  proxy_of: '0xc01af02cf17f3dee5857da085d5f58c28375d5d3'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 27
  basis: held
activity:
  txs_90d: 62
impact: funds-loss
action: Revoke both signer roles of 0xd88165cc from the owner, then upgrade to a post-quantum order check.
evidence_level: bytecode
checks:
- id: ecr1
  bytecode: '0xc01af02cf17f3dee5857da085d5f58c28375d5d3'
  has: 600160a01b0386165afa
  says: the implementation calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: signers
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d88165cc36d05c9d27d648e5be9f4e7ba97e5b94'
  says: the vault has one order signer
  data: '0x46f0975a'
  for:
  - evidence-1
  - justification
  - what
- id: r1
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2c34cb21400a722b550fab551b949002fcbc702003790eb088d3048719d642e3'
  - '0xd88165cc36d05c9d27d648e5be9f4e7ba97e5b94'
  is: 'true'
  says: the signer holds role 0x2c34cb21
  for:
  - action
- id: r2
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0xd88165cc36d05c9d27d648e5be9f4e7ba97e5b94'
  is: 'true'
  says: the signer holds role 0x2aeb38be
  for:
  - action
- id: owner
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ee7b429ea01f76102f053213463d4e95d5d24ae8'
  says: the vault's owner is 0xee7b429e
  data: '0xaffe39c1'
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  min: 200
  says: the owner is a live account
  for:
  - notes
- id: revoke1
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  fn: revokeRole(bytes32,address)()
  args:
  - '0x2c34cb21400a722b550fab551b949002fcbc702003790eb088d3048719d642e3'
  - '0xd88165cc36d05c9d27d648e5be9f4e7ba97e5b94'
  from: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  is: ''
  says: the owner can revoke the first signer role
  for:
  - action
  - justification
  - what
- id: revoke2
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  fn: revokeRole(bytes32,address)()
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0xd88165cc36d05c9d27d648e5be9f4e7ba97e5b94'
  from: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  is: ''
  says: the owner can revoke the second signer role
  for:
  - action
  - justification
  - what
- id: plainrevoke
  call: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  fn: revokeRole(bytes32,address)()
  args:
  - '0x2c34cb21400a722b550fab551b949002fcbc702003790eb088d3048719d642e3'
  - '0xd88165cc36d05c9d27d648e5be9f4e7ba97e5b94'
  from: '0x0000000000000000000000000000000000001234'
  reverts: true
  says: a plain address cannot revoke it
  for:
  - justification
- id: use
  tx: '0x6a8ec08c83ee664e593a172f86b1eba577bf33ae2ed38bb3bd20f0a533921466'
  to: '0xa7323e4523959d03600c2c1fc1371320d800f872'
  ok: true
  says: a recent signed order on this vault succeeded
  for:
  - evidence-2
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review16)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: RefuterB45c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): the vault''s order path recovers one ECDSA signer and checks its roles;
    the live owner can revoke both roles by a setting (confirmed), after which the forgeable key is refused: LOW.
    Re-rated MEDIUM to LOW. Refuter agreed.'
related: []
---

## What happens

This Binance Wallet vault spends its own inventory on orders that one backend key, 0xd88165cc, signs with ECDSA. A quantum attacker who derives that key from its signatures can sign orders that pay the inventory out. The owner can revoke the key's roles.

## Evidence

- The [vault code](https://etherscan.io/address/0xc01af02cf17f3dee5857da085d5f58c28375d5d3#code) calls the ecrecover precompile, and signers() lists only 0xd88165cc.
- A [recent order](https://etherscan.io/tx/0x6a8ec08c83ee664e593a172f86b1eba577bf33ae2ed38bb3bd20f0a533921466) went through the vault with that key's signature.

## Reviewer notes

### Mechanism

ERC1967 proxy to unverified UUPS code 0xc01af02c (EIP-712 domain 'binance w3w vault'). Order entry points recover the signer with ecrecover and accept it when it holds the signer role; signers() returns only 0xd88165cc, which holds roles 0x2c34cb21… and 0x2aeb38be… (hasRole). Both roles are revoked by holders of role 0xdf8b4c52…: revokeRole from the owner 0xee7b429e (owners() and hasRole) and from admin 0xc1dc95d9 succeeds in a call at the block, and from a plain address reverts with AccessControlUnauthorizedAccount naming role 0xdf8b4c52…. With no signer the order path accepts nothing. The vault is not paused. Replacing the scheme itself needs a UUPS upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The sibling vault 0x88649f47 has its own card; this card is this vault alone.
- Ruled out: Pausing: pause() also stops orders, but a plain address cannot call it (reverts with role 0x523a7040…).

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
