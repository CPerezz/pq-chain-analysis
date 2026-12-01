# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Joyso users with real code lose signed orders; ETH exits by 2,300-gas transfer

Contract: Joyso 0x04f062809b244e37e7fdc21d9409469c989c2342
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $150,192, users' funds (this address)
Activity: 10 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x04f062809b244e37e7fdc21d9409469c989c2342#code)

Why this severity: Breaks only for a user who moves its own account to real code.

What happens: Joyso settles admin-sent orders and withdrawals on users' ECDSA signatures. A user with real code loses them; EIP-7702 delegations still work. Tokens leave by direct lockMe then withdraw after a 30-day lock. ETH leaves only by a 2,300-gas transfer; code refusing it locks the ETH.

What the team can do: Tell users to withdraw ETH before moving to real code, or to make sure the new code accepts a 2,300-gas transfer.

Evidence:
- [verify](https://etherscan.io/address/0x04f062809b244e37e7fdc21d9409469c989c2342#code) compares the ECDSA-recovered address with the user, for every admin path.
- [withdraw](https://etherscan.io/address/0x04f062809b244e37e7fdc21d9409469c989c2342#code) pays the caller without a signature after lockMe's period; ETH by a 2,300-gas transfer.

# Sentences of What happens

- what-1: Joyso settles admin-sent orders and withdrawals on users' ECDSA signatures.  (checks: verify, adminw, match)
- what-2: A user with real code loses them; EIP-7702 delegations still work.  (checks: verify)
- what-3: Tokens leave by direct lockMe then withdraw after a 30-day lock.  (checks: lockme, withdraw, period, cap)
- what-4: ETH leaves only by a 2,300-gas transfer; code refusing it locks the ETH.  (checks: send, adminsend)

# Other parts and their checks

- evidence-1: checks verify, adminw, match
- evidence-2: checks lockme, withdraw, send
- justification: checks verify, adminw, match, lockme, withdraw
- action: checks send, adminsend
- whose (users): checks lockme, withdraw
- pattern PQ-19, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] verify: verify requires the recovered ECDSA address to equal the named user
    {"source": "0x04f062809b244e37e7fdc21d9409469c989c2342", "file": "Joyso.sol", "line": 690, "has": "v, r, s) == sender;"}
    found: Joyso.sol lines 690-690: return ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == sender;
- [ok] adminw: withdrawByAdmin_Unau requires the user's signature
    {"source": "0x04f062809b244e37e7fdc21d9409469c989c2342", "file": "Joyso.sol", "lines": [328, 343], "has": "verify("}
    found: Joyso.sol lines 328-343: function withdrawByAdmin_Unau(uint256[] inputs) external onlyAdmin { uint256 amount = inputs[0]; uint256 gasFee = inputs
- [ok] match: matchByAdmin_TwH36 requires the user's order signature
    {"source": "0x04f062809b244e37e7fdc21d9409469c989c2342", "file": "Joyso.sol", "lines": [381, 397], "has": "verify("}
    found: Joyso.sol lines 381-397: function matchByAdmin_TwH36(uint256[] inputs) external onlyAdmin { uint256 data = inputs[3]; address user = userId2Addre
- [ok] lockme: a user locks itself by its own call
    {"source": "0x04f062809b244e37e7fdc21d9409469c989c2342", "file": "Joyso.sol", "lines": [247, 249], "has": "userLock[msg.sender] = getTime() + lockPeriod;"}
    found: Joyso.sol lines 247-249: function lockMe() external { require(userAddress2Id[msg.sender] != 0); userLock[msg.sender] = getTime() + lockPeriod;
- [ok] withdraw: withdraw pays the caller after its lock with no signature
    {"source": "0x04f062809b244e37e7fdc21d9409469c989c2342", "file": "Joyso.sol", "lines": [225, 227], "has": "require(getTime() > userLock[msg.sender] && userLock[msg.sender] != 0);"}
    found: Joyso.sol lines 225-227: function withdraw(address token, uint256 amount) external { require(amount > 0); require(getTime() > userLock[msg.sender
- [ok] send: ETH leaves withdraw by transfer, which forwards 2,300 gas
    {"source": "0x04f062809b244e37e7fdc21d9409469c989c2342", "file": "Joyso.sol", "line": 230, "has": "msg.sender.transfer(amount);"}
    found: Joyso.sol lines 230-230: msg.sender.transfer(amount);
- [ok] adminsend: withdrawByAdmin also pays ETH by a 2,300-gas transfer
    {"source": "0x04f062809b244e37e7fdc21d9409469c989c2342", "file": "Joyso.sol", "line": 370, "has": "user.transfer(amount);"}
    found: Joyso.sol lines 370-370: user.transfer(amount);
- [ok] period: the lock period is 30 days at the block
    {"call": "0x04f062809b244e37e7fdc21d9409469c989c2342", "fn": "lockPeriod()(uint256)", "is": "2592000"}
    found: 2592000
- [ok] cap: the owner can set the lock to 1 to 30 days
    {"source": "0x04f062809b244e37e7fdc21d9409469c989c2342", "file": "Joyso.sol", "line": 304, "has": "require(periodInDays <= 30 && periodInDays >= 1);"}
    found: Joyso.sol lines 304-304: require(periodInDays <= 30 && periodInDays >= 1);
