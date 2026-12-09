---
id: contract-57acdfde-7702-own-key-only
format: 2
title: Account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x57acdfde07004dbf6f1ad8b426e38837fdc866e6'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1#code
  proxy_of: null
  copies: 1
  family: '0xef08c9ecb809d5a8886f2479a246d9f05bcdff72c30d9fbb3498c4c3a4554940'
  upgradeable: null
  admin: null
value:
  usd: 2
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
  code: '0x57acdfde07004dbf6f1ad8b426e38837fdc866e6'
  is: delegation
  target: '0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1'
  says: the account's code is an EIP-7702 delegation to 0x1b605a72
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x57acdfde07004dbf6f1ad8b426e38837fdc866e6'
  is: 10
  says: the account's nonce is 10
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x57acdfde07004dbf6f1ad8b426e38837fdc866e6'
  is: '22410816737143'
  says: the account holds 0.00002 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x57acdfde07004dbf6f1ad8b426e38837fdc866e6'
  is: '1283339'
  says: the account holds 1.28 USDC
  for:
  - evidence-3
- id: own1271
  call: '0x57acdfde07004dbf6f1ad8b426e38837fdc866e6'
  data: '0x1626ba7e6c1fc388c7e7b7151a5ccbd9b9b20ab7d3ff4afe2a178eebd3b2adf04f6f5024000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410d4c81b120328f2924a9e2f6c867e3c181c4c6a5b903fd4917f8f39382590e0323d7804a3741df714a3cbb7d62e9c25ba4f79eef55517bbb6c9d077edb8527371c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x57acdfde07004dbf6f1ad8b426e38837fdc866e6'
  data: '0x1626ba7e6c1fc388c7e7b7151a5ccbd9b9b20ab7d3ff4afe2a178eebd3b2adf04f6f502400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041695b819bb34ce99ee6443ee32d2cedabfa909eca9a806ea327dc6758b341810d7b388da32631c0ff1c0187108081d2dcd3c6235d80311ac1f0a2ac13b7497cd71b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xdb2e9d245fce37f083f2bd15eebc581977564c1d58f440f753db9e2dad16c723'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1'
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
- id: stranger-exec
  call: '0x57acdfde07004dbf6f1ad8b426e38837fdc866e6'
  fn: 'execute(address,uint256,bytes)'
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0'
  - '0x'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'not from self or EntryPoint'
  says: 'execute called by any other address is refused'
  for:
  - notes
- id: swap-gate
  bytecode: '0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1'
  has: '303314158061052f57'
  says: '0xcd43d32e compares the caller with the account itself'
  for:
  - notes
- id: userop-sig
  bytecode: '0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1'
  has: '6000306108b68484610aa2565b6001600160a01b031614'
  says: 'validateUserOp compares the recovered signer with the account''s own address'
  for:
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
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute self/EntryPoint only; validateUserOp recovers to account (userop-sig); 0xcd43d32e self-only; 0.00002 ETH, 1271 and node values confirmed"
  claims: "dae020d774e7089c5aea0d3f3e1298815f30fd15db282da1be026825d714f049"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0x57acdfde07004dbf6f1ad8b426e38837fdc866e6)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xdb2e9d245fce37f083f2bd15eebc581977564c1d58f440f753db9e2dad16c723) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x57acdfde07004dbf6f1ad8b426e38837fdc866e6) delegates to this code, has nonce 10 and holds 0.00002 ETH and 1.28 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1 (unverified). execute (0xb61d27f6) and executeBatch (0x34fcd5be) answer only the account itself or EntryPoint 0.8; 0xcd43d32e answers only the account itself and pays a fee to the delegate's collector; validateUserOp answers only the EntryPoint and accepts only a signature that recovers to the account; isValidSignature recovers the signer; the rest are views and token-receiver hooks. No entry point accepts another key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0x1b605a7263b68bbe165d7988dd6f0ee4230cf1a1; type-4 authorizations since 2026-10-20 show 1 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0xdb2e9d245fce37f083f2bd15eebc581977564c1d58f440f753db9e2dad16c723: the hash keccak256(0x05 || rlp([1, delegate, 4])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Second reading (#722): every selector of the delegate read from its bytecode; a call to execute from another address reverts.
- In use: the account holds 22,410,816,737,143 wei at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 80 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): every entry point answers only the account or the EntryPoint, whose user operations need the account's own signature.
