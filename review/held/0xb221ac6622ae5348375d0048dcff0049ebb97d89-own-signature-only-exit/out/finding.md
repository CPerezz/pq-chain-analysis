---
id: escrow-v1-0-b221ac66-own-signature-only-exit
format: 2
title: OpenBazaar escrow parties must release open escrows before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if escrow parties move their own accounts to real code; enough of them can sign a release
  first.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  name: Escrow_v1_0
  code: verified
  code_url: https://etherscan.io/address/0xb221ac6622ae5348375d0048dcff0049ebb97d89#code
  copies: 2
  family: 96eb1434467e389fe616b44c345fab2d
  upgradeable: 'no'
value:
  usd: 354
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Buyers, sellers and moderators with open escrows: sign their release before moving your account to real
  code.'
evidence_level: source
checks:
- id: recover
  source: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  file: Escrow_v1_0.sol
  line: 617
  has: address recovered = ecrecover(
  says: each signature is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-check
  source: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  file: Escrow_v1_0.sol
  line: 625
  has: transactions[scriptHash].isOwner[recovered]
  says: the recovered address must be one of the escrow's parties
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  file: Escrow_v1_0.sol
  lines:
  - 494
  - 500
  has: Min number of sigs not present and seller did not sign
  says: below the threshold, release needs the timeout and the seller's signature
  for:
  - action
  - what
- id: transfer
  source: '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  file: Escrow_v1_0.sol
  line: 542
  has: destinations[i].transfer(amounts[i]);
  says: ETH is sent with a 2,300-gas transfer
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb221ac6622ae5348375d0048dcff0049ebb97d89'
  is: '196250688495948377'
  says: the escrow holds 0.196 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related: []
---

## What happens

This escrow holds 0.196 ETH that leaves only when enough of an escrow's own parties sign, or the seller alone after its timeout. A party whose account takes real code stops counting, so an escrow locks once too few of its signers remain without code.

## Evidence

- [_verifySignatures](https://etherscan.io/address/0xb221ac6622ae5348375d0048dcff0049ebb97d89#code) recovers each signature and requires an escrow party.

## Reviewer notes

### Mechanism

execute (lines 364-404) is callable by anyone; _verifySignatures (585-634) recovers each signature with ecrecover and requires the address to be one of the escrow's parties (isOwner). _verifyTransaction (467-502) needs the threshold of signatures, or after the timeout the seller's. _transferFunds sends ETH with transfer (2,300 gas) to parties only. No caller-based release and no ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct-call release: execute never checks msg.sender (lines 364-404).
- Ruled out: ERC-1271: none in the contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
