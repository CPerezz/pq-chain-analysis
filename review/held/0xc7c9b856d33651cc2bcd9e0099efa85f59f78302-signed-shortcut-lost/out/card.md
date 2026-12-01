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
