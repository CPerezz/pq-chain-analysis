---
id: ambireaccount-fde6d730-signed-shortcut-lost
format: 2
title: Ambire account keys that take real code lose signing but keep direct calls
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a key that moves its own account to real code; it still acts by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfde6d7303868fd2046c15263c9268618092664d1'
  name: AmbireAccount
  code: verified
  code_url: https://etherscan.io/address/0x0f2aa7bcda3d9d210df69a394b6965cb2566c828#code
  proxy_of: '0x0f2aa7bcda3d9d210df69a394b6965cb2566c828'
  copies: 405
  family: 8ec52cac940e80d135861a45ae4824b4
value:
  usd: 604303
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a key of this account moves to real code, act through executeBySender from it, or grant another key
  first.
evidence_level: source
checks:
- id: recover
  source: '0x0f2aa7bcda3d9d210df69a394b6965cb2566c828'
  file: src/AmbireAccount.sol
  lines:
  - 159
  - 165
  has: require(privileges[signerKey] != bytes32(0), 'INSUFFICIENT_PRIVILEGE');
  says: execute recovers the signer and requires it to hold a privilege
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x0f2aa7bcda3d9d210df69a394b6965cb2566c828'
  file: src/libs/SignatureValidator.sol
  line: 103
  has: signerKey = ecrecover(hash, v, r, s);
  says: standard signatures are recovered with ecrecover
  for:
  - what
- id: by-sender
  source: '0x0f2aa7bcda3d9d210df69a394b6965cb2566c828'
  file: src/AmbireAccount.sol
  lines:
  - 187
  - 189
  has: require(privileges[msg.sender] != bytes32(0), 'INSUFFICIENT_PRIVILEGE');
  says: a privileged key can execute by calling directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-priv
  source: '0x0f2aa7bcda3d9d210df69a394b6965cb2566c828'
  file: src/AmbireAccount.sol
  lines:
  - 101
  - 104
  has: privileges[addr] = priv;
  says: the account can change its keys' privileges by a self-call
  for:
  - action
  - what
- id: clone
  code: '0xfde6d7303868fd2046c15263c9268618092664d1'
  is: contract
  says: the address is a contract (a clone of the AmbireAccount code)
  for:
  - notes
- id: priv-key
  call: '0xfde6d7303868fd2046c15263c9268618092664d1'
  fn: privileges(address)(bytes32)
  args:
  - '0x62ebaa4dcbebad5b74d55193cbdd16902fa06148'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: key 0x62ebaa4d holds a privilege on this account
  for:
  - whose
- id: key-code
  code: '0x62ebaa4dcbebad5b74d55193cbdd16902fa06148'
  is: empty
  says: that key has no code at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfde6d7303868fd2046c15263c9268618092664d1'
  is: '215666779206073995422'
  says: the account holds about 215.7 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-fde6d730, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Ambire account: keys are replaceable privileges, and executeBySender checks only that the caller
    holds a privilege, so a key with real code keeps the direct path. Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL;
    stays a candidate (only one key''s code was checked: the full key list needs the privilege logs). Refuter agreed
    with no objection.'
related: []
---

## What happens

This Ambire account runs calls signed with ECDSA by any key it has privileged. A key whose account takes real code stops signing; an EIP-7702 delegation keeps working. That key can still call executeBySender directly, and the account can grant other keys; nothing locks.

## Evidence

- [execute](https://etherscan.io/address/0x0f2aa7bcda3d9d210df69a394b6965cb2566c828#code) recovers the signer and requires a privilege; executeBySender needs only a privileged caller.

## Reviewer notes

### Mechanism

The address is a minimal clone of AmbireAccount 0x0f2aa7bc. execute (AmbireAccount.sol 144-174) recovers signerKey with SignatureValidator.recoverAddr and requires privileges[signerKey] != 0 (lines 159-165); Standard and Unprotected modes call ecrecover (SignatureValidator.sol line 103). executeBySender (187-192) runs calls when msg.sender itself holds a privilege, with no signature. setAddrPrivilege (101-105) changes privileges by a self-call, so keys can be replaced. SmartWallet mode (lines 140-149) also accepts an ERC-1271 signer contract as the key. At the block key 0x62ebaa4d... holds privilege 2 and has no code; the account holds about 215.7 ETH and its stored nonce is 76.

### Checks

- Header facts: this address alone, at block 26,438,999; 405 addresses run this code.
- Ruled out: a fixed signer: privileges are a stored mapping changed by setAddrPrivilege (lines 101-105).
- Ruled out: the family's replays: they are other Ambire accounts, not this address, and a tight-gas replay belongs to a separate sender-gas-limits card.

### Questions

- Which addresses hold a non-zero privilege on 0xfde6d7303868fd2046c15263c9268618092664d1 at block 26,438,999? Please read LogPrivilegeChanged(address,bytes32) logs of this address and the privileges written at its deployment; only 0x62ebaa4dcbebad5b74d55193cbdd16902fa06148 is checked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
