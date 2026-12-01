[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Trade parties whose accounts take real code lose relayed release and cancel

Contract: ERC20EscrowV2 0xccb2718d633ed28bdf0639134380e2f5b05162b5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $151,598, users' and the operator's
Activity: 16,254 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code)

Why this severity: Breaks only if a party moves its account to real code; it can still release or cancel by a direct call.

What happens: A relayer can release a trade on the seller's ECDSA signature, or cancel it on the buyer's. A party whose account takes real code loses that signed path; an EIP-7702 delegation keeps it. Each can still release or cancel by calling the escrow itself, so nothing locks.

What the team can do: Tell sellers and buyers whose accounts take real code to call release or buyerCancel directly instead of signing.

Evidence:
- [relay](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) recovers one ECDSA signature and acts only when it is the buyer's cancel or the seller's release.
- [release and buyerCancel](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) do the same acts when called by the seller or the buyer.
