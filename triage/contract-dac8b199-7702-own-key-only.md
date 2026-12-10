---
id: contract-dac8b199-7702-own-key-only
format: 2
title: 'Account''s own-key signatures stop if it takes this unverified logic as real code'
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xdac8b199084afae98e975f405ca501b3e201a5a0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xba823e2a017e3eb7cd18042c737784a0bf767b16#code
  proxy_of:
  copies: 3
  family: '0x4bf112171bb3919525297525589c3f2b2c7d063e0439aab1ca312d85d0a13031'
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: onchain
checks:
- id: 'deleg'
  code: '0xdac8b199084afae98e975f405ca501b3e201a5a0'
  is: 'delegation'
  target: '0xba823e2a017e3eb7cd18042c737784a0bf767b16'
  says: 'the account''s code is an EIP-7702 delegation to 0xba823e2a017e3eb7cd18042c737784a0bf767b16'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0xdac8b199084afae98e975f405ca501b3e201a5a0'
  is: 6
  says: 'the account''s nonce is 6'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0xdac8b199084afae98e975f405ca501b3e201a5a0']
  is: '0'
  says: 'the account holds 0 ETH'
  for:
  - evidence-3
- id: 'signed'
  tx: '0x48784a0624b630093d0750a0602562ca9a76454ea375eee0b4a863d4f756d6f3'
  to: '0xdac8b199084afae98e975f405ca501b3e201a5a0'
  ok: true
  says: 'a relayer''s call of the signed path 0xaea6ced2 on the account succeeded'
  for:
  - what
  - evidence-1
  - justification
- id: 'sel'
  bytecode: '0xba823e2a017e3eb7cd18042c737784a0bf767b16'
  has: 'aea6ced2'
  says: 'the delegate dispatches the signed path 0xaea6ced2'
  for:
  - evidence-2
- id: 'no1271'
  selector: '0xba823e2a017e3eb7cd18042c737784a0bf767b16'
  fn: 'isValidSignature(bytes32,bytes)'
  absent: true
  says: 'the delegate has no ERC-1271 function'
  for:
  - evidence-2
  - notes
- id: 'eip'
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - what
  - justification
  - action
- id: 'eip3607'
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
  - notes
sources:
  - who: "skylenet:01a26141-617a-72c1-8f0c-f924eb7e9138"
    date: 2026-12-10
    by: ai-assisted
    verdict: reported
reviews: []
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. A relayer may run its signed path only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- A relayer's [call](https://etherscan.io/tx/0x48784a0624b630093d0750a0602562ca9a76454ea375eee0b4a863d4f756d6f3) of the signed path succeeded; its ecrecover returned the account itself.
- The [delegate](https://etherscan.io/address/0xba823e2a017e3eb7cd18042c737784a0bf767b16#code) is unverified bytecode with no ERC-1271 function.
- The [account](https://etherscan.io/address/0xdac8b199084afae98e975f405ca501b3e201a5a0) delegates to this code, has nonce 6 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0xba823e2a. 0xaea6ced2 takes an order with a 65-byte signature; the replayed call's ecrecover returned 0xdac8b199 (the account) and the order then executed. 0x0023de29 is an ERC-1155-like hook and the remaining entries are getters. No ERC-1271 selector, no stored signer and no fixed caller were found. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xba823e2a017e3eb7cd18042c737784a0bf767b16)
- Sourcify/Blockscout for the account and the delegate: not verified
- value at block 26,590,000: 0 ETH + 0 priced tokens = $0
- Accounts delegated to this code at block 26,590,000: 3 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Replayed 0x48784a0624b630093d0750a0602562ca9a76454ea375eee0b4a863d4f756d6f3 with cast run -t --quick: its ecrecover returned 0xdac8b199084afae98e975f405ca501b3e201a5a0, then the call executed
- Ruled out: an ERC-1271 function (selector absent) and a stored signer in the delegate's dispatch

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
