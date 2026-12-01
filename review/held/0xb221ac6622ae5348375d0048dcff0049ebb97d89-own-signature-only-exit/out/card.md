[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
OpenBazaar escrow parties must release open escrows before moving to real code

Contract: Escrow_v1_0 0xb221ac6622ae5348375d0048dcff0049ebb97d89
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $354, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb221ac6622ae5348375d0048dcff0049ebb97d89#code)

Why this severity: Breaks only if escrow parties move their own accounts to real code; enough of them can sign a release first.

What happens: This escrow holds 0.196 ETH that leaves only when enough of an escrow's own parties sign, or the seller alone after its timeout. A party whose account takes real code stops counting, so an escrow locks once too few of its signers remain without code.

What the team can do: Buyers, sellers and moderators with open escrows: sign their release before moving your account to real code.

Evidence:
- [_verifySignatures](https://etherscan.io/address/0xb221ac6622ae5348375d0048dcff0049ebb97d89#code) recovers each signature and requires an escrow party.
