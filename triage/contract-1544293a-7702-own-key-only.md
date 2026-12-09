---
id: contract-1544293a-7702-own-key-only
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
  address: '0x1544293ab7853b4302d51cac9bc3acb0e353ab27'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x7e6bc54553c5b2d83c03e115e9cf6c5f20b3be76#code
  proxy_of: null
  copies: 1
  family: '0xfe83ccd7b2c50ac2938967e5ea3bc34845ef17ec009ef96d653318d812042d8f'
  upgradeable: null
  admin: null
value:
  usd: 1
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
  code: '0x1544293ab7853b4302d51cac9bc3acb0e353ab27'
  is: delegation
  target: '0x7e6bc54553c5b2d83c03e115e9cf6c5f20b3be76'
  says: the account's code is an EIP-7702 delegation to 0x7e6bc545
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x1544293ab7853b4302d51cac9bc3acb0e353ab27'
  is: 17
  says: the account's nonce is 17
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1544293ab7853b4302d51cac9bc3acb0e353ab27'
  is: '728368523210915'
  says: the account holds 0.0007 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x1544293ab7853b4302d51cac9bc3acb0e353ab27'
  data: '0x1626ba7e5909fa8e0a37161f803416ac1e2108fc87430e3e9e910977b4d2e0b15fdb8bcb00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041a59aaec68f0f553ee524a18f6a6fdbe7a7ec30bb26418e9258024b2a4df31ebd671c4e130382e492208ffe7a314b0a97018f43fd5623d9957000052dffb575a51c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x1544293ab7853b4302d51cac9bc3acb0e353ab27'
  data: '0x1626ba7e5909fa8e0a37161f803416ac1e2108fc87430e3e9e910977b4d2e0b15fdb8bcb00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d20717064167143f7bbc11636530ebe7c8c8d1a11a1509c75b5c878d01697ead29bcfc524e8761587e41ab26fa7f25b1c9f5b7a58e1bb249f2db59daaa79e1101b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x0ef523c627ede966899606b4acfde61769cd8b86c03df35252dbba7755e38d2f'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x7e6bc54553c5b2d83c03e115e9cf6c5f20b3be76'
  has: 6001888888886040515f815260200160405260405161148e94939291906122d5565b6020604051602081039080840390855afa15801561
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

- The [account](https://etherscan.io/address/0x1544293ab7853b4302d51cac9bc3acb0e353ab27)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x0ef523c627ede966899606b4acfde61769cd8b86c03df35252dbba7755e38d2f) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x7e6bc54553c5b2d83c03e115e9cf6c5f20b3be76#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x1544293ab7853b4302d51cac9bc3acb0e353ab27) delegates to this code, has nonce 17 and holds 0.0007 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x7e6bc54553c5b2d83c03e115e9cf6c5f20b3be76 (unverified). From the decompiled code: the executing function (0x893aa9f6) runs only when the account calls itself; two signed entry points (0xdaa2d813, 0x3fac136c) require the caller named in the signed data; isValidSignature recovers the signer. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0x7e6bc54553c5b2d83c03e115e9cf6c5f20b3be76; type-4 authorizations since 2026-10-20 show 1 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x0ef523c627ede966899606b4acfde61769cd8b86c03df35252dbba7755e38d2f: the hash keccak256(0x05 || rlp([1, delegate, 14])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 86 of the post-snapshot proxy rows of #524).

### Questions

- Not read in full: whether every other entry point of the delegate needs the account's own signature or call.
