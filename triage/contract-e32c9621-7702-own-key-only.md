---
id: contract-e32c9621-7702-own-key-only
format: 2
title: Account's own signatures stop if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xe32c96215ff5bdfb1a6714f47dce4a7cbab34447'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xc92281bf741eeaabf8e521f875a7025aec40e58c#code
  proxy_of: null
  copies: 8
  family: '0x8dd8cd6a5776603d4136c473eee783522f24f03b0ef670030d0d4c6a4b1745b1'
  upgradeable: null
  admin: null
value:
  usd: 340
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xe32c96215ff5bdfb1a6714f47dce4a7cbab34447'
  is: delegation
  target: '0xc92281bf741eeaabf8e521f875a7025aec40e58c'
  says: the account's code is an EIP-7702 delegation to 0xc92281bf
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0xe32c96215ff5bdfb1a6714f47dce4a7cbab34447'
  is: 12
  says: the account's nonce is 12
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe32c96215ff5bdfb1a6714f47dce4a7cbab34447'
  is: '0'
  says: the account holds 0 ETH
  for: &id001
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe32c96215ff5bdfb1a6714f47dce4a7cbab34447'
  is: '339850000'
  says: the account holds 340 USDC
  for: *id001
- id: ec
  bytecode: '0xc92281bf741eeaabf8e521f875a7025aec40e58c'
  has: 6020604051602081039080840390855afa
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: err
  bytecode: '0xc92281bf741eeaabf8e521f875a7025aec40e58c'
  has: 454950373730323a20696e76616c6964207369676e617475726500
  says: 'the signed path reverts with "EIP7702: invalid signature"'
  for:
  - what
  - evidence-1
  - justification
  - action
- id: caller
  bytecode: '0xc92281bf741eeaabf8e521f875a7025aec40e58c'
  has: 09a63fd7498b742161fbc064bc01876e1f369edd
  says: a fixed caller is compared with CALLER in the sweep functions
  for:
  - notes
  - evidence-3
- id: dest
  bytecode: '0xc92281bf741eeaabf8e521f875a7025aec40e58c'
  has: c1039cc85bb9251d5168a689a1a1b9babd9c9f2316145b1561
  says: sweeps go to a fixed address
  for:
  - notes
  - evidence-3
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
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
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

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and accepts it only from the account's own address. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0xc92281bf741eeaabf8e521f875a7025aec40e58c#code) runs a signed batch only when the signer is the account itself ("EIP7702: invalid signature").
- The [account](https://etherscan.io/address/0xe32c96215ff5bdfb1a6714f47dce4a7cbab34447) delegates to this code, has nonce 12 and holds 0 ETH and 340 USDC.
- A fixed caller can sweep the account's ETH, tokens and NFTs to a fixed address with no signature, as the [bytecode](https://etherscan.io/address/0xc92281bf741eeaabf8e521f875a7025aec40e58c#code) shows.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xc92281bf741eeaabf8e521f875a7025aec40e58c (unverified). execute(calls, signature) (0x6171d1c9) hashes the calls with the chain id, the account's address and its nonce, recovers the signer (precompile at 0x10d6) and reverts with "EIP7702: invalid signature" unless it is the account. A fixed caller, 0x09a63fd7498b742161fbc064bc01876e1f369edd, can call sweepERC20, sweepERC721 and an unwrap function without any signature; they send the account's assets to the fixed address 0xc1039cc85bb9251d5168a689a1a1b9babd9c9f23. So migrating would not lock what the account holds: that caller could still move it. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 8 new accounts delegating to 0xc92281bf741eeaabf8e521f875a7025aec40e58c; type-4 authorizations since 2026-10-20 show 8 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another signer: the only ecrecover call site is in execute.
- Ruled out: funds-locked: the fixed caller's sweep functions check CALLER, not a signature, and keep working after the account takes code.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 41 of the post-snapshot proxy rows of #524).
- 2026-12-10: judged not affected (parithosh:01a25b36-9d47, on #542): the fixed caller's sweep functions check CALLER, not a signature, and keep working after the account takes code, so nothing the holder moves depends on the account's own signature.

### Questions

- The comparison with address(this) is read from the decompiled code ("EIP7702: invalid signature"); no account's own signature has been replayed against it.
