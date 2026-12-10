---
id: contract-20f2d465-fixed-signer
format: 2
title: Delegated accounts trust a fixed signer key for calls by others
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the fixed signer takes real code; each account can still act by calling itself.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x20f2d465f12694e9bfd4d58c12fbb12240171df2'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x2e13de8763a53a6af340930fadcad966ee79c845#code
  proxy_of: null
  copies: 1148
  family: '0x531634b3f49fe1a9b7eb92c1fdb33d04abc4f47e0add8fbc671f84c12796b5f6'
  upgradeable: null
  admin: null
value:
  usd: 80216
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep signer 0x135e...6bfb free of real code while its signatures are needed; a 7702 delegation still works.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x20f2d465f12694e9bfd4d58c12fbb12240171df2'
  is: delegation
  target: '0x2e13de8763a53a6af340930fadcad966ee79c845'
  says: the account's code is an EIP-7702 delegation to 0x2e13de87
  for:
  - what
  - evidence-3
- id: nonce
  nonce: '0x20f2d465f12694e9bfd4d58c12fbb12240171df2'
  is: 446
  says: the account's nonce is 446
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x20f2d465f12694e9bfd4d58c12fbb12240171df2'
  is: '775111870542'
  says: the account holds 0.00000078 ETH
  for: &id001
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20f2d465f12694e9bfd4d58c12fbb12240171df2'
  is: '80264603467'
  says: the account holds 80,265 USDT
  for: *id001
- id: self
  bytecode: '0x2e13de8763a53a6af340930fadcad966ee79c845'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff160315611e6a57
  says: the guard skips the signature when CALLER is the account
  for:
  - what
  - evidence-1
  - justification
- id: ec
  bytecode: '0x2e13de8763a53a6af340930fadcad966ee79c845'
  has: 6020604051602081039080840390855afa
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: '0x2e13de8763a53a6af340930fadcad966ee79c845'
  has: 73135e7a48d77953da1f973602e0af24108de56bfb73ffffffffffffffffffffffffffffffffffffffff16
  says: the recovered signer is compared with a constant
  for:
  - what
  - evidence-1
  - justification
  - action
- id: signer-code
  code: '0x135e7a48d77953da1f973602e0af24108de56bfb'
  is: empty
  says: the signer has no code
  for:
  - evidence-2
  - action
- id: signer-nonce
  nonce: '0x135e7a48d77953da1f973602e0af24108de56bfb'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation. A call from anyone but the account itself needs a signature from one key fixed in that code. If that key's account takes real code, its signatures stop counting and those calls fail; the account can still act by calling itself.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x2e13de8763a53a6af340930fadcad966ee79c845#code) skips the check when the account calls itself, and otherwise recovers a signature and requires a fixed signer.
- The fixed [signer](https://etherscan.io/address/0x135e7a48d77953da1f973602e0af24108de56bfb) has no code and has never sent a transaction.
- The [account](https://etherscan.io/address/0x20f2d465f12694e9bfd4d58c12fbb12240171df2) delegates to this code, has nonce 446 and holds 0.00000078 ETH and 80,265 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x2e13de8763a53a6af340930fadcad966ee79c845 (unverified, 19,276 bytes, 13 unresolved functions, RECEIVER constant 0x63e2...1f51). Its guard (0x1d21) compares CALLER with ADDRESS; when they differ it checks a deadline, recovers a signature with all remaining gas (0x269e) and requires a non-zero signer equal to the constant 0x135e7a48d77953da1f973602e0af24108de56bfb (0x1de6), else it reverts. The constant has no setter: replacing it needs a new delegate.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1,148 new accounts delegating to 0x2e13de8763a53a6af340930fadcad966ee79c845; type-4 authorizations since 2026-10-20 show 3,499 accounts delegating to it at the block, and this one holds the most.
- Ruled out: an own-key reading (PQ-20): the account's own key is never recovered; a self-call skips the check.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 92 of the post-snapshot proxy rows of #524).
- 2026-12-10: read the delegate's dispatcher (parithosh:01a25b36-9d47): 13 selectors plus a fallback, and ten call sites jump to the one guard at 0x1d21, so the fixed signer's signature with a not-passed deadline gates every non-self call through it.

### Questions

- What each of the 13 selectors does after the guard, in particular whether any moves the account's funds, was not read (unverified code).
