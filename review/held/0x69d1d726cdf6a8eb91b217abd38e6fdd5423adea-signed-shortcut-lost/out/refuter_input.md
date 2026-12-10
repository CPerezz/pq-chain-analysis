# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Makers whose accounts take real code can no longer sign orders here

Contract: TokenExchange 0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $2, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea#code)

Why this severity: Breaks only if a maker moves its account to real code; ETH then leaves only by a 2,300-gas transfer.

What happens: This exchange fills only orders their maker signed with ECDSA; it has no on-chain orders. A maker whose account takes real code can no longer place orders; an EIP-7702 delegation works. The trade tracker is the owner's address, which has no code, so trades revert until the owner resets it.

What the team can do: Tell makers to withdraw ETH before migrating: a 2,300-gas transfer may not reach real code, and signed orders stop filling.

Evidence:
- [trade](https://etherscan.io/address/0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea#code) reverts unless ecrecover of the order's signature equals the maker.
- [withdraw](https://etherscan.io/address/0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea#code) pays the caller its own ETH balance with a 2,300-gas transfer, without a signature.

# Sentences of What happens

- what-1: This exchange fills only orders their maker signed with ECDSA; it has no on-chain orders.  (checks: sig-trade, no-order)
- what-2: A maker whose account takes real code can no longer place orders; an EIP-7702 delegation works.  (checks: sig-trade)
- what-3: The trade tracker is the owner's address, which has no code, so trades revert until the owner resets it.  (checks: trade-reverts, sig-valid, tracker, owner, tracker-call, tracker-set)

# Other parts and their checks

- evidence-1: checks sig-trade, no-order
- evidence-2: checks withdraw
- justification: checks sig-trade, no-order, withdraw, tracker-set
- action: checks sig-trade, withdraw
- whose (users): checks deposit, eth
- pattern PQ-21, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] sig-trade: trade reverts unless the recovered address equals the maker named in the call
    {"source": "0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea", "file": "TokenExchange.sol", "line": 217, "has": ", _v, _r, _s) != _maker ||"}
    found: TokenExchange.sol lines 217-217: if (ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", orderHash)), _v, _r, _s) != _maker ||
- [ok] no-order: the code has no on-chain order function
    {"selector": "0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea", "fn": "order(address,uint256,address,uint256,uint256,uint256)", "absent": true}
    found: 0x0b927666 absent
- [ok] withdraw: withdraw pays the caller its own ETH balance with transfer and no signature
    {"source": "0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea", "file": "TokenExchange.sol", "lines": [188, 192], "has": "msg.sender.transfer(_amount);"}
    found: TokenExchange.sol lines 188-192: function withdraw(uint256 _amount) public { require(tokens[address(0)][msg.sender] >= _amount); tokens[address(0)][msg.s
- [ok] deposit: ETH sent here is credited to its depositor
    {"source": "0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea", "file": "TokenExchange.sol", "line": 176, "has": "tokens[address(0)][msg.sender] = tokens[address(0)][msg.sender].add(msg.value);"}
    found: TokenExchange.sol lines 176-176: tokens[address(0)][msg.sender] = tokens[address(0)][msg.sender].add(msg.value);
- [ok] eth: the contract holds 0.001 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea"], "is": 1000000000000000}
    found: 1000000000000000
- [ok] tracker: the trade tracker is set to the owner's address
    {"call": "0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea", "fn": "tradeTracker()(address)", "is": "0x7e739f0d0195e0854e05e7692c99ac4657938d7a"}
    found: 0x7e739f0d0195e0854e05e7692c99ac4657938d7a
- [ok] owner: the owner is 0x7e73...8d7a
    {"call": "0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea", "fn": "owner()(address)", "is": "0x7e739f0d0195e0854e05e7692c99ac4657938d7a"}
    found: 0x7e739f0d0195e0854e05e7692c99ac4657938d7a
- [ok] tracker-call: every trade calls the tracker when it is set
    {"source": "0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea", "file": "TokenExchange.sol", "lines": [226, 228], "has": "TradeTrackerInterface(tradeTracker).tradeEventHandler("}
    found: TokenExchange.sol lines 226-228: if(tradeTracker != address(0)){ TradeTrackerInterface(tradeTracker).tradeEventHandler(_tokenGet, _amountTrade, _tokenGiv
- [ok] tracker-set: the owner can change or unset the tracker
    {"source": "0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea", "file": "TokenExchange.sol", "lines": [327, 330], "has": "function changeTradeTracker(address _tradeTracker) public onlyOwner {"}
    found: TokenExchange.sol lines 327-330: function changeTradeTracker(address _tradeTracker) public onlyOwner { require(tradeTracker != _tradeTracker); tradeTrack
- [ok] trade-reverts: a zero-amount trade of an order signed by the key 1 address reverts at the block
    {"call": "0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea", "from": "0x000000000000000000000000000000000000dead", "data": "0x0a19b14a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e10000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000001b22509c4fc7d44940201d3ad856e4660808bcb4b051e5336861278db2442ba2867aec1f6c469e84ffb578674a67aabba665e748cb3d0bce5a513c2e0b4e33efdb0000000000000000000000000000000000000000000000000000000000000000", "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] sig-valid: the maker's cancelOrder of the same order passes, so its signature is valid
    {"call": "0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea", "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "data": "0x278b8c0e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e1000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b22509c4fc7d44940201d3ad856e4660808bcb4b051e5336861278db2442ba2867aec1f6c469e84ffb578674a67aabba665e748cb3d0bce5a513c2e0b4e33efdb", "is": "0x"}
    found: 0x
