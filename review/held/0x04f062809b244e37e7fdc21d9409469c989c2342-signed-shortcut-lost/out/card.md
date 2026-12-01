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
