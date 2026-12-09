---
id: contract-42310a08-7702-own-key-only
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
  address: '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xb197b363d5329b31fd0aeeac74c7b12602b71a69#code
  proxy_of: null
  copies: 47
  family: '0x80e0f4a5918796d74c4276a4cbb2b9f77787af2eba4ed2eefd1c00277f624ebb'
  upgradeable: null
  admin: null
value:
  usd: 54
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: delegation
  target: '0xb197b363d5329b31fd0aeeac74c7b12602b71a69'
  says: the account's code is an EIP-7702 delegation to 0xb197b363
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: 3
  says: the account's nonce is 3
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: '32042300000000000'
  says: the account holds 0.032 ETH
  for: &id001
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: '1991772'
  says: the account holds 1.99 USDT
  for: *id001
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: '6840079'
  says: the account holds 6.84 USDC
  for: *id001
- id: ec
  bytecode: '0xb197b363d5329b31fd0aeeac74c7b12602b71a69'
  has: 40830152606082015282805260015afa15610550
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: '0xb197b363d5329b31fd0aeeac74c7b12602b71a69'
  has: 60015afa15610550575f516001600160a01b0316801561053e57300361053e57
  says: right after the precompile call the recovered address is compared with ADDRESS
  for:
  - what
  - evidence-1
  - justification
  - action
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

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and compares the result with the account's own address. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0xb197b363d5329b31fd0aeeac74c7b12602b71a69#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0x42310a08876b5ee52b641cafab4d4b2d66bfbc81) delegates to this code, has nonce 3 and holds 0.032 ETH, 1.99 USDT and 6.84 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xb197b363d5329b31fd0aeeac74c7b12602b71a69 (unverified). From the bytecode and its decompiled form: one signed entry point (0x5d00bb12) with a bitmap of used nonces (nonceBitmap): it recovers the signer and requires it to be the account itself; no other function moves value. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 47 new accounts delegating to 0xb197b363d5329b31fd0aeeac74c7b12602b71a69; type-4 authorizations since 2026-10-20 show 89 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 38 of the post-snapshot proxy rows of #524).

### Questions

- Not read in full: whether every other entry point of the delegate needs the account's own signature or call.
