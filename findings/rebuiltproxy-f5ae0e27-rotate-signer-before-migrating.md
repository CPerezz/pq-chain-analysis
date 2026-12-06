---
id: rebuiltproxy-f5ae0e27-rotate-signer-before-migrating
format: 2
title: 0xUniverse launch signer key must be rotated before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the live owner can whitelist a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  name: RebuiltProxy
  code: bytecode
  code_url: https://etherscan.io/address/0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd#code
  proxy_of: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4fea14bf21be36cec7d03af5c20a8af891d87842'
value:
  usd: 2
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Whitelist a new key with addAddressToWhitelist from owner 0x9e2655bd before signer 0xa36a81e4's account
  takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x0000000000000000000000008d6b27b731567cd120cbd8dddfda534080974799'
  says: the proxy's implementation slot holds 0x8d6b27b7...4799
  for:
  - evidence-1
  - proxy_of
  - upgradeable
- id: proxy-slot-code
  bytecode: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  has: 7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3
  says: the proxy's code reads its implementation from that slot
  for:
  - proxy_of
- id: admin-slot
  storage: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x0000000000000000000000004fea14bf21be36cec7d03af5c20a8af891d87842'
  says: the proxy admin, who can upgrade, is 0x4fea14bf...7842
  for:
  - admin
  - upgradeable
- id: planet
  storage: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  slot: '0xf'
  is: '0x00000000000000000000000006a6a7af298129e3a2ab396c9c06f91d3c54aba8'
  says: the contract's planet contract is 0x06a6a7af...aba8
  for:
  - what
- id: planet-name
  call: '0x06a6a7af298129e3a2ab396c9c06f91d3c54aba8'
  fn: name()(string)
  is: 0xUniverse
  says: that planet contract is named 0xUniverse
  for:
  - what
- id: sel-launch
  bytecode: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  has: 630485b636
  says: the dispatcher routes selector 0x0485b636, the signed launch
  for:
  - what
- id: prefix
  bytecode: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed message hash is wrapped in the eth_sign prefix
  for:
  - evidence-1
- id: rec
  bytecode: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  has: 60019360a0808401949293601f19830193908390039091019190865af1158015612f8157
  says: the signature is recovered by a call to address 1 given all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: wl-slot
  bytecode: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  has: 60076000610ec6
  says: the launch looks up the recovered address in mapping slot 7, the whitelist
  for:
  - evidence-1
- id: wl-gate
  bytecode: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  has: 6000205460ff161515610f39576040805160e560020a62461bcd02815260206004820152601d60248201527f546865207369676e617475726520697320616e20696e636f72726563740000
  says: it reverts 'The signature is an incorrect' unless the recovered address is whitelisted
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: zero-wl
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  fn: whitelist(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address, an empty recovery, is not whitelisted
  for:
  - what
- id: signer-wl
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  fn: whitelist(address)(bool)
  args:
  - '0xa36a81e47d032cb5608175cf884d079ff7b2fb42'
  is: true
  says: 0xa36a81e4...fb42 is whitelisted at the block
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0xa36a81e47d032cb5608175cf884d079ff7b2fb42'
  is: empty
  says: that signer has no code today
  for:
  - evidence-2
- id: paused
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: owner
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  fn: owner()(address)
  is: '0x9e2655bda4940dfb9e446110f7180f7da1e58822'
  says: the owner is 0x9e2655bd...8822
  for:
  - action
  - evidence-3
- id: owner-code
  code: '0x9e2655bda4940dfb9e446110f7180f7da1e58822'
  is: empty
  says: the owner is a key without code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x9e2655bda4940dfb9e446110f7180f7da1e58822'
  is: 450
  says: the owner has nonce 450, a live key
  for:
  - evidence-3
  - justification
- id: add-owner
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  data: '0x7b9417c80000000000000000000000001111111111111111111111111111111111111111'
  from: '0x9e2655bda4940dfb9e446110f7180f7da1e58822'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner can whitelist a new key with addAddressToWhitelist
  for:
  - action
  - evidence-3
  - justification
  - what
- id: add-other
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  data: '0x7b9417c80000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: any other caller is refused
  for:
  - action
  - evidence-3
- id: rm-owner
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  data: '0x286dd3f5000000000000000000000000a36a81e47d032cb5608175cf884d079ff7b2fb42'
  from: '0x9e2655bda4940dfb9e446110f7180f7da1e58822'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner can remove the current signer with removeAddressFromWhitelist
  for:
  - evidence-3
- id: tx-launch
  tx: '0xadfa2a5c953905e5bfb04e8caaefc81c0dc369cb0a00e66108f3f80a0840cf4b'
  to: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  ok: true
  says: a signed launch (0x0485b636) sent on 2025-11-29 succeeded
  for:
  - evidence-2
  - what
- id: seed-before
  storage: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  slot: '0x8'
  at: 23903861
  is: '0x000000000000000000000000000000000000000000000000000000001460b296'
  says: the launch seed in slot 8 before that launch's block
  for:
  - what
- id: seed-now
  storage: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  slot: '0x8'
  is: '0x000000000000000000000000000000000000000000000000000000001460b660'
  says: the seed at the block, the value that launch left at block 23,903,862
  for:
  - what
- id: treasury
  storage: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  slot: '0x4'
  is: '0x00000000000000000000000000000000000000000000000000037564a1b05800'
  says: the treasurer's accrued share in slot 4 is 0.0009735 ETH
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  is: '973500000000000'
  says: the contract holds 0.0009735 ETH, exactly the treasurer's share
  for:
  - whose
- id: treasurer
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  fn: treasurer()(address)
  is: '0x9e2655bda4940dfb9e446110f7180f7da1e58822'
  says: the treasurer is the owner key 0x9e2655bd...8822
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f5ae0e27, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Proxy row added in this review (0xUniverse ZeppelinOS proxy, implementation 0x8d6b27b7 removed):
    payable launches need an ECDSA signature from a whitelisted key (only 0xa36a81e4 can sign; the other entry is
    a contract); the owner can whitelist a new key; last launch found 2025-11-29. INFORMATIONAL PQ-17, liveness,
    whose operator (treasurer''s share), candidate. Refuter agreed.'
related: []
---

## What happens

This 0xUniverse game contract accepts a player's launch only with an ECDSA signature from a key the owner whitelists; the last launch found is from 2025-11-29. If that key's account takes real code, launches stop until the owner whitelists a new key; an EIP-7702 delegation still works.

## Evidence

- [Runtime code](https://etherscan.io/address/0x8d6b27b731567cd120cbd8dddfda534080974799#code) recovers the signer with ecrecover and reverts unless it is on the whitelist.
- [A signed launch](https://etherscan.io/tx/0xadfa2a5c953905e5bfb04e8caaefc81c0dc369cb0a00e66108f3f80a0840cf4b) succeeded on 2025-11-29; the whitelisted signer 0xa36a81e4 has no code.
- [The owner 0x9e2655bd](https://etherscan.io/address/0x9e2655bda4940dfb9e446110f7180f7da1e58822), a key with nonce 450, can add and remove whitelisted keys; any other caller is refused.

## Reviewer notes

### Mechanism

Unverified implementation 0x8d6b27b7 behind a ZeppelinOS AdminUpgradeabilityProxy (implementation slot 0x7050c9e0..., proxy admin 0x4fea14bf in slot 0x10d6a54a...); read from bytecode, decompiler as a lead. 0x0485b636 (payable) builds keccak256(abi.encodePacked(msg.sender, five uint arguments, launches[msg.sender]+1, address(this))), wraps it in the eth_sign prefix (pc 0x2ed6), splits the 65-byte signature and recovers it by CALL to address 1 with all remaining gas (pc 0x2f54-0x2f70). At pc 0x0ec6 it loads the whitelist flag of the recovered address (mapping slot 7) and reverts 'The signature is an incorrect' unless set, then increments launches[msg.sender] and pays out planet owner, company and treasurer shares. addAddressToWhitelist (0x7b9417c8) and removeAddressFromWhitelist (0x286dd3f5) are owner-only. Recovering the signature of the 2025-11-29 launch 0xadfa2a5c offline with that message (counter 8+1 read from launches slot) gives 0xa36a81e4...fb42, which is whitelisted. Under EIP-8151 a whitelisted key whose account has real code recovers to zero, which is not whitelisted, so launches revert until the owner whitelists a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the launch compares only the ecrecover result with the whitelist, and 0x1626ba7e is not in the code.
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas; the last launch used 264,006 gas of its 2,000,000 limit.
- Ruled out: a dead owner: 0x9e2655bd has nonce 450; addAddressToWhitelist and removeAddressFromWhitelist succeed from it and revert for another caller.
- Ruled out: a paused or closed path: paused() is false at the block.
- Ruled out: the other whitelist-only functions (0x047d0a44, 0xb5d61ee8, 0xc8aec99a): they check msg.sender against the whitelist, with no signature, so EIP-8151 does not change them.
- Ruled out: the held ETH as users' money: the 0.0009735 ETH equals the treasurer's accrued share in slot 4; the treasurer is the owner key.
- Ruled out: the old LOW rating: the signer must move its own account to real code before anything breaks, so this is a migration notice.
- Ruled out: the implementation 0x8d6b27b7 as its own row: it was never initialized and was removed in this review; this card is the proxy alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
