---
id: contract-a86322a7-7702-own-key-only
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
  address: '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xadcb814812ca5d40d44d70917fb4cf945bf45b9f#code
  proxy_of: null
  copies: 4
  family: '0x9d57acb689441d425c0021c0ef65ce338a99277a114ac1a892547d05b0900c9e'
  upgradeable: null
  admin: null
value:
  usd: 27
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
  code: '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: delegation
  target: '0xadcb814812ca5d40d44d70917fb4cf945bf45b9f'
  says: the account's code is an EIP-7702 delegation to 0xadcb8148
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: 962
  says: the account's nonce is 962
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '6658083501866621'
  says: the account holds 0.0067 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '2004889'
  says: the account holds 2 USDT
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '5135795'
  says: the account holds 5.14 USDC
  for:
  - evidence-3
- id: steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '1764702506383970'
  says: the account holds 0.0018 stETH
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '3220461601279951576'
  says: the account holds 3.22 DAI
  for:
  - evidence-3
- id: sdai
  call: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '962293055319129333'
  says: the account holds 0.9623 sDAI
  for:
  - evidence-3
- id: uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '381780076155372235'
  says: the account holds 0.3818 UNI
  for:
  - evidence-3
- id: frax
  call: '0x853d955acef822db058eb8505911ed77f175b99e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  is: '1751814037582745268'
  says: the account holds 1.75 FRAX
  for:
  - evidence-3
- id: own1271
  call: '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  data: '0x1626ba7eff99484a298915c0ea18ab3992bb8c76e53bb085edc91aa2d8e7d4721027aad100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041f925be6359a07d7b30805ee82d5fb51c1bfaa116761c043fd99988158cbaf3a90e4fcb3b9639e321c88b6ae7f907f2b11fa3cb464eab4537a9f6776e8bb0b5701c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0xa86322a72bd98c269e0d72dc79594a25e3461b0b'
  data: '0x1626ba7eff99484a298915c0ea18ab3992bb8c76e53bb085edc91aa2d8e7d4721027aad10000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004193de83e8ddbbad1c558aaff5bf547b40d7708251cd81434c7648e7fa6bc720de4d290c282ca2d1d77cc294c4213f9e3fa0ea03aefe258979451b570fe7cfb7081b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd93c0665'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x03dde9bc0bb5a2713205e389a1f776f4f4bfa1ee376f55304ad37d0f1ad4312e'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0xadcb814812ca5d40d44d70917fb4cf945bf45b9f'
  has: 40830152606082015282805260015afa1561023f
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

- The [account](https://etherscan.io/address/0xa86322a72bd98c269e0d72dc79594a25e3461b0b)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x03dde9bc0bb5a2713205e389a1f776f4f4bfa1ee376f55304ad37d0f1ad4312e) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0xadcb814812ca5d40d44d70917fb4cf945bf45b9f#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0xa86322a72bd98c269e0d72dc79594a25e3461b0b) delegates to this code, has nonce 962 and holds 0.0067 ETH, 2 USDT, 5.14 USDC, 0.0018 stETH, 3.22 DAI, 0.9623 sDAI, 0.3818 UNI and 1.75 FRAX.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xadcb814812ca5d40d44d70917fb4cf945bf45b9f (unverified). From the decompiled code: validateUserOp (0x19822f7c) answers only EntryPoint 0.8; isValidSignature recovers the signer; five other entry points (0xf0513f6e, 0x6b47a02c, 0x3b135650, 0x9265bb9d, 0x19d1a4d5) run calls through internal routines the decompiler does not show. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 4 new accounts delegating to 0xadcb814812ca5d40d44d70917fb4cf945bf45b9f; type-4 authorizations since 2026-10-20 show 4 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x03dde9bc0bb5a2713205e389a1f776f4f4bfa1ee376f55304ad37d0f1ad4312e: the hash keccak256(0x05 || rlp([1, delegate, 960])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 48 of the post-snapshot proxy rows of #524).

### Questions

- Whether the five entry points 0xf0513f6e, 0x6b47a02c, 0x3b135650, 0x9265bb9d and 0x19d1a4d5 need the account's own signature.
- Not read in full: whether every other entry point of the delegate needs the account's own signature or call.
