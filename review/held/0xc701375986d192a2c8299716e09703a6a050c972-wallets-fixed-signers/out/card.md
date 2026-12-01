[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with three fixed owners locks its ETH if two move to real code

Contract: unnamed 0xc701375986d192a2c8299716e09703a6a050c972
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $523, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x5867ffbfe6fd6a695cd7761624e5ce8440821a68f048f6ba78835b432ebab2a9.sol)

Why this severity: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.

What happens: This wallet pays out when two of its three fixed owners sign with ECDSA; an executor argument only restricts who relays the call. An owner whose account takes real code can no longer sign; a delegation still works. Once two take real code, the 0.29 ETH locks.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xc701375986d192a2c8299716e09703a6a050c972) recovers each signature with ecrecover, requires owners in increasing order, two of three.
