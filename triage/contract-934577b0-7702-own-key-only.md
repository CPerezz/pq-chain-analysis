---
id: contract-934577b0-7702-own-key-only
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
  address: '0x934577b09742a5e0be7c1f9f074c5b3e2b7e6ba9'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x5752c77b08de5955a7144d31d482bb21fa372192#code
  proxy_of: null
  copies: 3
  family: '0x6e19d7a527527fedabe942a834b3cd1f55a8b1c3fd4ff441ab25007987215b96'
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
  code: '0x934577b09742a5e0be7c1f9f074c5b3e2b7e6ba9'
  is: delegation
  target: '0x5752c77b08de5955a7144d31d482bb21fa372192'
  says: the account's code is an EIP-7702 delegation to 0x5752c77b
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x934577b09742a5e0be7c1f9f074c5b3e2b7e6ba9'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x934577b09742a5e0be7c1f9f074c5b3e2b7e6ba9'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x934577b09742a5e0be7c1f9f074c5b3e2b7e6ba9'
  data: '0x1626ba7e1cc68925d91d249036fcd7dcf10433c89bb987f839a22d040a022d8abd3a866a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414abebc791baa1d340667f543bce43cbe5ec5bcfcde234ec3636d62ee53a2320b0f511be2eac2e82631aa0e78269f44f96206a9accf9c92c5f43763ea6f8027b11c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x934577b09742a5e0be7c1f9f074c5b3e2b7e6ba9'
  data: '0x1626ba7e1cc68925d91d249036fcd7dcf10433c89bb987f839a22d040a022d8abd3a866a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000416e9572c895743b0633ac2471a5f1cf3ca0d8f8a76a4564cefe102213b1987dda2ca0a403a627b9d376dd6e607ddd7cf3cf8393b6c33a643dd7964bb5ad9f6b271b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x67e7c654557511819057f45c2cadfa90a2aded6d7056edb4367aa19f51e0a0b2'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x5752c77b08de5955a7144d31d482bb21fa372192'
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

- The [account](https://etherscan.io/address/0x934577b09742a5e0be7c1f9f074c5b3e2b7e6ba9)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x67e7c654557511819057f45c2cadfa90a2aded6d7056edb4367aa19f51e0a0b2) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x5752c77b08de5955a7144d31d482bb21fa372192#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x934577b09742a5e0be7c1f9f074c5b3e2b7e6ba9) delegates to this code, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x5752c77b08de5955a7144d31d482bb21fa372192 (unverified). From the decompiled code: the executing and session functions (0x893aa9f6, 0x05e3ea13, revokeSession, readAndUpdateNonce) run only when the account calls itself; validateSession and validateValidator read signed sessions; isValidSignature recovers the signer. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 3 new accounts delegating to 0x5752c77b08de5955a7144d31d482bb21fa372192; type-4 authorizations since 2026-10-20 show 3 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x67e7c654557511819057f45c2cadfa90a2aded6d7056edb4367aa19f51e0a0b2: the hash keccak256(0x05 || rlp([1, delegate, 0])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 27 of the post-snapshot proxy rows of #524).

### Questions

- Whether a session key the account registered can move what it holds.
- Not read in full: whether every other entry point of the delegate needs the account's own signature or call.
