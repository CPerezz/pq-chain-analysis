---
id: contract-b824534a-7702-own-key-only
format: 2
title: Account's ERC-1271 signatures stop if it takes its delegate logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  code: bytecode
  code_url: https://etherscan.io/address/0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb#code
  copies: 1
value:
  usd: 2
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  is: delegation
  target: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  says: the account's code is an EIP-7702 delegation to the unverified logic 0x0e9c1454
  for:
  - action
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  is: '30181489025300'
  says: the account holds 0.0000302 ETH
  for:
  - notes
- id: nonce-at
  nonce: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  is: 1815
  says: the account's nonce is 1,815 at the block
  for:
  - evidence-3
  - what
- id: nonce-before
  nonce: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  is: 1814
  at: 26362311
  says: its nonce was 1,814 just before block 26,362,312, the same 1,815 after
  for:
  - evidence-3
  - what
- id: lasttx
  tx: '0x66e1fa5482ab114e403bcbc11c4c82dce86daf06b306b6d177bcc739ef621623'
  to: '0x4cd00e387622c35bddb9b4c962c136462338bc31'
  ok: true
  says: the account's transaction at nonce 1,814, block 26,362,312 (7 Nov 2026), succeeded
  for:
  - evidence-3
  - what
- id: erc1271
  selector: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  fn: isValidSignature(bytes32,bytes)
  says: the logic answers ERC-1271 isValidSignature
  for:
  - evidence-1
- id: ec
  bytecode: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  has: 60015afa156105ce575f516001600160a01b0316801515908161187e57
  says: the code calls the ecrecover precompile and requires a non-zero recovered address
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  has: 5b905030145f611861
  says: the recovered address is compared with the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  has: 630b135d3f60e11b
  says: the ERC-1271 magic value is returned only on the branch where that comparison holds
  for:
  - evidence-1
  - what
- id: badsig
  call: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a signature recovering another address gets 0xffffffff, not the magic value
  for:
  - evidence-1
  - what
- id: selfno
  call: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  data: '0x5c3e976000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x29c3b7ee'
  says: the batch call reverts for a caller other than the account
  for:
  - action
  - evidence-2
  - what
- id: selfok
  call: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  data: '0x5c3e976000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: the batch call runs when the account calls itself
  for:
  - evidence-2
  - what
- id: inch
  call: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  data: '0xadf38ba10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b824534a00af0d9fa1d2defbb2dd44b0435ba4bb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x111111125421ca6dc452d289314280a0f8842a65'
  reverts_with: '0x80cb55e2'
  says: the 1inch taker callback from the 1inch router reverts when no self call set the lock
  for:
  - evidence-2
  - what
- id: v4
  call: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  data: '0x91dd73460000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000004444c5dc75cb358380d2e3de08a90'
  reverts_with: '0x80cb55e2'
  says: the Uniswap v4 unlock callback from the PoolManager reverts when no self call set the lock
  for:
  - evidence-2
  - what
- id: no4337a
  selector: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.7 validateUserOp
  for:
  - what
- id: no4337b
  selector: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.6 validateUserOp
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: r-taker
  call: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  fn: takerInteraction((uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256),bytes,bytes32,address,uint256,uint256,uint256,bytes)()
  args:
  - - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2222222222222222222222222222222222222222'
  - 0
  - 0
  - 0
  - 0x
  from: '0x111111125421ca6dc452d289314280a0f8842a65'
  reverts_with: '0xc4003aff'
  says: 'the 1inch takerInteraction (0xadf38ba1), even from the 1inch router, rejects any taker but the account
    itself: the account fills orders ...'
  for:
  - whose
- id: r-inch-router
  bytecode: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  has: 111111125421ca6dc452d289314280a0f8842a65
  says: the logic hard-codes the 1inch v6 router
  for:
  - whose
- id: r-poolmgr
  bytecode: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  has: 04444c5dc75cb358380d2e3de08a90
  says: the logic hard-codes the Uniswap v4 PoolManager
  for:
  - whose
- id: r-venue
  selector: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  fn: venue(address)
  says: 'the logic keeps a venue(address) allowlist: a trading executor'
  for:
  - whose
- id: r-deploy-before
  nonce: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  is: 155
  at: 26060604
  says: the account's nonce was 155 before block 26,060,605; CREATE(0xb824534a…, 155) = 0x0e9c145436b2da963461ad3047f65d4b93e8805e
  for:
  - whose
- id: r-deploy-after
  nonce: '0xb824534a00af0d9fa1d2defbb2dd44b0435ba4bb'
  is: 156
  at: 26060605
  says: the account sent its nonce-155 transaction in block 26,060,605
  for:
  - whose
- id: r-logic-before
  code: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  is: empty
  at: 26060604
  says: the logic had no code before block 26,060,605
  for:
  - whose
- id: r-logic-after
  code: '0x0e9c145436b2da963461ad3047f65d4b93e8805e'
  is: contract
  at: 26060605
  says: 'the logic has code from block 26,060,605: the account deployed it with its nonce-155 transaction'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b824534a, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: funds-locked is wrong; set impact: liveness. As real code the account could not move
    anything with or without EIP-8151 (EIP-3607; every value-moving function is self-only or needs a self-set lock),
    so the lock is not EIP-8151''s; EIP-8151 only ends its ERC-1271 answers (rulings: impact says what EIP-8151
    causes; funds-locked only for a 2,300-gas sole exit). Same as filed simple7702-95026a33.; what-3 and title:
    replace ''As real code it could not sign or send: funds lock.'' with ''As real cod (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Copy row added in this review (EIP-7702 trading-bot account on its own delegate logic 0x0e9c1454,
    the family''s only member): isValidSignature accepts only the account''s own key, so as real code its ERC-1271
    answers stop; the delegation keeps working; last transaction found 2026-11-07. INFORMATIONAL PQ-20, liveness,
    whose operator, candidate. Refuter''s impact, title, what-3 and whose fixes applied by the reader with its checks;
    resubmitted ACCEPTED.'
related: []
---

## What happens

It runs its own unverified logic through an EIP-7702 delegation, which keeps working; last transaction found 2026-11-07. Its isValidSignature accepts only its own ECDSA key; batch and callbacks run only in its own self-call. As real code it recovers nothing, so its ERC-1271 signatures stop counting.

## Evidence

- The [logic](https://etherscan.io/address/0x0e9c145436b2da963461ad3047f65d4b93e8805e#code) returns the ERC-1271 magic value only when ECDSA recovers the account's own address.
- Its [batch call](https://etherscan.io/address/0x0e9c145436b2da963461ad3047f65d4b93e8805e#code) reverts for any caller but the account; its 1inch and Uniswap v4 callbacks need that self call first.
- The account's [last transaction found](https://etherscan.io/tx/0x66e1fa5482ab114e403bcbc11c4c82dce86daf06b306b6d177bcc739ef621623) is from 7 Nov 2026 (block 26,362,312).

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x0e9c1454, 17,339 bytes of unverified code that this account deployed at block 26,060,605. Its one recovery is in isValidSignature (0x1626ba7e): a 65-byte signature with s in the lower half goes to the ecrecover precompile with all but 1/64 of the gas, and the magic value is returned only when the result is non-zero and equals ADDRESS, else 0xffffffff. The batch call 0x5c3e9760 and the other state-changing entry points (0x3c899887, 0x8e0be4b2) require CALLER == ADDRESS (error 0x29c3b7ee). The 1inch taker callback (0xadf38ba1, caller 0x11111112...2a65) and the Uniswap v4 unlockCallback (0x91dd7346, caller the PoolManager) also require a transient lock that only those self calls set (error 0x80cb55e2). The fallback accepts plain ETH and otherwise acts as a swap callback only for a pool address stored in transient storage during a self call; a stranger's call reverts (0x6f61f641). The ERC-721/1155 receiver hooks are pure. No validateUserOp selector exists. Under EIP-8151 a delegation still recovers, so nothing changes while the account stays delegated. If the account took this logic as real code, its own ECDSA signatures would stop counting in isValidSignature, EIP-3607 would stop it sending transactions, and no other caller can start the self call that moves its tokens or ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a break with nobody migrating: the recovery forwards all but 1/64 of the gas (GAS before STATICCALL), no fixed amount.
- Ruled out: a stored key, admin or ERC-1271 to another contract: the only recovery is compared with ADDRESS; no storage key, no validateUserOp.
- Ruled out: an open exit: a stranger's batch call reverts (0x29c3b7ee); the 1inch and v4 callbacks from their real callers revert with the lock unset (0x80cb55e2); the fallback with data reverts for a stranger.
- Ruled out: whose: the account's own balance (0.0000302 ETH and the tool's 12 priced tokens, about $2); nothing shows its key is a team's operator key.
- Ruled out: activity: nonce 1,814 at block 26,362,311 and 1,815 at 26,362,312 and at the study block; the transaction in block 26,362,312 is 0x66e1fa54...1623, a call with ETH to 0x4cd00e38...bc31. Nonce 149 at block 26,060,000.
- Ruled out: rows to add: none; the delegate code's own row 0x0e9c1454 was removed, and this account is the family's only member in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
