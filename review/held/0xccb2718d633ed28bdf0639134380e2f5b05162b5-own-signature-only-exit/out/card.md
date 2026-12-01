[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Trade parties whose accounts take real code can no longer open a dispute

Contract: ERC20EscrowV2 0xccb2718d633ed28bdf0639134380e2f5b05162b5
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $151,598, users' and the operator's
Activity: 16,254 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code)

Why this severity: Breaks only if a buyer or seller moves its account to real code; either party's signature still opens a dispute.

What happens: The arbitrator settles a disputed trade only with an ECDSA signature of its buyer or seller. A party with real code cannot sign; a 7702 delegation still can. Once both have, a contested trade ends only by a direct release or cancel, or the owner's sweep after a delay it sets (180 days now).

What the team can do: Tell buyers and sellers to finish open trades or sign any dispute before moving their accounts to real code.

Evidence:
- [resolveDispute](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) is open to the arbitrator only and requires the recovered signer to be the trade's buyer or seller.
- [claimStuck](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) lets the owner send a trade's tokens to its withdrawal address once the stuck delay, 180 days at the block, has passed.
