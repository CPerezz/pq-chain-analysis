[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks once two owners move to real code

Contract: unnamed 0x9f6f90d6553299512bdb187e44713e5bdefeb6ad
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x81d1ac4aa660edc6772e72342b6d8c097c6c7fd77d1511b0858bd91982afbb5c.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds out.

What happens: This wallet spends ETH or tokens on ECDSA signatures from two of its 3 owners, fixed in its code; anyone can relay them. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, its 0.0009 ETH is locked.

What the team can do: Before a second owner moves to real code, have two owners sign the ETH out to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x9f6f90d6553299512bdb187e44713e5bdefeb6ad#code) recovers each signature with ecrecover and requires each to be a stored owner.
