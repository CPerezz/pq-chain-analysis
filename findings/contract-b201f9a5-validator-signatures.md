---
id: contract-b201f9a5-validator-signatures
format: 2
title: USDC bridge queues withdrawals signed by a validator set using ECDSA
status: confirmed
severity: MEDIUM
justification: Forging enough validator keys queues withdrawals of what it holds; changing the check needs an upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xb201f9a58db0f8dfb0411b79221c0865aa156dd7'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xea08555a973ba1657dd2f05c0a72d48d0e9aa1b85ece2b84520b703919c11cf9.sol
  proxy_of: '0x2033f75c495f1f1858ec256c2725d5392f97b51e'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x74a435596b7c76d99320ef960fbf6e4750257ac2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the withdrawal check to a post-quantum attestation scheme before the bridge holds deposits.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xb201f9a58db0f8dfb0411b79221c0865aa156dd7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2033f75c495f1f1858ec256c2725d5392f97b51e'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: submit
  bytecode: '0x2033f75c495f1f1858ec256c2725d5392f97b51e'
  has: 6339f2acb2
  says: the implementation dispatches the signed withdrawal 0x39f2acb2
  for:
  - what
  - evidence-2
- id: recover
  bytecode: '0x2033f75c495f1f1858ec256c2725d5392f97b51e'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the implementation recovers signers with ECDSA
  for:
  - what
  - evidence-2
- id: execute
  selector: '0x2033f75c495f1f1858ec256c2725d5392f97b51e'
  fn: executeWithdrawal(uint256)
  says: queued withdrawals are executed later
  for:
  - what
- id: deposit
  selector: '0x2033f75c495f1f1858ec256c2725d5392f97b51e'
  fn: deposit(uint256,bytes32)
  says: users deposit into the bridge
  for:
  - what
  - justification
- id: upgrade
  selector: '0x2033f75c495f1f1858ec256c2725d5392f97b51e'
  fn: upgradeToAndCall(address,bytes)
  says: the bridge is upgradeable
  for:
  - justification
  - action
- id: queued
  logs: '0xb201f9a58db0f8dfb0411b79221c0865aa156dd7'
  topic: '0x6f172dddbb75f760ff0cd9b3e748ba9bc8c867bb7c4d45a2146b8a7372bdf3d6'
  from: 26550388
  to: 26590000
  count: 2
  says: two signed withdrawals were queued
  for:
  - what
  - evidence-1
- id: executed
  logs: '0xb201f9a58db0f8dfb0411b79221c0865aa156dd7'
  topic: '0xd6cddb3d69146e96ebc2c87b1b3dd0b20ee2d3b0eadf134e011afb434a3e56e6'
  from: 26550388
  to: 26590000
  count: 2
  says: both were executed
  for:
  - what
  - evidence-1
- id: submit-tx
  tx: '0xdd8abbe4a88dc00f8d537a268e2322256eefc88b5745a7f638549e8bdb6b7960'
  to: '0xb201f9a58db0f8dfb0411b79221c0865aa156dd7'
  ok: 'true'
  says: a signed withdrawal went through
  for:
  - evidence-1
- id: impl-uups
  bytecode: '0x2033f75c495f1f1858ec256c2725d5392f97b51e'
  has: 52d1902d
  says: the implementation carries proxiableUUID, so the proxy's upgrade path is in the implementation
  for:
  - justification
  - action
- id: delay
  call: '0xb201f9a58db0f8dfb0411b79221c0865aa156dd7'
  fn: DELAY()(uint256)
  is: 604800
  says: a queued withdrawal waits seven days before it can be paid
  for:
  - what
- id: deposit-cap
  call: '0xb201f9a58db0f8dfb0411b79221c0865aa156dd7'
  fn: depositCap()(uint256)
  is: 50000000000
  says: the deposit cap at the block, 50,000 of a six-decimal token
  for:
  - what
- id: max-validators
  call: '0xb201f9a58db0f8dfb0411b79221c0865aa156dd7'
  fn: MAX_VALIDATORS()(uint256)
  is: 256
  says: the validator set is capped at 256 keys
  for:
  - what
- id: dynamic-cap
  call: '0xb201f9a58db0f8dfb0411b79221c0865aa156dd7'
  fn: dynamicCap()(uint256)
  is: 0
  says: no dynamic cap is set
  for:
  - what
- id: owner
  call: '0xb201f9a58db0f8dfb0411b79221c0865aa156dd7'
  fn: owner()(address)
  is: '0x74a435596b7c76d99320ef960fbf6e4750257ac2'
  says: the owner that can upgrade and set the caps
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x74a435596b7c76d99320ef960fbf6e4750257ac2'
  min: 1
  says: the owner keeps sending transactions, so it can act
  for:
  - action
- id: guardian-getter
  selector: '0x2033f75c495f1f1858ec256c2725d5392f97b51e'
  fn: guardian(address)
  says: a guardian flag exists on the bridge
  for:
  - notes
- id: cancel
  selector: '0x2033f75c495f1f1858ec256c2725d5392f97b51e'
  fn: cancel(bytes32)
  says: a queued withdrawal can be cancelled while it waits
  for:
  - notes
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The withdrawal recovers validators with ECDSA, DELAY is 604800, the owner 0x74a43559 has a nonce of 255, and the implementation carries proxiableUUID."
  claims: "accc72c7f0c7378d76197254951572307467d26e9e95ac59c12002cca53d050e"
related: []
---

## What happens

This bridge holds USDC deposits and queues a withdrawal when its validators sign it, then pays it after a delay. Validator signatures are recovered with ECDSA. A quantum computer that recovers enough validator keys could queue withdrawals of everything the bridge holds.

## Evidence

- [A signed withdrawal](https://etherscan.io/tx/0xdd8abbe4a88dc00f8d537a268e2322256eefc88b5745a7f638549e8bdb6b7960) was queued and later executed; the bridge has done this twice.
- The [decompiled code](code/0xea08555a973ba1657dd2f05c0a72d48d0e9aa1b85ece2b84520b703919c11cf9.sol) recovers validator signatures with ECDSA in the withdrawal function and weighs them by validator power.

## Reviewer notes

### Mechanism

39f2acb2 takes a withdrawal and validator signatures (typehash WITHDRAWAL_TYPEHASH), recovers each with OZ ECDSA and sums totalPowerOf; on enough power it queues the withdrawal (WithdrawalQueued with unlockAt), and executeWithdrawal pays it after DELAY. Daily caps (DAY_CAP_BPS, outflowFloor) limit the pace, and a queued withdrawal can be cancelled before its delay ends: cancel(bytes32) requires the owner, and the guardian(address) flag is read by nothing in the decompiled code. The validator set rotates through activateValidatorSet with cold-key signatures (COLD_TYPEHASH). initialize (creation tx 0x71d32132) listed validators 0x04220c9a, 0x05b1a763, 0xea82fe9e with power 1 each, cold keys 0x74a946e5, 0x83d80c9d, 0xe6cdcccb, and 0x74a43559, 0x83c4a6b9 in a further role. UUPS.

### Checks

- eth_getCode at block 26,590,000: 163 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x2033f75c495f1f1858ec256c2725d5392f97b51e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x74a435596b7c76d99320ef960fbf6e4750257ac2
- Sourcify/Blockscout for 0xb201f9a58db0f8dfb0411b79221c0865aa156dd7: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x2033f75c495f1f1858ec256c2725d5392f97b51e: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Holdings: none on Blockscout at the time of reading; deposits of 2 USDC each went in and out.
- Ruled out an ERC-1271 path: no isValidSignature selector in the implementation.
- The implementation carries proxiableUUID and upgradeToAndCall, and the owner 0x74a43559 has no code and a nonce of 255, so the upgrade path is reachable.
- The withdrawal power requirement is accumulated in the code, not a getter: totalPowerOf(2) is 3, the whole power of the three-validator set listed at initialize.
- A cancellation is the owner's, not a guardian's: cancel(bytes32) requires msg.sender to be owner, and no function consults the guardian flag. It is a mitigation and does not change the rating.
- value at the block: 0 USDC and 0 ETH, after the two 2-USDC deposits were paid out.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.
