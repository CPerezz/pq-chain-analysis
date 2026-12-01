# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
A trading bot's fixed 3,000-gas recovery stops it and locks its dust

Contract: unnamed 0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x77faec9ecdf109b9d865bee1399ee9e6f426b56f3f7ce58b5bc9665fca2d0340.sol)

Why this severity: The 3,000 gas and signer are constants; the bot is no proxy and writes only a lock flag.

What happens: This bot runs a trade only when the call carries a signature by its fixed key 0x403c...3b13, checked with a 3,000-gas ecrecover. EIP-8151 raises the cost above 3,000, so calls revert and the bot stops for good. Its 0.00007 ETH and WETH/WBTC dust then stay locked in the unsigned callback.

What the team can do: Run the bot from a new contract that gives ecrecover all its gas; this one cannot be fixed.

Evidence:
- The [runtime code](https://etherscan.io/address/0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c#code) calls address 1 with a constant 3,000 gas and compares the result with a constant key.

# Sentences of What happens

- what-1: This bot runs a trade only when the call carries a signature by its fixed key 0x403c...3b13, checked with a 3,000-gas ecrecover.  (checks: gascall, signer, sigfail)
- what-2: EIP-8151 raises the cost above 3,000, so calls revert and the bot stops for good.  (checks: gascall, sigfail)
- what-3: Its 0.00007 ETH and WETH/WBTC dust then stay locked in the unsigned callback.  (checks: eth, weth, wbtc, lock, cbfail)

# Other parts and their checks

- evidence-1: checks gascall, signer
- justification: checks gascall, signer, lock, no-proxy
- action: checks gascall
- whose (operator): checks signer, eth
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] gascall: the code STATICCALLs the ecrecover precompile with a constant 3,000 gas and jumps on success only
    {"bytecode": "0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c", "has": "6000608060006001610bb8fa6101da57"}
    found: present in 5,767 bytes
- [ok] signer: the signer 0x403c...3b13 is a constant in the code
    {"bytecode": "0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c", "has": "7f000000000000000000000000403c92fa3623a5ffbba3054a4a24a55ceec73b13"}
    found: present in 5,767 bytes
- [ok] sigfail: a call without the key's signature reverts with the bot's custom error
    {"call": "0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c", "data": "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0x898477d60000000000000000000000000000000000000000000000000000000000000321"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x898477d60000000000000000000000000000000000000000000000000000000000000321'})
- [ok] cbfail: a 132-byte callback with the deadline word set to 0x60 reverts while slot 0 holds the lock
    {"call": "0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c", "data": "0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0x898477d60000000000000000000000000000000000000000000000000000000000895c11"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x898477d60000000000000000000000000000000000000000000000000000000000895c11'})
- [ok] lock: slot 0, the only slot the code writes, holds the callback lock flag
    {"storage": "0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] keynonce: the signing key has never sent a transaction
    {"nonce": "0x403c92fa3623a5ffbba3054a4a24a55ceec73b13", "is": 0}
    found: 0
- [ok] keycode: the signing key has no code
    {"code": "0x403c92fa3623a5ffbba3054a4a24a55ceec73b13", "is": "empty"}
    found: empty, 0 bytes
- [ok] eth: the bot holds 0.00007 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c"], "is": "70000000000000"}
    found: 70000000000000
- [ok] weth: the bot holds 22 wei of WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c"], "is": "22"}
    found: 22
- [ok] wbtc: the bot holds 6 satoshi of WBTC
    {"call": "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599", "fn": "balanceOf(address)(uint256)", "args": ["0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c"], "is": "6"}
    found: 6
