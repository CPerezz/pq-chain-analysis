---
id: contract-8aa4243e-7702-own-key-only
format: 2
title: Account's signatures stop if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x6d94554900937c5b3efb52ed21c09a4953b7c451#code
  proxy_of: null
  copies: 41
  family: '0x6f656c4f4becb874b7eb2aaf0656a9ff808102bac8da7a9b1cb3ac868bc1f015'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  is: delegation
  target: '0x6d94554900937c5b3efb52ed21c09a4953b7c451'
  says: the account's code is an EIP-7702 delegation to 0x6d945549
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  is: 979
  says: the account's nonce is 979
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  data: '0x1626ba7e9fe5534adb164a37f045f3dc514101f179d4e074d8aa8e20e0eef4ce02a7daa60000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004162dfb872bc29bcd1e02b5673c1382bb281cb606a7ad6cd52190020d3c14e8c35691cf2ed90759610e978dbb255cdf265ed9c52db64860df6793db087c4b60e0a1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  data: '0x1626ba7e9fe5534adb164a37f045f3dc514101f179d4e074d8aa8e20e0eef4ce02a7daa6000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415e791f574383547b1c3fd5294c531eb6f812a78ca9c6cf51e7aafc71c2946a2b2ee7ab43e55df384b699be9d254941c4fea38df41719813a5315fd626a7cdbfb1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x1c6d78798d2dd520fbd8e377f48753c9a6c0b8017a0e711ecd036b569f467041'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x6d94554900937c5b3efb52ed21c09a4953b7c451'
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

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x1c6d78798d2dd520fbd8e377f48753c9a6c0b8017a0e711ecd036b569f467041) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x6d94554900937c5b3efb52ed21c09a4953b7c451#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf) delegates to this code, has nonce 979 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x6d94554900937c5b3efb52ed21c09a4953b7c451 (unverified). From the decompiled code: the owner, fee wallet, pause and block list are functions that run only at the delegate's own address (they revert when address(this) is not 0x6d945549); in the account, isValidSignature recovers the signer. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 41 new accounts delegating to 0x6d94554900937c5b3efb52ed21c09a4953b7c451; type-4 authorizations since 2026-10-20 show 120 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x1c6d78798d2dd520fbd8e377f48753c9a6c0b8017a0e711ecd036b569f467041: the hash keccak256(0x05 || rlp([1, delegate, 978])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 29 of the post-snapshot proxy rows of #524).

### Questions

- Whether the service run at the delegate's own address can move what a delegated account holds without that account's signature.
- Not read in full: whether every other entry point of the delegate needs the account's own signature or call.
