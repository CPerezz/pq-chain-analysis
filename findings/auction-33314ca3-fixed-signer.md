---
id: auction-33314ca3-fixed-signer
format: 2
title: Auction bids lock if its fixed hot-wallet key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the hot-wallet key holder moves its account to real code; the key is fixed in the
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33314ca32fe09b9077fa621be723bdafecbde4a9'
  name: Auction
  code: verified
  code_url: https://etherscan.io/address/0x33314ca32fe09b9077fa621be723bdafecbde4a9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbf89e87b4bf528b484887e0feb259f1efe565b65'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Settle every open bid by cancel or claim before moving the hot wallet's account to real code; the key cannot
  be replaced.
evidence_level: source
checks:
- id: fixed
  source: '0x33314ca32fe09b9077fa621be723bdafecbde4a9'
  file: contracts/Auction.sol
  line: 18
  has: address constant hotwallet = address(0xbF89E87B4BF528b484887E0fEb259F1Efe565b65);
  says: the signing key is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x33314ca32fe09b9077fa621be723bdafecbde4a9'
  file: contracts/Auction.sol
  lines:
  - 45
  - 46
  has: return _signer == hotwallet;
  says: the recovered signer must equal the constant hotwallet
  for:
  - evidence-1
  - justification
  - what
- id: bid
  source: '0x33314ca32fe09b9077fa621be723bdafecbde4a9'
  file: contracts/Auction.sol
  line: 59
  has: require(isSigned(b, _bidID, msg.value, _r, _s, _v), "bad-signature");
  says: placing a bid needs the hotwallet's signature
  for:
  - what
- id: up
  source: '0x33314ca32fe09b9077fa621be723bdafecbde4a9'
  file: contracts/Auction.sol
  line: 78
  has: require(isSigned(up, _bidID, msg.value, _r, _s, _v), "bad-signature");
  says: raising a bid needs the hotwallet's signature
  for:
  - what
- id: cancel
  source: '0x33314ca32fe09b9077fa621be723bdafecbde4a9'
  file: contracts/Auction.sol
  line: 94
  has: require(isSigned(cancel, _bidID, 0, _r, _s, _v), "bad-signature");
  says: cancelling a bid needs the hotwallet's signature
  for:
  - action
  - what
- id: claim
  source: '0x33314ca32fe09b9077fa621be723bdafecbde4a9'
  file: contracts/Auction.sol
  line: 112
  has: require(isSigned(claim, _bidID, 0, _r, _s, _v), "bad-signature");
  says: claiming a bid needs the hotwallet's signature
  for:
  - action
  - what
- id: store
  source: '0x33314ca32fe09b9077fa621be723bdafecbde4a9'
  file: contracts/Auction.sol
  line: 62
  has: bid.amount = msg.value;
  says: the contract keeps each bidder's ETH as the bid amount
  for:
  - what
  - whose
- id: refund
  source: '0x33314ca32fe09b9077fa621be723bdafecbde4a9'
  file: contracts/Auction.sol
  line: 99
  has: '(bool success,) = msg.sender.call{ value : bid.amount}("");'
  says: a cancelled bid's ETH goes back to the caller, after the signed check
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x33314ca32fe09b9077fa621be723bdafecbde4a9'
  is: '0'
  says: the auction holds no ETH at the block
  for:
  - what
- id: key-eoa
  code: '0xbf89e87b4bf528b484887e0feb259f1efe565b65'
  is: empty
  says: the hotwallet account has no code at the block
  for:
  - notes
- id: key-live
  nonce: '0xbf89e87b4bf528b484887e0feb259f1efe565b65'
  is: 23
  says: the hotwallet account has sent 23 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-33314ca3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HIGH to INFORMATIONAL PQ-17: the hot-wallet key is a constant and no exit avoids it, but nothing
    breaks unless that key''s account moves to real code. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isSigned accepts only the constant hotwallet (Auction.sol:18,45-46) and makeBid/upBid/cancelBid/claimBid require it (59,78,94,112); no other path moves ETH or replaces the key"
  claims: "027aeb017eaa7860522e70c293ac9d5c0f6df8e3f9e4fb8421cf81bf923aedf2"
related: []
---

## What happens

This auction holds bidders' ETH. Placing, raising, cancelling and claiming a bid each need an ECDSA signature of one hot-wallet key fixed in the code. If that account takes real code, no signature matches: new bids stop and open bids' ETH stays locked. It holds no ETH at the block.

## Evidence

- [isSigned](https://etherscan.io/address/0x33314ca32fe09b9077fa621be723bdafecbde4a9#code) recovers the signer with ecrecover and accepts only the constant hotwallet address.

## Reviewer notes

### Mechanism

isSigned (Auction.sol, lines 36-47) hashes the prefix, bid ID, amount and msg.sender, recovers the signer with ecrecover and returns true only when it equals the constant hotwallet 0xbF89E87B4BF528b484887E0fEb259F1Efe565b65 (line 18). makeBid (line 59), upBid (line 78), cancelBid (line 94) and claimBid (line 112) all require isSigned. makeBid stores msg.value as the bid amount (line 62); cancelBid refunds it to the caller (line 99); claimBid pays the caller the amount less the fee (line 119) and sends the fee to the hotwallet (line 122). Under EIP-8151 a hotwallet account with real code recovers nothing, so all four functions revert. The only other functions are setFee and the Ownable owner functions; none moves ETH or changes the key. The owner at the block is the hotwallet address itself, an account without code that has sent 23 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isSigned has none (lines 44-46).
- Ruled out: an upgrade or rescue path: the contract is not a proxy, the key is a constant (line 18), and the only owner function besides ownership transfer is setFee (lines 126-129), which changes only the fee.
- Ruled out: a key that is already a contract: the hotwallet has no code at the block.
- Ruled out: a signature another party already holds and the contract rechecks later: cancel and claim each need a fresh hotwallet signature for that action, so this is a migration notice, not a rated finding.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in, which forwards all available gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
