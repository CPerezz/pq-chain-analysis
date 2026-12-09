---
id: contract-7070dde5-7702-own-key-only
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
  address: '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x0000000035a740e62ca1cb8558028942e7d61a7e#code
  proxy_of: null
  copies: 1
  family: '0x5e91042e35bd3a2411a52b10d5c1b2d054629c543710571d2821cec8c5bab539'
  upgradeable: null
  admin: null
value:
  usd: 4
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
  code: '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  is: delegation
  target: '0x0000000035a740e62ca1cb8558028942e7d61a7e'
  says: the account's code is an EIP-7702 delegation to 0x00000000
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  is: 35
  says: the account's nonce is 35
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  is: '2979184189239730'
  says: the account holds 0.003 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  data: '0x1626ba7e8481a0309ae70e5d714885c27615206dbe59001da5c173c888602c8699751b76000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000411168c3ab51609a5ba94ae37b5b503fd66bb59fab9a8f16c52df38247a11f4cb544afbaa29d66b271c4a272cc66ab15df4f4e29b82ad865638612dd1182a849e01c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  data: '0x1626ba7e8481a0309ae70e5d714885c27615206dbe59001da5c173c888602c8699751b7600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d0073d17567217ca5269a87807848e0f6e19cc5cc897751164545fbefad800582a38abefb7add8d7805bf84cfd66aa41fc2de77d9ae598d48802ab36e170b9611c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x89fcd676601061df651d54ee5de7073082cd678ec7082a5dcf6d1e46f7b2c526'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x0000000035a740e62ca1cb8558028942e7d61a7e'
  has: 40830152606082015282805260015afa15610b16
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

- The [account](https://etherscan.io/address/0x7070dde58c805de5737016dfa7b9e3c2d0eea87e)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x89fcd676601061df651d54ee5de7073082cd678ec7082a5dcf6d1e46f7b2c526) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x0000000035a740e62ca1cb8558028942e7d61a7e#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x7070dde58c805de5737016dfa7b9e3c2d0eea87e) delegates to this code, has nonce 35 and holds 0.003 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x0000000035a740e62ca1cb8558028942e7d61a7e (unverified). From the decompiled code: it names itself EIP7702StatelessDeleGator (a copy of MetaMask's); execute (0xe9ae5c53) and the deposit functions answer only the account itself; executeFromExecutor (0xd691c964) answers only its delegation manager 0x00000000, an unverified contract, which redeems delegations; isValidSignature recovers the signer. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0x0000000035a740e62ca1cb8558028942e7d61a7e; type-4 authorizations since 2026-10-20 show 4 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x89fcd676601061df651d54ee5de7073082cd678ec7082a5dcf6d1e46f7b2c526: the hash keccak256(0x05 || rlp([1, delegate, 0])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 23 of the post-snapshot proxy rows of #524).

### Questions

- Whether the unverified delegation manager 0x00000000ceee13253f1f6a27452a4b401690ce8f redeems only delegations the account signed.
- Not read in full: whether every other entry point of the delegate needs the account's own signature or call.
