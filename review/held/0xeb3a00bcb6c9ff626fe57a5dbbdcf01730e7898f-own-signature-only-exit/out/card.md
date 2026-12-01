[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ZecSwap parties must sign shielded payouts before taking real code

Contract: ZecSwap 0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $138, whose funds not established
Activity: 15 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f#code)

Why this severity: Nothing breaks until the user or maker named in a swap moves its own account to real code; that holder can act first.

What happens: A claimed swap that pays into a Railgun note leaves only through payout, signed by the swap's user with ECDSA. Refund payouts and rescues need the maker's or user's ECDSA signature too. If that account has real code, the tokens stay in the contract; an EIP-7702 delegation keeps working.

What the team can do: Tell users and makers to complete or sign pending payout, refundPayout and rescue steps before moving their accounts to real code.

Evidence:
- [payout](https://etherscan.io/address/0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f#code) checks the user's signature with ecrecover and accepts only an exact match; there is no ERC-1271 or direct-call path.
