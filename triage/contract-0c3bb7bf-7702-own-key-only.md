---
id: contract-0c3bb7bf-7702-own-key-only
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
  address: '0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0#code
  proxy_of: null
  copies: 3
  family: '0x0b6aa46b9a4d3b5e894200df5303e0e23442acc667af2dc44a4ad66911b9e2e6'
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
  code: '0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02'
  is: delegation
  target: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  says: the account's code is an EIP-7702 delegation to 0x8da00456
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02'
  is: 6
  says: the account's nonce is 6
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02'
  is: '44804858285274'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02'
  data: '0x1626ba7e3ba3282942322b43c428d34fc06645ba5843ea9bf6cdef49dc1e94d5664872c000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041fb4ad60fbf9087ff5b0ad8d540810d2f6088c09b80e167a4bb33f54896749a1c4674f02c16bc6acecae10ab90290ed8df6c290eb1cb04fcdf093f942110a1a8a1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02'
  data: '0x1626ba7e3ba3282942322b43c428d34fc06645ba5843ea9bf6cdef49dc1e94d5664872c0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414dcc2d38ef1eed4eb100f532ab600ab41764fd7e359d8945dbdac33c8364379d3a849b6191097a28f9543985916747de60ddc7f164f65d8192cb53ad5654eac51c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x2953f16ee5c9d8be2a3d141ad24b5854eb69edd184de45d6dfec0b7db3181b63'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  has: 40830152606082015282805260015afa156109d5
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

- The [account](https://etherscan.io/address/0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x2953f16ee5c9d8be2a3d141ad24b5854eb69edd184de45d6dfec0b7db3181b63) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02) delegates to this code, has nonce 6 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0 (unverified). From the decompiled code: isValidSignature recovers the signer; validateUserOp (0x19822f7c) answers only EntryPoint 0.8; the execute functions (0xb61d27f6, 0x34fcd5be) run only for the account itself or EntryPoint 0.8; two functions (0x6296a5dc, 0xdbe8fa83) are gated on caller 0xf362080f, an unverified contract; executeFromExecutor (0xd691c964) answers only MetaMask's DelegationManager 0xdb9b1e94, which redeems delegations the account signs. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 3 new accounts delegating to 0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0; type-4 authorizations since 2026-10-20 show 4 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x2953f16ee5c9d8be2a3d141ad24b5854eb69edd184de45d6dfec0b7db3181b63: the hash keccak256(0x05 || rlp([1, delegate, 5])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 4 of the post-snapshot proxy rows of #524).

### Questions

- What the unverified contract 0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1 can make the account do through 0x6296a5dc and 0xdbe8fa83, and who controls it.
- Not read in full: whether every other entry point of the delegate needs the account's own signature or call.
