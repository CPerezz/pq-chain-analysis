[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks once two owners move to real code

Contract: unnamed 0xa7e0da1fd27a14adb887cf805d27770e03581514
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xa7e0da1fd27a14adb887cf805d27770e03581514#code)

Why this severity: Breaks only if owners move their accounts to real code; before that, any two of the three owners can sign the funds out.

What happens: This wallet moves funds only on ECDSA signatures of two of its three owners, which no function can change; the caller never counts. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 1 USDT is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the USDT to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xa7e0da1fd27a14adb887cf805d27770e03581514#code) recovers each signature with ecrecover and requires two distinct stored owners.
