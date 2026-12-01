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
