---
id: localethereumescrows-09678741-own-signature-only-exit
format: 2
title: 'LocalEthereum escrow: raise a dispute before moving to real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a buyer or seller moves its own account to real code; it can settle or sign a dispute
  first.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  name: LocalEthereumEscrows
  code: verified
  code_url: https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code
  copies: 2
  family: afcdcf8075a5ec2aba20a474929c3d82
  upgradeable: 'no'
  admin: '0x73d599aee68c8c30e07b4c07588d628c64c7afca'
value:
  usd: 8761
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell buyers and sellers with open trades to finish them, or sign their dispute request, before moving their
  accounts to real code.
evidence_level: source
checks:
- id: arbitrator-only
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  line: 253
  has: ) external onlyArbitrator {
  says: only the arbitrator calls resolveDispute
  for:
  - evidence-1
  - what
- id: dispute
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 254
  - 255
  has: require(_signature == _buyer || _signature == _seller);
  says: a dispute needs an ECDSA signature of the buyer or the seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: release
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 271
  - 273
  has: require(msg.sender == _seller);
  says: the seller releases by a direct call
  for:
  - action
  - justification
  - what
- id: buyer-cancel
  source: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  file: LocalEthereumEscrows.sol
  lines:
  - 279
  - 281
  has: require(msg.sender == _buyer);
  says: the buyer cancels by a direct call
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  is: '4854955895280000000'
  says: the contract holds 4.85 ETH
  for:
  - evidence-2
  - what
  - whose
- id: fees
  call: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  fn: feesAvailableForWithdraw()(uint256)
  is: '1495895280000000'
  says: only 0.0015 ETH of it is fees; the rest is escrowed for trades
  for:
  - evidence-2
  - what
  - whose
- id: arbitrator
  call: '0x09678741bd50c3e74301f38fbd0136307099ae5d'
  fn: arbitrator()(address)
  is: '0xa38f728c9431a4248753c63423518faf4de63e18'
  says: the arbitrator at the block
  for:
  - evidence-3
- id: arbitrator-eoa
  code: '0xa38f728c9431a4248753c63423518faf4de63e18'
  is: empty
  says: the arbitrator's account has no code
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-09678741, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LocalEthereumEscrows: a disputed trade is resolved by the arbitrator only on an ECDSA dispute
    request from the buyer or seller (no ERC-1271), so a party that moves to real code before signing one leaves
    its side of a disputed trade stuck; release and cancel stay direct calls. Re-rated HIGH to INFORMATIONAL, PQ-16.
    Candidate: which of its 4.85 ETH sits in open disputed trades needs logs. Refuter agreed with no objection.'
related: []
---

## What happens

This escrow holds ETH for peer trades. A disputed trade is split only by the arbitrator, on an ECDSA request from the buyer or seller. A party with real code can no longer sign one; if the other side won't release, cancel or sign either, the ETH stays. A delegation still works.

## Evidence

- [resolveDispute](https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code) recovers the request with ECDSA and accepts only the buyer or the seller.
- The [contract](https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code) holds 4.85 ETH, of which 0.0015 ETH is fees.
- The [arbitrator](https://etherscan.io/address/0xa38f728c9431a4248753c63423518faf4de63e18) is an account without code.

## Reviewer notes

### Mechanism

resolveDispute (lines 239-269), callable only by the arbitrator (253), recovers a signature over (tradeID, ACTION_DISPUTE) with ecrecover (254) and requires it to be the buyer or the seller (255), then splits the escrowed ETH. Other exits are the seller's release (271-274, a direct call or a relayed signature), the buyer's cancel (279-282) and the seller's cancel after the payment window (283-286). A party that moves its account to real code keeps those direct calls, but no longer recovers for the dispute request, which has no direct-call form. If the other party will not release, cancel or sign the request itself, the arbitrator cannot resolve the trade, and the owner can move only fees (withdrawFees, 378-385) and tokens (419-439), not escrowed ETH. Neither isValidSignature selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the other party's signature: resolveDispute accepts either the buyer's or the seller's, so the trade locks only when the other party also refuses.
- Ruled out: the signed relay functions (release, cancels, mark paid): each has a direct-call twin (271-290), so a party with real code keeps them.
- Ruled out: an owner rescue of escrowed ETH: withdrawFees is capped by feesAvailableForWithdraw (382); the token functions do not move ETH.
- Ruled out: the relayer key that createEscrow trusts: filed separately as findings/localethereumescrows-09678741-rotate-signer-before-migrating.md.
- Ruled out: payouts use transfer (2,300 gas) to the parties (267-268, 375); that limit is not an EIP-8151 recovery effect and is not rated here.

### Questions

- Which trades are still open at block 26,438,999 (Created events not followed by Released, CancelledByBuyer, CancelledBySeller or DisputeResolved for the same trade hash)? That shows whose ETH the 4.85 ETH is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
