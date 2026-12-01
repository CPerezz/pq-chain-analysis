[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
2-of-3 wallet with fixed owners locks its ETH if two move to real code

Contract: unnamed 0xac30dcd8a68b00dd84d26940a070024b00b3cc1a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $384, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xbd6166e0cd2ee396b397ab25b798403773d0d1c639855945c1f2140dc1ece724.sol)

Why this severity: Breaks only if owners move their accounts to real code; two owners can first sign the funds out.

What happens: This wallet pays out only when two of its three fixed owners sign with ECDSA; anyone may submit, and the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, the 0.2129 ETH is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the ETH to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xac30dcd8a68b00dd84d26940a070024b00b3cc1a#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.
- [The wallet](https://etherscan.io/address/0xac30dcd8a68b00dd84d26940a070024b00b3cc1a) holds 0.2129 ETH after 4 signed executions; none of its three owners holds code.
