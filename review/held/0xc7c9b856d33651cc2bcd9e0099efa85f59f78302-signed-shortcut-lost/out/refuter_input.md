# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
R1Exchange users with real code lose signed trades; ETH exits by 2,300-gas send

Contract: R1Exchange 0xc7c9b856d33651cc2bcd9e0099efa85f59f78302
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $273,055, users' funds (this address)
Activity: 4 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xc7c9b856d33651cc2bcd9e0099efa85f59f78302#code)

Why this severity: Breaks only for a user who moves its own account to real code.

What happens: R1Exchange settles admin-sent trades and withdrawals on users' ECDSA signatures. A user with real code loses them; EIP-7702 delegations still work. Tokens leave by direct applyWithdraw then withdraw after a 1-day wait (max 7). ETH leaves only by a 2,300-gas send; code refusing it locks the ETH.

What the team can do: Tell users to withdraw ETH before moving to real code, or to make sure the new code accepts a 2,300-gas transfer.

Evidence:
- [trade](https://etherscan.io/address/0xc7c9b856d33651cc2bcd9e0099efa85f59f78302#code) requires the maker's and taker's recovered ECDSA signatures.
- [withdraw](https://etherscan.io/address/0xc7c9b856d33651cc2bcd9e0099efa85f59f78302#code) pays the caller without a signature after its applyWithdraw wait; ETH by a 2,300-gas send.

# Sentences of What happens

- what-1: R1Exchange settles admin-sent trades and withdrawals on users' ECDSA signatures.  (checks: maker, taker, adminw)
- what-2: A user with real code loses them; EIP-7702 delegations still work.  (checks: maker, taker, adminw)
- what-3: Tokens leave by direct applyWithdraw then withdraw after a 1-day wait (max 7).  (checks: apply, withdraw, wait, cap)
- what-4: ETH leaves only by a 2,300-gas send; code refusing it locks the ETH.  (checks: send, adminsend)

# Other parts and their checks

- evidence-1: checks maker, taker
- evidence-2: checks apply, withdraw, wait, send
- justification: checks maker, taker, adminw, withdraw
- action: checks send, adminsend
- whose (users): checks apply, withdraw
- pattern PQ-19, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] maker: the maker's order signature must recover to the maker
    {"source": "0xc7c9b856d33651cc2bcd9e0099efa85f59f78302", "file": "R1Exchange.sol", "line": 465, "has": "v[0], r[0], s[0]) == makerOrder.user);"}
    found: R1Exchange.sol lines 465-465: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", makerOrder.orderHash), v[0], r[0], s[0]) == makerOrder.u
- [ok] taker: the taker's order signature must recover to the taker
    {"source": "0xc7c9b856d33651cc2bcd9e0099efa85f59f78302", "file": "R1Exchange.sol", "line": 466, "has": "v[1], r[1], s[1]) == takerOrder.user);"}
    found: R1Exchange.sol lines 466-466: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", takerOrder.orderHash), v[1], r[1], s[1]) == takerOrder.u
- [ok] adminw: adminWithdraw requires the user's recovered signature
    {"source": "0xc7c9b856d33651cc2bcd9e0099efa85f59f78302", "file": "R1Exchange.sol", "line": 334, "has": "v, r, s) == param.user);"}
    found: R1Exchange.sol lines 334-334: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == param.user);
- [ok] apply: any user applies to withdraw by its own call
    {"source": "0xc7c9b856d33651cc2bcd9e0099efa85f59f78302", "file": "R1Exchange.sol", "line": 233, "has": "function applyWithdraw(address token, uint256 amount, uint256 channelId) public {"}
    found: R1Exchange.sol lines 233-233: function applyWithdraw(address token, uint256 amount, uint256 channelId) public {
- [ok] withdraw: withdraw pays the caller once the wait since its application has passed, with no signature
    {"source": "0xc7c9b856d33651cc2bcd9e0099efa85f59f78302", "file": "R1Exchange.sol", "lines": [254, 258], "has": "safeSub(block.timestamp, latestApply[token][msg.sender][channelId]) > applyWait);"}
    found: R1Exchange.sol lines 254-258: function withdraw(address token, uint256 amount, uint256 channelId) public { require(amount <= tokenList[token][msg.send
- [ok] send: ETH leaves withdraw by send, which forwards 2,300 gas
    {"source": "0xc7c9b856d33651cc2bcd9e0099efa85f59f78302", "file": "R1Exchange.sol", "line": 267, "has": "require(msg.sender.send(amount));"}
    found: R1Exchange.sol lines 267-267: require(msg.sender.send(amount));
- [ok] adminsend: adminWithdraw also pays ETH by a 2,300-gas send
    {"source": "0xc7c9b856d33651cc2bcd9e0099efa85f59f78302", "file": "R1Exchange.sol", "line": 341, "has": "require(param.user.send(param.amount));"}
    found: R1Exchange.sol lines 341-341: require(param.user.send(param.amount));
- [ok] wait: the withdrawal wait is one day at the block
    {"call": "0xc7c9b856d33651cc2bcd9e0099efa85f59f78302", "fn": "applyWait()(uint256)", "is": "86400"}
    found: 86400
- [ok] cap: the wait is capped at seven days
    {"source": "0xc7c9b856d33651cc2bcd9e0099efa85f59f78302", "file": "R1Exchange.sol", "line": 157, "has": "require(lock <= 7 days);"}
    found: R1Exchange.sol lines 157-157: require(lock <= 7 days);
