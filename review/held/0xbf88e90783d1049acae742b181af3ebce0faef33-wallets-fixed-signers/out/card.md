[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Unused wallet with three fixed owners locks 0.58 ETH if two take real code

Contract: unnamed 0xbf88e90783d1049acae742b181af3ebce0faef33
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,047, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x68609bd5ca97e83c25cb8e373e632f1c9ba3c2a3daa9981e33c0d9dda873727c.sol)

Why this severity: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.

What happens: This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. It holds 0.58 ETH and has never paid out. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, the funds are locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xbf88e90783d1049acae742b181af3ebce0faef33#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.
- [The wallet's state](https://etherscan.io/address/0xbf88e90783d1049acae742b181af3ebce0faef33): nonce zero; its three owners hold no code and have sent no transaction.
