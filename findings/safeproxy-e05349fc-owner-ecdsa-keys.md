---
id: safeproxy-e05349fc-owner-ecdsa-keys
format: 2
title: One forged owner key, or a module operator's key, could empty this Safe
status: confirmed
severity: MEDIUM
justification: One forged owner key or the module operator's key takes its funds; the fix needs a Safe transaction to replace
  both.
category: quantum-exposure
pattern: PQ-12
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xe05349fca5709e38953b8e6cebfced6efa370e48'
  name: SafeProxy
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xe05349fca5709e38953b8e6cebfced6efa370e48#code
  proxy_of: '0x370bf06c515566e5d8486ec24fd80734e032336b'
  copies: 1
  family: null
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Disable the module with disableModule, then swap the owner for a post-quantum signer contract with swapOwner.
evidence_level: source
checks:
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe05349fca5709e38953b8e6cebfced6efa370e48'
  is: '0'
  says: the wallet holds 0 ETH
  for:
  - evidence-2
- id: impl
  storage: '0xe05349fca5709e38953b8e6cebfced6efa370e48'
  slot: '0x0'
  is: '0x000000000000000000000000370bf06c515566e5d8486ec24fd80734e032336b'
  says: slot 0 holds the Safe singleton
  for:
  - proxy_of
- id: version
  call: '0xe05349fca5709e38953b8e6cebfced6efa370e48'
  fn: VERSION()(string)
  is: '1.4.1'
  says: the singleton is Safe 1.4.1
  for:
  - notes
- id: threshold
  call: '0xe05349fca5709e38953b8e6cebfced6efa370e48'
  fn: getThreshold()(uint256)
  is: 1
  says: one owner signature is enough
  for:
  - what
  - evidence-1
  - justification
- id: owners
  call: '0xe05349fca5709e38953b8e6cebfced6efa370e48'
  fn: getOwners()(address[])
  is:
  - '0xd1f802f1cce0b6497f8d5dc8526e7b3021166890'
  says: the Safe has one owner
  for:
  - what
  - evidence-1
- id: owner-code
  code: '0xd1f802f1cce0b6497f8d5dc8526e7b3021166890'
  is: delegation
  says: the owner is an EOA with an EIP-7702 delegation
  for:
  - what
  target: '0xb94b392b61c16ddb7118849d4970570c07f75dd1'
- id: ecdsa
  source: '0x370bf06c515566e5d8486ec24fd80734e032336b'
  file: Safe.sol
  line: 332
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an owner signature is recovered by ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: owner
  source: '0x370bf06c515566e5d8486ec24fd80734e032336b'
  file: Safe.sol
  line: 336
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0)
  says: the recovered address must be an owner, with no check of its code
  for:
  - what
  - evidence-1
- id: c1271
  source: '0x370bf06c515566e5d8486ec24fd80734e032336b'
  file: Safe.sol
  line: 318
  has: isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through ERC-1271
  for:
  - action
- id: modules
  call: '0xe05349fca5709e38953b8e6cebfced6efa370e48'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0xd79595eb84154c61fe7d45228d2c435348e7c39d'
  - '0x0000000000000000000000000000000000000001'
  says: one module is enabled
  for:
  - what
  - evidence-2
- id: op
  call: '0xd79595eb84154c61fe7d45228d2c435348e7c39d'
  fn: operator()(address)
  is: '0xa5b107fbc676c32d2beb453db3e9abf6cfe49798'
  says: the module's operator is a constant address
  for:
  - what
  - evidence-2
  - justification
- id: op-code
  code: '0xa5b107fbc676c32d2beb453db3e9abf6cfe49798'
  is: empty
  says: the operator is an EOA
  for:
  - what
- id: msafe
  call: '0xd79595eb84154c61fe7d45228d2c435348e7c39d'
  fn: safe()(address)
  is: '0xe05349fca5709e38953b8e6cebfced6efa370e48'
  says: the module is bound to this Safe
  for:
  - evidence-2
- id: paused
  call: '0xd79595eb84154c61fe7d45228d2c435348e7c39d'
  fn: paused()(bool)
  is: false
  says: the module is not paused
  for:
  - notes
- id: move-op
  call: '0xd79595eb84154c61fe7d45228d2c435348e7c39d'
  data: '0x71096cbb000000000000000000000000a5b107fbc676c32d2beb453db3e9abf6cfe497980000000000000000000000000000000000000000000000000000000000000000'
  says: moveNative succeeds when the operator calls it
  for:
  - what
  - evidence-2
  - justification
  from: '0xa5b107fbc676c32d2beb453db3e9abf6cfe49798'
  is: 0x
- id: move-owner
  call: '0xd79595eb84154c61fe7d45228d2c435348e7c39d'
  data: '0x71096cbb000000000000000000000000a5b107fbc676c32d2beb453db3e9abf6cfe497980000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe's owner is refused
  for:
  - evidence-2
  from: '0xd1f802f1cce0b6497f8d5dc8526e7b3021166890'
  reverts_with: '0x7c214f04'
- id: modexec
  source: '0x370bf06c515566e5d8486ec24fd80734e032336b'
  file: ModuleManager.sol
  line: 88
  has: modules[msg.sender] != address(0)
  says: an enabled module executes without owner signatures
  for:
  - what
  - justification
- id: move-token
  call: '0xd79595eb84154c61fe7d45228d2c435348e7c39d'
  data: '0xfb011b3e000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000a5b107fbc676c32d2beb453db3e9abf6cfe49798000000000000000000000000000000000000000000000000000000000000000000'
  says: moveToken succeeds when the operator calls it, so the operator moves tokens the same way as native ETH
  from: '0xa5b107fbc676c32d2beb453db3e9abf6cfe49798'
  is: 0x
  for:
  - notes
- id: swap
  source: '0x370bf06c515566e5d8486ec24fd80734e032336b'
  file: OwnerManager.sol
  line: 108
  has: owners[prevOwner] = newOwner;
  says: swapOwner replaces an owner
  for:
  - evidence-3
  - action
- id: self
  source: '0x370bf06c515566e5d8486ec24fd80734e032336b'
  file: SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner and module changes need a Safe transaction
  for:
  - evidence-3
  - action
- id: guard
  storage: '0xe05349fca5709e38953b8e6cebfced6efa370e48'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no guard is set
  for:
  - notes
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures recovers the single owner by ecrecover, and the enabled module moves ETH and tokens for the constant operator with no owner signature."
  claims: "050ee1790d9eca4a9aad5d49073742c6372cbc1e1c6ecd871710d861627627dc"
related: []
---

## What happens

This Safe moves funds on one owner's ECDSA signature, and an enabled module lets a fixed operator key move its ETH and tokens with no owner signature. A quantum computer that derives either key can take what it holds, even after the owner migrates.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x370bf06c515566e5d8486ec24fd80734e032336b#code) recovers an owner with ecrecover; the threshold is 1 of 1 owner.
- The [Safe](https://etherscan.io/address/0xe05349fca5709e38953b8e6cebfced6efa370e48) holds 0 ETH; its one enabled [module](https://etherscan.io/address/0xd79595eb84154c61fe7d45228d2c435348e7c39d#code) runs moveNative for a fixed operator, and refuses the owner.
- Owners and modules change only by [swapOwner and disableModule](https://etherscan.io/address/0x370bf06c515566e5d8486ec24fd80734e032336b#code) in a Safe transaction.

## Reviewer notes

### Mechanism

SafeProxy (slot 0) delegates to 0x370bf06c515566e5d8486ec24fd80734e032336b, Safe 1.4.1 rebuilt with solc 0.8.27. checkNSignatures (Safe.sol) accepts per slot an ERC-1271 owner contract (318), an eth_sign or plain ECDSA signature (332), each required to be an owner (336). Threshold 1, owner 0xd1f802f1cce0b6497f8d5dc8526e7b3021166890, an EOA with an EIP-7702 delegation, which still recovers. The enabled module 0xd79595eb84154c61fe7d45228d2c435348e7c39d (unverified) has moveNative and moveToken gated to a constant operator 0xa5b107fbc676c32d2beb453db3e9abf6cfe49798 (an EOA), which calls execTransactionFromModule (ModuleManager.sol 88): a side authority that a quantum computer forges in place of the owner. moveToken was called like moveNative and succeeds for the operator, so it moves any token the Safe holds the same way. swapOwner (OwnerManager.sol 108) and disableModule are authorized (SelfAuthorized.sol 10).

### Checks

- Header facts: this address alone, at block 26,590,000.
- Ruled out: a paused module: paused() is false.
- Ruled out: a guard: the guard slot is empty.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source and on-chain calls (task #557, row 93 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading; moveToken called for the operator and refused for the owner (task #849).
