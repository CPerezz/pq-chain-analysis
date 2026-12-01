[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Exchange makers whose accounts take real code can no longer have orders filled

Contract: unnamed 0xc6b330df38d6ef288c953f1f2835723531073ce2
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $30,383, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x3a26fe92df7726ea77e975a4a2c067bce9e032e6e2d3708e0ae284c500699da9.sol)

Why this severity: Breaks only if a maker moves its own account to real code; funds still leave by withdrawal.

What happens: This exchange fills an order only when a recovered address matches the maker and the order has not expired. order() only logs and stores nothing, so a maker with real code has no other way to place one. Withdrawals forward nearly all gas, so funds still leave.

What the team can do: Tell makers that orders signed by an account with real code will not fill; an EIP-7702 delegation keeps working.

Evidence:
- The [runtime code](https://etherscan.io/address/0xc6b330df38d6ef288c953f1f2835723531073ce2#code) masks a call's return value as an address, compares it with EQ, then checks the order's expiry, the recover-and-match shape of EtherDelta's trade.
- [order()](https://etherscan.io/address/0xc6b330df38d6ef288c953f1f2835723531073ce2#code) (selector 0x93f0bb51) emits an Order event built from the caller and stores nothing.
- [withdraw](https://etherscan.io/address/0xc6b330df38d6ef288c953f1f2835723531073ce2#code) (selector 0x2e1a7d4d) debits the caller's balance and forwards gas minus a fixed 0x8502, not a 2,300-gas stipend.
