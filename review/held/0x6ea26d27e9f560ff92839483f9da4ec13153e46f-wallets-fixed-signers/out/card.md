[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks its USDT once two owners move to real code

Contract: unnamed 0x6ea26d27e9f560ff92839483f9da4ec13153e46f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $10, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x99692729f7989ed5d24720394ddd18d4c8efb0336d2e6d9a7e313baeaa515c3f.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds out.

What happens: This wallet spends ETH or tokens only on ECDSA signatures of two of its three stored owners; no function changes the owners. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, its 10 USDT is locked.

What the team can do: Before a second owner moves to real code, have two owners sign a transfer of the 10 USDT to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x6ea26d27e9f560ff92839483f9da4ec13153e46f#code) recovers each signature with ecrecover and requires at least two distinct stored owners.
