---
id: paypangeaaccount-0cd51906-signed-shortcut-lost
format: 2
title: Smart account owner with real code loses signed operations, keeps direct execute
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: the owner can still call execute directly; only relayed signed operations stop.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  name: PayPangeaAccount
  code: verified
  code_url: https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code
  proxy_of: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  copies: 6
  family: dc1e7a4c7ff58d29a392b54da28cb6b0
  upgradeable: 'yes'
  admin: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Owner 0xd770d4ae should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: source
checks:
- id: impl
  storage: '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a472876833d58ae7b14929ee11607d42e667ace2'
  says: the account runs this implementation
  for:
  - notes
- id: owner
  call: '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  fn: owner()(address)
  is: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  says: the account's single owner key
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  is: 0
  says: the owner account has nonce 0
  for:
  - notes
- id: ep
  call: '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the ERC-4337 EntryPoint that relays signed operations
  for:
  - notes
- id: validate
  selector: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the implementation validates signed user operations
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: anyone else is refused
  for:
  - evidence-1
  - what
- id: upg
  selector: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  fn: upgradeToAndCall(address,bytes)
  says: the account can be upgraded (owner-gated in SimpleAccount)
  for:
  - action
- id: no1271
  bytecode: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  is: '0'
  says: the account's ETH at the block
  for:
  - notes
- id: recover
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  line: 108
  has: if (owner != ECDSA.recover(hash, userOp.signature))
  says: a user operation counts only if its ECDSA signer is the owner
  for:
  - justification
  - what
- id: gate
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  line: 101
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute accepts the EntryPoint or the owner itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0cd51906, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Smart account owner with real code loses signed operations, keeps direct execute. This ERC-4337
    smart account runs a user operation when owner 0xd770d4ae signs it with ECDSA, or when the owner calls execute
    itself. If the owner''s account takes real code, signed operations stop and direct calls still work; an EIP-7702
    delegation keeps both. Owner 0xd770d4ae should call execute directly, or upgrade the account, before moving
    its own account to INFORMATIONAL PQ-19 (confirmed), moved from the old LOW entry. Refuter agreed.'
related: []
---

## What happens

This ERC-4337 smart account runs a user operation when owner 0xd770d4ae signs it with ECDSA, or when the owner calls execute itself. If the owner's account takes real code, signed operations stop and direct calls still work; an EIP-7702 delegation keeps both.

## Evidence

- The [implementation](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) validates user operations, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The ERC-1967 proxy runs a SimpleAccount-style implementation. validateUserOp, called by the EntryPoint, recovers the ECDSA signer of the user operation and accepts it only if it equals the stored owner. execute and executeBatch accept a call from the EntryPoint or from the owner directly, and the upgrade is owner-gated. With no ERC-1271 path, an owner whose account has real code loses relayed operations but can still call execute and upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a key only an upgrade replaces locking the account: the owner itself can call execute and upgrade directly.
- Ruled out: an ERC-1271 path: 0x1626ba7e is absent from the implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
