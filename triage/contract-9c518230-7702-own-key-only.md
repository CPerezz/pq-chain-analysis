---
id: contract-9c518230-7702-own-key-only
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
  address: '0x9c518230b6ff2e4452906eacf4286b4f2f43909a'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x5b33248711b8e16547624381c6c6fdf962d0bd76#code
  proxy_of: null
  copies: 4
  family: '0xbf8109a73d2bf2b71380eb0c2ab28d55fbe6bc121ff319e9b104d0165cc02fbb'
  upgradeable: null
  admin: null
value:
  usd: 6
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
  code: '0x9c518230b6ff2e4452906eacf4286b4f2f43909a'
  is: delegation
  target: '0x5b33248711b8e16547624381c6c6fdf962d0bd76'
  says: the account's code is an EIP-7702 delegation to 0x5b332487
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x9c518230b6ff2e4452906eacf4286b4f2f43909a'
  is: 881
  says: the account's nonce is 881
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9c518230b6ff2e4452906eacf4286b4f2f43909a'
  is: '1981933152141498'
  says: the account holds 0.002 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9c518230b6ff2e4452906eacf4286b4f2f43909a'
  is: '1065481'
  says: the account holds 1.07 USDC
  for:
  - evidence-3
- id: aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9c518230b6ff2e4452906eacf4286b4f2f43909a'
  is: '12517285660361279'
  says: the account holds 0.0125 AAVE
  for:
  - evidence-3
- id: own1271
  call: '0x9c518230b6ff2e4452906eacf4286b4f2f43909a'
  data: '0x1626ba7e9ffb5ab26f7ca774d7c947604663fc4f131ca9e0f953820a978641a95f5b0e7c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c688476d3410bc1267304ab873fbb601ab4eaa3fe95eccca10268298118886a468dd198c1876e9e2ced562f904718fec4940ae7e5254cd9d84feddfd0aca1dda1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x9c518230b6ff2e4452906eacf4286b4f2f43909a'
  data: '0x1626ba7e9ffb5ab26f7ca774d7c947604663fc4f131ca9e0f953820a978641a95f5b0e7c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000416785512eea66ec3d7f48c4b941bbb06bbb8e0efd3a9eb98d6ad9e5dc86e5468c1309d2658d4808adb1bac4b89ddc25dafedd18ccc9d6e7cca8d86049296398631c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x2414273bb410ef87a84d185cb0adc3de307dcc72649f979a78f4313095352aff'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x5b33248711b8e16547624381c6c6fdf962d0bd76'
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

- The [account](https://etherscan.io/address/0x9c518230b6ff2e4452906eacf4286b4f2f43909a)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x2414273bb410ef87a84d185cb0adc3de307dcc72649f979a78f4313095352aff) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x5b33248711b8e16547624381c6c6fdf962d0bd76#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x9c518230b6ff2e4452906eacf4286b4f2f43909a) delegates to this code, has nonce 881 and holds 0.002 ETH, 1.07 USDC and 0.0125 AAVE.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x5b33248711b8e16547624381c6c6fdf962d0bd76 (unverified). From the decompiled code: validateUserOp (0x19822f7c) answers only EntryPoint 0.8; isValidSignature recovers the signer; five other entry points (0xf0513f6e, 0x6b47a02c, 0x3b135650, 0x9265bb9d, 0x19d1a4d5) run calls through internal routines the decompiler does not show. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 4 new accounts delegating to 0x5b33248711b8e16547624381c6c6fdf962d0bd76; type-4 authorizations since 2026-10-20 show 4 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x2414273bb410ef87a84d185cb0adc3de307dcc72649f979a78f4313095352aff: the hash keccak256(0x05 || rlp([1, delegate, 880])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 58 of the post-snapshot proxy rows of #524).

### Questions

- Whether the five entry points 0xf0513f6e, 0x6b47a02c, 0x3b135650, 0x9265bb9d and 0x19d1a4d5 need the account's own signature.
- Not read in full: whether every other entry point of the delegate needs the account's own signature or call.
