---
id: simple7702account-8d6fd8f7-7702-own-key-only
format: 2
title: Simple7702Account account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x8d6fd8f75d29f5d1cd816fe65aeb92ab36031411'
  name: Simple7702Account
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xa46cc63ebf4bd77888aa327837d20b23a63a56b5#code
  proxy_of: null
  copies: 9
  family: '0xc443c078781889c491bf2b29230504c029e910018b6be8ee67f4e36422b9d8cb'
  upgradeable: null
  admin: null
value:
  usd: 837
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x8d6fd8f75d29f5d1cd816fe65aeb92ab36031411'
  is: delegation
  target: '0xa46cc63ebf4bd77888aa327837d20b23a63a56b5'
  says: the account's code is an EIP-7702 delegation to 0xa46cc63e
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x8d6fd8f75d29f5d1cd816fe65aeb92ab36031411'
  is: 18
  says: the account's nonce is 18
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8d6fd8f75d29f5d1cd816fe65aeb92ab36031411'
  is: '26991120037807498'
  says: the account holds 0.027 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d6fd8f75d29f5d1cd816fe65aeb92ab36031411'
  is: '519761119'
  says: the account holds 520 USDT
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d6fd8f75d29f5d1cd816fe65aeb92ab36031411'
  is: '43000000'
  says: the account holds 43 USDC
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d6fd8f75d29f5d1cd816fe65aeb92ab36031411'
  is: '9574549223260640301'
  says: the account holds 9.57 DAI
  for:
  - evidence-3
- id: xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d6fd8f75d29f5d1cd816fe65aeb92ab36031411'
  is: '60337'
  says: the account holds 0.0603 XAUt
  for:
  - evidence-3
- id: name
  source: '0xa46cc63ebf4bd77888aa327837d20b23a63a56b5'
  file: Simple7702Account.sol
  has: contract Simple7702Account is BaseAccount, IERC165, IERC1271, ERC1155Holder, ERC721Holder {
  says: the verified logic is Simple7702Account
  for:
  - name
  - what
  line: 16
- id: own
  source: '0xa46cc63ebf4bd77888aa327837d20b23a63a56b5'
  file: Simple7702Account.sol
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature is valid only when ECDSA recovers the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 45
- id: uop
  source: '0xa46cc63ebf4bd77888aa327837d20b23a63a56b5'
  file: Simple7702Account.sol
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: user operations are validated with that own-key check
  for:
  - evidence-1
  - what
  line: 37
- id: erc1271
  source: '0xa46cc63ebf4bd77888aa327837d20b23a63a56b5'
  file: Simple7702Account.sol
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: the ERC-1271 answer uses the same own-key check
  for:
  - evidence-1
  - what
  line: 41
- id: self
  source: '0xa46cc63ebf4bd77888aa327837d20b23a63a56b5'
  file: Simple7702Account.sol
  has: msg.sender == address(this) ||
  says: execute runs only for the account itself or the EntryPoint
  for:
  - evidence-2
  - what
  lines:
  - 50
  - 51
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

This account runs Simple7702Account through an EIP-7702 delegation, which keeps working. It accepts user operations and ERC-1271 requests only when they recover to the account itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xa46cc63ebf4bd77888aa327837d20b23a63a56b5#code) validates user operations and ERC-1271 requests only when ECDSA recovers the account itself.
- Its [execute](https://etherscan.io/address/0xa46cc63ebf4bd77888aa327837d20b23a63a56b5#code) runs only for the account itself or the EntryPoint; no owner or stored key stands beside the own key.
- The [account](https://etherscan.io/address/0x8d6fd8f75d29f5d1cd816fe65aeb92ab36031411) delegates to this logic, has nonce 18 and holds 0.027 ETH, 520 USDT, 43 USDC, 9.57 DAI and 0.0603 XAUt.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Simple7702Account 0xa46cc63ebf4bd77888aa327837d20b23a63a56b5 (verified). _checkSignature (line 45) returns ECDSA.recover(hash, signature) == address(this); user operations (line 37) and isValidSignature (line 41) use it, and execute and executeBatch require msg.sender to be the account or the EntryPoint (50-51). No owner, stored key or module stands beside the own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 9 new accounts delegating to 0xa46cc63ebf4bd77888aa327837d20b23a63a56b5; type-4 authorizations since 2026-10-20 show 24 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: _checkSignature compares with address(this) only.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA.recover forwards all gas to the precompile.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 65 of the post-snapshot proxy rows of #524).
