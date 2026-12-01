[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Fintoch wallet owners must move its funds before two of them take real code

Contract: Fintoch 0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f · project fintoch
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $15, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f#code)

Why this severity: The three owners are fixed; once two of them move their accounts to real code, nothing can spend.

What happens: This Fintoch wallet holds 15 USDT and spends only when two of its three owners sign with ECDSA. The owners are set once at deployment and cannot be replaced. Once two owners move their accounts to real code, nothing moves the funds; an EIP-7702 delegation keeps working.

What the team can do: Move the wallet's USDT to a new wallet with two owners' signatures before a second owner moves its account to real code.

Evidence:
- [_validSignature](https://etherscan.io/address/0x1fc03ab8842718c3ac511f2d0a5dd1d09459384f#code) recovers each signature with ecrecover and requires the required count of distinct owners.
