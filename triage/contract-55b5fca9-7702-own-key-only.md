---
id: contract-55b5fca9-7702-own-key-only
format: 2
title: Account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x09b2fcb8bd90193f3a82c9a7f06ccf1d23707794#code
  proxy_of: null
  copies: 12
  family: '0x6b863ea68b824067dba5ccc143b91f6d28feb6823a660bcafe6815031c67c34c'
  upgradeable: null
  admin: null
value:
  usd: 234
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  is: delegation
  target: '0x09b2fcb8bd90193f3a82c9a7f06ccf1d23707794'
  says: the account's code is an EIP-7702 delegation to 0x09b2fcb8
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  is: 603
  says: the account's nonce is 603
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  is: '164927434487719131'
  says: the account holds 0.1649 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  data: '0x1626ba7ee337d07f421c8cb56dc965acfd2c77c794230e91a9cf5954ee0efa638e89341900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041079dea444f1817260baeef08f137807ec4b15b65b04274bdf439a2b33bce811c1197481987db71353ffdd89debdd5830680ad9c103f515d3eb9f1c7a7159572c1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  data: '0x1626ba7ee337d07f421c8cb56dc965acfd2c77c794230e91a9cf5954ee0efa638e89341900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041a45800b4aa9b2108c8f659d0ce1d52689b1279a23826a365bab2711f4f4a85ee199cd7c694a220930984df53b2f1a5f4a1b8917059dea269c4b804b4c41a60da1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xd40797cae46cb42a45e3f5ca715e6412b4e4214c635a1b426856ce10e69cc7f5'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x09b2fcb8bd90193f3a82c9a7f06ccf1d23707794'
  has: 60019060a0016020604051602081039080840390855afa15801561
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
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

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0x55b5fca9275e65d7969ecf7928001761d09c8c8a)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xd40797cae46cb42a45e3f5ca715e6412b4e4214c635a1b426856ce10e69cc7f5) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x09b2fcb8bd90193f3a82c9a7f06ccf1d23707794#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x55b5fca9275e65d7969ecf7928001761d09c8c8a) delegates to this code, has nonce 603 and holds 0.1649 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x09b2fcb8bd90193f3a82c9a7f06ccf1d23707794 (unverified). From the decompiled code: execute (0xe9ae5c53) and the deposit and nonce functions answer only the account itself or EntryPoint 0.7; executeFromExecutor (0xd691c964) answers only MetaMask's DelegationManager 0xdb9b1e94, which redeems delegations the account signs; validateUserOp answers only the EntryPoint; isValidSignature recovers the signer. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 12 new accounts delegating to 0x09b2fcb8bd90193f3a82c9a7f06ccf1d23707794; type-4 authorizations since 2026-10-20 show 15 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0xd40797cae46cb42a45e3f5ca715e6412b4e4214c635a1b426856ce10e69cc7f5: the hash keccak256(0x05 || rlp([1, delegate, 602])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 26 of the post-snapshot proxy rows of #524).

### Questions

- Not read in full: whether every other entry point of the delegate needs the account's own signature or call.
