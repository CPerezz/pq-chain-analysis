---
id: contract-d084dadc-signature-rechecked
format: 2
title: Payment channel spends stop settling once a staker's account takes real code
status: candidate
severity: CRITICAL
justification: A staker who moves to real code voids its co-signed spends; the contract has no upgrade path.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd084dadc426c12ca937bc1a6ce6b7e27b3c832a4'
  code: bytecode
  code_url: https://etherscan.io/address/0xd084dadc426c12ca937bc1a6ce6b7e27b3c832a4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 902
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Settle every held staker commitment promptly, and deploy a version that asks stakers with real code through
  ERC-1271.
evidence_level: bytecode
checks:
- id: staker-req
  bytecode: '0xd084dadc426c12ca937bc1a6ce6b7e27b3c832a4'
  has: 496e76616c6964205374616b65436f6d6d69746d656e743a207374616b657241
  says: the code reverts when the recovered staker does not match the commitment's staker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: staker-req-twin
  source: '0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1'
  file: contracts/PaymentChannels.sol
  line: 634
  has: 'require(recoveredStakerAddress == commitment.stakerAddress, "Invalid StakeCommitment: stakerAddress'
  says: in the verified twin that revert follows the staker-signature check in settlement
  for:
  - evidence-1
- id: weth-const
  bytecode: '0xd084dadc426c12ca937bc1a6ce6b7e27b3c832a4'
  has: c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2
  says: the code embeds WETH
  for:
  - what
- id: no-1271
  bytecode: '0xd084dadc426c12ca937bc1a6ce6b7e27b3c832a4'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: weth-balance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd084dadc426c12ca937bc1a6ce6b7e27b3c832a4'
  is: '500000000000000000'
  says: the contract holds 0.5 WETH
  for:
  - what
  - whose
- id: claimable
  call: '0xd084dadc426c12ca937bc1a6ce6b7e27b3c832a4'
  fn: totalClaimableAmount()(uint256)
  is: '0'
  says: nothing is settled for claimers at the block
  for:
  - what
  - whose
- id: notary
  call: '0xd084dadc426c12ca937bc1a6ce6b7e27b3c832a4'
  fn: stakeNotaryAddress()(address)
  is: '0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
  says: the stake notary key
  for:
  - notes
- id: notary-code
  code: '0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
  is: empty
  says: the stake notary has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-d084dadc, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified SMG PaymentChannels (WETH variant of the 0xaffa8300 template, compared by selectors and
    byte runs): settlement re-recovers the staker''s ECDSA signature on commitments others served against; no upgrade
    path. PQ-15, CRITICAL. Holds 0.5 WETH of stake, nothing settled. Bytecode evidence: a candidate, with two questions
    (whether the token rescue excludes WETH here; which staker holds the 0.5 WETH, from the Staked logs). Refuter
    agreed with no objection.'
related: []
---

## What happens

It holds 0.5 WETH of stake and pays spends a staker and a notary co-sign off chain; nothing is settled and no one called it in 90 days. Settling rechecks the staker's ECDSA signature, so a staker whose account takes real code voids spends already served; an EIP-7702 delegation keeps working.

## Evidence

- [The runtime code](https://etherscan.io/address/0xd084dadc426c12ca937bc1a6ce6b7e27b3c832a4#code) carries the verified twin's revert for a staker signature that does not match, and no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified. Its function selectors equal those of the verified WETH PaymentChannels at 0xaffa8300 except three selectors (selectors 0x5a05180f, 0x9010d07c, 0xca15c873) that only the verified one has; it embeds WETH and the same revert strings (staker signature mismatch, claim notary mismatch, token rescue refused). In the verified twin settleStakeCommitments recovers the staker's signature with ECDSA and requires it to equal commitment.stakerAddress before crediting the spend to totalClaimableAmount; this code carries that check's revert. Under EIP-8151 a staker whose account has real code recovers to nothing, so its unsettled commitments can no longer settle. At the block the contract holds 0.5 WETH and totalClaimableAmount is 0, so the whole balance is stake; stake and claim notary are both 0x3a8f4dff..., an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code has no isValidSignature selector.
- Ruled out: taken back without migrating: in the verified twin the notary can challenge a timelocked unstake with a newer commitment; this code carries the same timelock revert strings, read from bytecode only.
- Ruled out: the notaries: the stake and claim notary key is an EOA the operator can replace; a separate rotate-before-migrating notice.

### Questions

- Whether the operator's token rescue excludes WETH here (the verified twin marks it unrecoverable in its constructor), and so whether a staker that migrates has its 0.5 WETH locked: not read from the bytecode.
- Which staker holds the 0.5 WETH and whether any of its commitments is unsettled: needs the Staked logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
