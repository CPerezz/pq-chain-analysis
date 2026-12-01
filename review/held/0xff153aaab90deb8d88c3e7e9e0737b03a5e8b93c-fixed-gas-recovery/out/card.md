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
