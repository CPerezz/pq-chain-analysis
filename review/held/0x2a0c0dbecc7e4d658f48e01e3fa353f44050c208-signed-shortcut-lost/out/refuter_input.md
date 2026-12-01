# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
IDEX v1 users with real code lose signed trades; ETH exits by 2,300-gas send

Contract: Exchange 0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $28,325,595, users' funds (this address)
Activity: 410 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code)

Why this severity: Breaks only for a user who moves its own account to real code.

What happens: IDEX v1 settles admin-sent trades and withdrawals on users' ECDSA signatures. A user with real code loses them; EIP-7702 delegations still work. Tokens leave by direct withdraw after an admin-set wait (240 blocks, max 1,000,000). ETH leaves only by a 2,300-gas send; code refusing it locks the ETH.

What the team can do: Tell users to withdraw ETH before moving to real code, or to make sure the new code accepts a 2,300-gas transfer.

Evidence:
- [trade](https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code) requires the maker's and taker's recovered ECDSA signatures.
- [withdraw](https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code) pays the caller without a signature after the idle wait; ETH by a 2,300-gas send.

# Sentences of What happens

- what-1: IDEX v1 settles admin-sent trades and withdrawals on users' ECDSA signatures.  (checks: trade-maker, trade-taker, adminw)
- what-2: A user with real code loses them; EIP-7702 delegations still work.  (checks: trade-maker, trade-taker, adminw)
- what-3: Tokens leave by direct withdraw after an admin-set wait (240 blocks, max 1,000,000).  (checks: withdraw, period, setter, cap)
- what-4: ETH leaves only by a 2,300-gas send; code refusing it locks the ETH.  (checks: send, adminsend)

# Other parts and their checks

- evidence-1: checks trade-maker, trade-taker
- evidence-2: checks withdraw, period, send
- justification: checks trade-maker, trade-taker, adminw, withdraw
- action: checks send, adminsend
- whose (users): checks withdraw, adminw
- pattern PQ-19, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] trade-maker: the maker's order signature must recover to the maker
    {"source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 164, "has": "!= tradeAddresses[2]) throw;"}
    found: Exchange.sol lines 164-164: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", orderHash), v[0], rs[0], rs[1]) != tradeAddresses[2]) throw;
- [ok] trade-taker: the taker's trade signature must recover to the taker
    {"source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 166, "has": "!= tradeAddresses[3]) throw;"}
    found: Exchange.sol lines 166-166: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", tradeHash), v[1], rs[2], rs[3]) != tradeAddresses[3]) throw;
- [ok] adminw: adminWithdraw requires the user's recovered signature
    {"source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 126, "has": "!= user) throw;"}
    found: Exchange.sol lines 126-126: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) != user) throw;
- [ok] withdraw: withdraw pays the caller from its own balance with no signature
    {"source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "lines": [110, 113], "has": "tokens[token][msg.sender] = safeSub(tokens[token][msg.sender], amount);"}
    found: Exchange.sol lines 110-113: function withdraw(address token, uint256 amount) returns (bool success) { if (safeSub(block.number, lastActiveTransactio
- [ok] send: ETH leaves by send, which forwards 2,300 gas
    {"source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 115, "has": "if (!msg.sender.send(amount)) throw;"}
    found: Exchange.sol lines 115-115: if (!msg.sender.send(amount)) throw;
- [ok] period: the inactivity period is 240 blocks at the block
    {"call": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "fn": "inactivityReleasePeriod()(uint256)", "is": "240"}
    found: 240
- [ok] setter: an admin sets the idle wait
    {"source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 72, "has": "function setInactivityReleasePeriod(uint256 expiry) onlyAdmin"}
    found: Exchange.sol lines 72-72: function setInactivityReleasePeriod(uint256 expiry) onlyAdmin returns (bool success) {
- [ok] cap: the idle wait is capped at 1,000,000 blocks
    {"source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 73, "has": "if (expiry > 1000000) throw;"}
    found: Exchange.sol lines 73-73: if (expiry > 1000000) throw;
- [ok] adminsend: adminWithdraw also pays ETH by a 2,300-gas send
    {"source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 133, "has": "if (!user.send(amount)) throw;"}
    found: Exchange.sol lines 133-133: if (!user.send(amount)) throw;
