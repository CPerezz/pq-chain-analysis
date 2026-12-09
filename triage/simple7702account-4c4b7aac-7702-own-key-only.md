---
id: simple7702account-4c4b7aac-7702-own-key-only
format: 2
title: Simple7702Account account's signatures stop if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x4c4b7aac0381d9d35243051a7d2cb9a141ba44b5'
  name: Simple7702Account
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3#code
  proxy_of: null
  copies: 7
  family: '0xe0edd3f36f2112e46d8db59c1554a898a79b5807aac43047d8273e43d8bb6d0b'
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
evidence_level: source
checks:
- id: deleg
  code: '0x4c4b7aac0381d9d35243051a7d2cb9a141ba44b5'
  is: delegation
  target: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  says: the account's code is an EIP-7702 delegation to 0x7e6cf01e
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x4c4b7aac0381d9d35243051a7d2cb9a141ba44b5'
  is: 24
  says: the account's nonce is 24
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c4b7aac0381d9d35243051a7d2cb9a141ba44b5'
  is: '18113576607000'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  file: 7702eip.sol
  has: contract Simple7702Account is BaseAccount, IERC165, IERC1271, ERC1155Holder, ERC721Holder {
  says: the verified logic is Simple7702Account
  for:
  - name
  - what
  line: 16
- id: own
  source: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  file: 7702eip.sol
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature is valid only when ECDSA recovers the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 47
- id: uop
  source: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  file: 7702eip.sol
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: user operations are validated with that own-key check
  for:
  - evidence-1
  - what
  line: 39
- id: erc1271
  source: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  file: 7702eip.sol
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: the ERC-1271 answer uses the same own-key check
  for:
  - evidence-1
  - what
  line: 43
- id: self
  source: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  file: 7702eip.sol
  has: msg.sender == address(this) ||
  says: execute runs only for the account itself or the EntryPoint
  for:
  - evidence-2
  - what
  lines:
  - 52
  - 53
- id: fwd
  source: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  file: 7702eip.sol
  has: '(bool success, ) = FORWARD_TO.call{value: msg.value}("");'
  says: plain ETH sent to the account is forwarded to an address fixed at deployment
  for:
  - notes
  line: 72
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

This account runs Simple7702Account through an EIP-7702 delegation, which keeps working. It accepts user operations and ERC-1271 requests only when they recover to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3#code) validates user operations and ERC-1271 requests only when ECDSA recovers the account itself.
- Its [execute](https://etherscan.io/address/0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3#code) runs only for the account itself or the EntryPoint; no owner or stored key stands beside the own key.
- The [account](https://etherscan.io/address/0x4c4b7aac0381d9d35243051a7d2cb9a141ba44b5) delegates to this logic, has nonce 24 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Simple7702Account 0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3 (verified). _checkSignature (line 47) returns ECDSA.recover(hash, signature) == address(this); user operations (line 39) and isValidSignature (line 43) use it, and execute and executeBatch require msg.sender to be the account or the EntryPoint (52-53). Its receive() forwards plain ETH transfers to an address fixed at deployment (line 72). No owner, stored key or module stands beside the own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 7 new accounts delegating to 0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3; type-4 authorizations since 2026-10-20 show 15 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: _checkSignature compares with address(this) only.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA.recover forwards all gas to the precompile.
- Ruled out: an exit without the own key: receive() only forwards incoming ETH as it arrives; nothing sends what the account already holds.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 75 of the post-snapshot proxy rows of #524).
