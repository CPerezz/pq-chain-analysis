---
id: contract-500ad6f4-7702-own-key-only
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
  address: '0x500ad6f4a903500d1fff993ca9c4eb2c5fe2ad86'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000d185507b193fb99bd8af09b96404d987#code
  proxy_of: null
  copies: 9
  family: '0x203f1febfaad0bdf3079003ebdde40f9b53e9a4906c703e5952f33f159317c6a'
  upgradeable: null
  admin: null
value:
  usd: 10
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
  code: '0x500ad6f4a903500d1fff993ca9c4eb2c5fe2ad86'
  is: delegation
  target: '0x00000000d185507b193fb99bd8af09b96404d987'
  says: the account's code is an EIP-7702 delegation to 0x00000000
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x500ad6f4a903500d1fff993ca9c4eb2c5fe2ad86'
  is: 8
  says: the account's nonce is 8
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x500ad6f4a903500d1fff993ca9c4eb2c5fe2ad86'
  is: '7167319758782462'
  says: the account holds 0.0072 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x500ad6f4a903500d1fff993ca9c4eb2c5fe2ad86'
  data: '0x1626ba7efe3a5f9b9bd4f56c0a7fbc343592b7c447bc066a7a04e0dd35918aab7ed6d08b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041446e3796aa77fae306c3d65031a0945c317d8545bdddf5f051b77953be34da0655fb4708a3fff1283aa73f36e28ce6af4b30d396647d8e9d64c261f49318a5ee1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x500ad6f4a903500d1fff993ca9c4eb2c5fe2ad86'
  data: '0x1626ba7efe3a5f9b9bd4f56c0a7fbc343592b7c447bc066a7a04e0dd35918aab7ed6d08b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041aab4c9305c93d5b21019911f9fb6c2975b9c466ac97c9c822aa1e8666dbebcbd7d30b60e19b2252fe01bc6c5b9a7346df3e2ad5451a9f1ac7d025f874a9ce03f1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xb4725964108dfa675d93aab38050d300622ae286a8a9202990545714f050427d'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x00000000d185507b193fb99bd8af09b96404d987'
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

- The [account](https://etherscan.io/address/0x500ad6f4a903500d1fff993ca9c4eb2c5fe2ad86)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xb4725964108dfa675d93aab38050d300622ae286a8a9202990545714f050427d) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x00000000d185507b193fb99bd8af09b96404d987#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x500ad6f4a903500d1fff993ca9c4eb2c5fe2ad86) delegates to this code, has nonce 8 and holds 0.0072 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x00000000d185507b193fb99bd8af09b96404d987 (unverified). From the decompiled code: it names itself EIP7702StatelessDeleGator (a copy of MetaMask's); execute (0xe9ae5c53) and the deposit functions answer only the account itself; executeFromExecutor (0xd691c964) answers only its delegation manager 0x00000000, an unverified contract, which redeems delegations; isValidSignature recovers the signer. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 9 new accounts delegating to 0x00000000d185507b193fb99bd8af09b96404d987; type-4 authorizations since 2026-10-20 show 10 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0xb4725964108dfa675d93aab38050d300622ae286a8a9202990545714f050427d: the hash keccak256(0x05 || rlp([1, delegate, 0])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 12 of the post-snapshot proxy rows of #524).

### Questions

- Whether the unverified delegation manager 0x000000002fbb860124472bbeaea635c0374b629a redeems only delegations the account signed.
- Not read in full: whether every other entry point of the delegate needs the account's own signature or call.
