---
id: contract-42310a08-7702-own-key-only
format: 2
title: Sponsored-transfer account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  code: decompiled
  code_url: code/0xa6848a226cbc300840dbf448c746fc52218071ec55c219c77d19f93748838c46.sol
  copies: 18
  family: b4fc58459517cc12d32717f4ccbfc773
value:
  usd: 2052
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: delegation
  target: '0xff4ec79660d77186edb499413cf2d099460b9968'
  says: the account's code is an EIP-7702 delegation to 0xff4ec796
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: rec
  bytecode: '0xff4ec79660d77186edb499413cf2d099460b9968'
  has: 60015afa
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
- id: own
  bytecode: '0xff4ec79660d77186edb499413cf2d099460b9968'
  has: '801561047357300361047357'
  says: the recovered address must be nonzero and equal the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sponsor
  bytecode: '0xff4ec79660d77186edb499413cf2d099460b9968'
  has: 01600160a01b0316330361050d57
  says: the paying function reverts unless the caller is the configured sponsor
  for:
  - what
- id: op
  call: '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  data: '0x570ca735'
  is: '0x000000000000000000000000837df54cdcb99df1518c5bf6f632e0d97c4c7aa6'
  says: the sponsor address is 0x837df54c
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: '997702484'
  says: the account holds 997.70 USDC
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: '32042300000000000'
  says: the account holds 0.032 ETH
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42310a08, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (delegate 0xff4ec796, unverified): its one paying function is callable only
    by the fixed sponsor 0x837df54c and needs a signature that recovers to the account itself; no ERC-1271 path,
    no direct execute. Re-rated from LOW to INFORMATIONAL PQ-20: as real code, its 997.70 USDC and 0.032 ETH are
    locked. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that passes again on the node (the delegation, the ecrecover compared only with ADDRESS, the sponsor gate, the balances), and it fits PQ-20: a migration notice, INFORMATIONAL, funds-locked because the account holds value."
  claims: "40eefa2b0e0d55ce236198831aaf68f217935dc737eda048d92b2ca96735126c"
related: []
---

## What happens

This account delegates to logic whose paying function, callable only by a fixed sponsor address, needs a signature that recovers to the account itself. If the account takes this logic as real code, that signature stops counting and the account cannot send transactions, so what it holds is locked.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0xff4ec79660d77186edb499413cf2d099460b9968#code) calls ecrecover and reverts unless the result equals the account's own address.
- The [account](https://etherscan.io/address/0x42310a08876b5ee52b641cafab4d4b2d66bfbc81) is an EIP-7702 delegation holding about 998 USDC and 0.032 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0xff4ec796 (unverified, 2,045 bytes). Its only state-changing function, selector 0x865b1a22, first requires CALLER to equal the address returned by 0x570ca735 (0x837df54c, an EOA), then checks a deadline and a nonce held at an ERC-7201-style slot, builds an EIP-712 digest, calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL), and reverts unless the recovered address is nonzero and equal to ADDRESS. It then makes a token transfer (selector a9059cbb). The other selectors are views (domain separator, typehash, operator, nonce).

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 or stored-key path: the bytecode has no other comparison for the recovered address and no isValidSignature call; the only comparison is with ADDRESS.
- Ruled out: a fixed gas amount: the STATICCALL to the precompile forwards GAS.
- Ruled out: a break with nobody migrating: as an EIP-7702 delegation the recovery still returns the account, and the holder can still send its own transactions.
- Ruled out: the 17 other addresses running this logic: their state is their own and is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
