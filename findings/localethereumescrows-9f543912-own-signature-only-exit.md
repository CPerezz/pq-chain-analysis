---
id: localethereumescrows-9f543912-own-signature-only-exit
format: 2
title: LocalEthereum escrow parties with real code cannot raise disputes
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a buyer or seller moves its own account to real code; until then disputes work as
  today.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  name: LocalEthereumEscrows
  code: verified
  code_url: https://etherscan.io/address/0x9f543912b88b98b7a2729ab9dc713217e52c3c75#code
  copies: 2
  family: 19f602bc04cb48b2419d43e914a8712d
  upgradeable: 'no'
  admin: '0x8456d17ef805e5b75db839275356973e757f5a3e'
value:
  usd: 290
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Settle or dispute open trades before moving a buyer or seller account to real code.
evidence_level: source
checks:
- id: resolve
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 718
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: signatures are recovered with ecrecover only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: party
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 166
  has: require(_signature == _buyer || _signature == _seller
  says: resolveDispute needs a signature by the buyer or the seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: arb
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 80
  has: require(msg.sender == arbitrator
  says: only the arbitrator resolves disputes
  for:
  - action
  - evidence-1
  - what
- id: release
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 200
  has: require(msg.sender == _seller, "Must be seller");
  says: the seller releases by direct call
  for:
  - what
- id: markpaid
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 218
  has: require(msg.sender == _buyer, "Must be buyer");
  says: the buyer marks paid by direct call
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  is: '160458033904150176'
  says: the escrow holds 0.1605 ETH
  for:
  - what
  - whose
- id: fees
  call: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  fn: feesAvailableForWithdraw()(uint256)
  is: '71453248795150176'
  says: 0.0715 ETH of it is the owner's fees; the rest belongs to trades
  for:
  - whose
- id: xfer
  source: '0x9f543912b88b98b7a2729ab9dc713217e52c3c75'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 480
  has: _to.transfer(_value - _totalFees);
  says: a release or cancel pays out with transfer, which forwards 2,300 gas
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-9f543912, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: payouts are 2,300-gas .transfer; a party with real code may be unable to receive its
    release or cancel at all, so ''can still release or cancel'' should say it works only if its code accepts ETH
    within 2,300 gas (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LocalEthereumEscrows (0.1605 ETH, 0.0715 of it the owner''s fees): the arbitrator resolves a
    dispute only with the buyer''s or seller''s own ECDSA signature; release and cancel stay direct calls, but every
    payout is a 2,300-gas transfer. Re-rated HIGH to INFORMATIONAL, PQ-16. The refuter objected that a party with
    code may not receive a 2,300-gas transfer even from its own release; the reader corrected what-2 with a source
    check.'
related: []
---

## What happens

This escrow holds ETH for open trades; the arbitrator settles a dispute only with an ECDSA signature by the buyer or seller. A party with real code can still call release or cancel but cannot ask for a dispute, and each payout is a 2,300-gas transfer its code may refuse.

## Evidence

- [resolveDispute](https://etherscan.io/address/0x9f543912b88b98b7a2729ab9dc713217e52c3c75#code) is arbitrator-only and requires a signature recovering to the buyer or the seller.

## Reviewer notes

### Mechanism

resolveDispute (lines 151-183) is onlyArbitrator (line 80); it recovers a signature over tradeID+INSTRUCTION_RESOLVE with ecrecover (recoverAddress, line 718) and requires it to equal the buyer or the seller (line 166), then splits the escrow. Direct-call paths exist (release by the seller line 200, disableSellerCancel/buyerCancel by the buyer lines 218/236, sellerCancel line 254), so a migrated party keeps those acts but loses its own dispute request. At the block the contract holds 0.1605 ETH, of which 0.0715 ETH is the owner's fees; the rest sits in trades. No call in 90 days.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: recoverAddress only calls ecrecover (line 718).
- Ruled out: an owner ETH sweep: withdrawFees is capped at feesAvailableForWithdraw; transferToken moves ERC20 only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
