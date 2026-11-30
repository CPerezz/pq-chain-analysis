[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
LocalEthereum escrow: raise a dispute before moving to real code

Contract: LocalEthereumEscrows 0x09678741bd50c3e74301f38fbd0136307099ae5d
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $8,761, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code)

Why this severity: Breaks only if a buyer or seller moves its own account to real code; it can settle or sign a dispute first.

What happens: This escrow holds ETH for peer trades. A disputed trade is split only by the arbitrator, on an ECDSA request from the buyer or seller. A party with real code can no longer sign one; if the other side won't release, cancel or sign either, the ETH stays. A delegation still works.

What the team can do: Tell buyers and sellers with open trades to finish them, or sign their dispute request, before moving their accounts to real code.

Evidence:
- [resolveDispute](https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code) recovers the request with ECDSA and accepts only the buyer or the seller.
- The [contract](https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code) holds 4.85 ETH, of which 0.0015 ETH is fees.
- The [arbitrator](https://etherscan.io/address/0xa38f728c9431a4248753c63423518faf4de63e18) is an account without code.
