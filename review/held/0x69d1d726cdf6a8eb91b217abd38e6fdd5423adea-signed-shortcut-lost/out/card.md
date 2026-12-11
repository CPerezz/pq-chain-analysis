[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Makers whose accounts take real code can no longer sign orders here

Contract: TokenExchange 0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $2, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea#code)

Why this severity: Breaks only if a maker moves its account to real code; ETH then leaves only by a 2,300-gas transfer.

What happens: This exchange fills only orders their maker signed with ECDSA; it has no on-chain orders. A maker whose account takes real code can no longer place orders; an EIP-7702 delegation works. The trade tracker is the owner's address, which has no code, so trades revert until the owner resets it.

What the team can do: Tell makers to withdraw ETH before migrating: a 2,300-gas transfer may not reach real code, and signed orders stop filling.

Evidence:
- [trade](https://etherscan.io/address/0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea#code) reverts unless ecrecover of the order's signature equals the maker.
- [withdraw](https://etherscan.io/address/0x69d1d726cdf6a8eb91b217abd38e6fdd5423adea#code) pays the caller its own ETH balance with a 2,300-gas transfer, without a signature.
