---
id: tokenexchange-69d1d726-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer sign orders here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its account to real code; ETH then leaves only by a 2,300-gas transfer.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea'
  name: TokenExchange
  code: verified
  code_url: https://etherscan.io/address/0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e739f0d0195e0854e05e7692c99ac4657938d7a'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Tell makers to withdraw ETH before migrating: a 2,300-gas transfer may not reach real code, and signed
  orders stop filling.'
evidence_level: source
checks:
- id: sig-trade
  source: '0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea'
  file: TokenExchange.sol
  line: 217
  has: ', _v, _r, _s) != _maker ||'
  says: trade reverts unless the recovered address equals the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-order
  selector: '0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  absent: true
  says: the code has no on-chain order function
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea'
  file: TokenExchange.sol
  lines:
  - 188
  - 192
  has: msg.sender.transfer(_amount);
  says: withdraw pays the caller its own ETH balance with transfer and no signature
  for:
  - action
  - evidence-2
  - justification
- id: deposit
  source: '0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea'
  file: TokenExchange.sol
  line: 176
  has: tokens[address(0)][msg.sender] = tokens[address(0)][msg.sender].add(msg.value);
  says: ETH sent here is credited to its depositor
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea'
  is: 1000000000000000
  says: the contract holds 0.001 ETH
  for:
  - whose
- id: tracker
  call: '0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea'
  fn: tradeTracker()(address)
  is: '0x7e739f0d0195e0854e05e7692c99ac4657938d7a'
  says: the trade tracker is set to the owner's address
  for:
  - what
- id: owner
  call: '0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea'
  fn: owner()(address)
  is: '0x7e739f0d0195e0854e05e7692c99ac4657938d7a'
  says: the owner is 0x7e73...8d7a
  for:
  - what
- id: tracker-call
  source: '0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea'
  file: TokenExchange.sol
  lines:
  - 226
  - 228
  has: TradeTrackerInterface(tradeTracker).tradeEventHandler(
  says: every trade calls the tracker when it is set
  for:
  - what
- id: tracker-set
  source: '0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea'
  file: TokenExchange.sol
  lines:
  - 327
  - 330
  has: function changeTradeTracker(address _tradeTracker) public onlyOwner {
  says: the owner can change or unset the tracker
  for:
  - justification
  - what
- id: trade-reverts
  call: '0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x0a19b14a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e10000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000001b22509c4fc7d44940201d3ad856e4660808bcb4b051e5336861278db2442ba2867aec1f6c469e84ffb578674a67aabba665e748cb3d0bce5a513c2e0b4e33efdb0000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: a zero-amount trade of an order signed by the key 1 address reverts at the block
  for:
  - what
- id: sig-valid
  call: '0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x278b8c0e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e1000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b22509c4fc7d44940201d3ad856e4660808bcb4b051e5336861278db2442ba2867aec1f6c469e84ffb578674a67aabba665e748cb3d0bce5a513c2e0b4e33efdb'
  is: 0x
  says: the maker's cancelOrder of the same order passes, so its signature is valid
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This exchange fills only orders their maker signed with ECDSA; it has no on-chain orders. A maker whose account takes real code can no longer place orders; an EIP-7702 delegation works. The trade tracker is the owner's address, which has no code, so trades revert until the owner resets it.

## Evidence

- [trade](https://etherscan.io/address/0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea#code) reverts unless ecrecover of the order's signature equals the maker.
- [withdraw](https://etherscan.io/address/0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea#code) pays the caller its own ETH balance with a 2,300-gas transfer, without a signature.

## Reviewer notes

### Mechanism

trade (lines 213-230) hashes the order with getOrderHash and reverts unless ecrecover of the prefixed hash equals _maker (line 217); tradeBalances then moves the maker's tokenGive balance to the caller. There is no on-chain order function and no ERC-1271 path, so a maker can offer a trade only by an ECDSA signature. The taker acts by a direct call. cancelOrder (lines 295-301) also needs the maker's signature, but an order whose maker has real code cannot be filled anyway. Deposits leave by withdraw (msg.sender.transfer, 2,300 gas) and withdrawToken (token transfer), both direct calls on the caller's own balance. At the block tradeTracker (slot 1) is the owner's address 0x7e73...8d7a; trade calls tradeEventHandler on it (lines 226-228), and a test order signed by key 1 reverts there, while cancelOrder of the same order from the maker passes, so the signature is valid. The owner can set the tracker to zero with changeTradeTracker (lines 327-330).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or on-chain order path for makers with code: trade has none (line 217), and the order(...) selector is absent.
- Ruled out: funds locked by the signature: withdraw and withdrawToken take no signature (lines 188-203); the ETH exit is a 2,300-gas transfer, which a migrated account's code must accept.
- Ruled out: path closed for good: the revert at the block comes from the tracker call; with slot 1 overridden to zero in an eth_call the same trade passes, and the owner can set it with changeTradeTracker.
- Ruled out: a rated issue: the dossier lists no replay and no fixed gas; the recovery gets all remaining gas.
- Ruled out: copies: the dossier lists none; nonce reads of the owner from this node are inconsistent across blocks (17 at 6,641,058, 0 later), so its activity is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
