[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Coinchangex makers whose accounts take real code can no longer post orders

Contract: Coinchangex 0x2f23228b905ceb4734eb42d9b42805296667c93b
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $31,305, users' funds
Activity: 6 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2f23228b905ceb4734eb42d9b42805296667c93b#code)

Why this severity: Breaks only if a trader moves its own account to real code; ETH leaves only by a 2,300-gas transfer.

What happens: Coinchangex fills an order only if its ECDSA signature recovers to the maker named in it, and has no on-chain way to post one. A maker whose account takes real code can post no order; an EIP-7702 delegation keeps working. Deposited ETH leaves only by a 2,300-gas transfer to the trader.

What the team can do: Tell traders to withdraw their ETH before moving to real code, unless the new code accepts a 2,300-gas transfer.

Evidence:
- [trade](https://etherscan.io/address/0x2f23228b905ceb4734eb42d9b42805296667c93b#code) requires ecrecover of the order hash to return the maker.
- [withdraw](https://etherscan.io/address/0x2f23228b905ceb4734eb42d9b42805296667c93b#code) pays ETH with transfer, a 2,300-gas stipend.
