---
id: contract-2df178fc-signed-shortcut-lost
format: 2
title: 'Dormant ALI token copy: permits fail for holders whose accounts take real code'
status: candidate
severity: INFORMATIONAL
justification: Signed permits stop for holders whose accounts take real code; direct calls remain, and all features
  are off.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  code: decompiled
  code_url: code/0x4725ced66dff93d5be5ca16a530ee638384431d64d0ecfd47af9ba913d7513f7.sol
  copies: 2
  family: 150b9b637b8fd1a14ce696085d34e53f
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by direct call, not permit, from any holder account that takes real code.
evidence_level: bytecode
checks:
- id: features
  call: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  fn: features()(uint256)
  is: 0
  says: every feature flag is off at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-off
  call: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xba0e636f50902ccb4d33781e338efd24bee394f0'
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: EIP2612 permits are disabled
  says: permit reverts because its feature is off
  for:
  - evidence-1
  - justification
  - what
- id: auth-off
  call: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  args:
  - '0xba0e636f50902ccb4d33781e338efd24bee394f0'
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 0
  - 99999999999
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: EIP3009 transfers are disabled
  says: signed transfers revert because their feature is off
  for:
  - what
- id: transfers-off
  call: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0xba0e636f50902ccb4d33781e338efd24bee394f0'
  reverts_with: transfers are disabled
  says: plain transfers revert, even from the holder
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0xba0e636f50902ccb4d33781e338efd24bee394f0'
  is: true
  says: a holder can approve by direct call without a signature
  for:
  - action
  - justification
- id: supply
  call: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000
  says: the total supply is 1e28 units
  for:
  - what
  - whose
- id: holder-balance
  call: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba0e636f50902ccb4d33781e338efd24bee394f0'
  is: 10000000000000000000000000000
  says: one account holds the whole supply
  for:
  - what
  - whose
- id: holder-roles
  call: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  fn: userRoles(address)(uint256)
  args:
  - '0xba0e636f50902ccb4d33781e338efd24bee394f0'
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: that account has every role bit
  for:
  - what
  - whose
- id: reopen
  call: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  data: '0xd5bb7f67000000000000000000000000000000000000000000000000000000000000ffff'
  from: '0xba0e636f50902ccb4d33781e338efd24bee394f0'
  is: 0x
  says: updateFeatures(0xffff) from the holder succeeds, so it can switch every feature on
  for:
  - what
- id: holder-live
  nonce: '0xba0e636f50902ccb4d33781e338efd24bee394f0'
  min: 51
  says: the holder account has sent transactions
  for:
  - notes
- id: holder-7702
  code: '0xba0e636f50902ccb4d33781e338efd24bee394f0'
  is: delegation
  says: the holder account holds an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: recover-runs
  call: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  fn: cancelAuthorization(address,bytes32,uint8,bytes32,bytes32)
  args:
  - '0xba0e636f50902ccb4d33781e338efd24bee394f0'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: invalid signature
  says: the code recovers the signer of a signature and rejects one that does not match
  for:
  - evidence-2
  - justification
  - what
- id: sig-string
  bytecode: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  has: 696e76616c6964207369676e6174757265
  says: the code holds the 'invalid signature' check
  for:
  - evidence-2
  - what
- id: permit-sel
  selector: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: no-1271
  selector: '0x2df178fc3ebe948c47d4450da4f414e7694d80b5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2df178fc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x2df178fc is an unverified ALI token copy with every feature off (features() is 0), so permit,
    signed transfers and transfers all revert today. One live account holds the whole supply and every role, and
    can switch features back on; then a holder whose account takes real code loses permit and signed transfers but
    can still approve directly. PQ-19, INFORMATIONAL (re-rated from LOW), candidate judged from decompiled code.
    Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: every claim settled: features()=0 so permit and signed transfers revert, holder holds whole supply with all roles and reopens via updateFeatures, approve-direct works, no ERC-1271"
  claims: "824ff2e85602aa5a888efa2ab505b863e05a8e16df2f255bdf878861c4e3f27b"
related: []
---

## What happens

This token copy has all its features off: transfers, permits and signed transfers revert, and one account holds its whole supply and can switch them on. Once on, a holder whose account takes real code loses permit and signed transfers; an EIP-7702 delegation keeps working.

## Evidence

- [features()](https://etherscan.io/address/0x2df178fc3ebe948c47d4450da4f414e7694d80b5#code) is 0, so permit reverts with "EIP2612 permits are disabled" and transfer with "transfers are disabled".
- [The code](https://etherscan.io/address/0x2df178fc3ebe948c47d4450da4f414e7694d80b5#code) recovers signers with ecrecover and asks no signer contract through ERC-1271.

## Reviewer notes

### Mechanism

Unverified code, read from its decompilation and by calls. Every signed path (permit, transferWithAuthorization, receiveWithAuthorization, delegateWithAuthorization) first checks a bit of features(), then recovers the signer with ecrecover and requires it to equal the from address; cancelAuthorization recovers without a feature gate. features() is 0 at the block and was 0 at deployment (block 13,405,504), so every signed path except cancelAuthorization and plain transfers revert. The account 0xba0e636f50902ccb4d33781e338efd24bee394f0 holds the whole supply of 1e28 units, has every role bit (userRoles is 2^256-1), and a call of updateFeatures(0xffff) from it succeeds, so it can switch everything on. That account holds an EIP-7702 delegation and has sent 51 transactions. approve by direct call is not gated and succeeds from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: path closed for good: the holder with every role can call updateFeatures, so the signed paths can reopen.
- Ruled out: the copy at 0x6b0b3a982b4634ac68dd83a4dbf02311ce324181 runs a related code (features 0xffff, all on); it is its own row, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
