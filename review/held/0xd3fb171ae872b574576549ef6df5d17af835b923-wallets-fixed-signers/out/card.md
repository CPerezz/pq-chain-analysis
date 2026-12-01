[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks once two owners move to real code

Contract: unnamed 0xd3fb171ae872b574576549ef6df5d17af835b923
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xd3fb171ae872b574576549ef6df5d17af835b923#code)

Why this severity: Breaks only if owners move their accounts to real code; before that, any two of the three owners can sign the funds out.

What happens: It spends, swaps, bridges and sets borrow details only on ECDSA signatures of two of its three owners, which nothing can change; the caller never counts. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.61 USDC is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a spendERC20 of the USDC to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xd3fb171ae872b574576549ef6df5d17af835b923#code) recovers each signature with ecrecover and requires two distinct stored owners.
- [The wallet](https://etherscan.io/address/0xd3fb171ae872b574576549ef6df5d17af835b923) has run eight signed calls, and its three owners hold no code.
