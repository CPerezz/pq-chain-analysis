[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
LocalEthereum escrow parties with real code cannot raise disputes

Contract: LocalEthereumEscrows 0x9f543912b88b98b7a2729ab9dc713217e52c3c75
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $290, users' and the operator's (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9f543912b88b98b7a2729ab9dc713217e52c3c75#code)

Why this severity: Breaks only if a buyer or seller moves its own account to real code; until then disputes work as today.

What happens: This escrow holds ETH for open trades; the arbitrator settles a dispute only with an ECDSA signature by the buyer or seller. A party with real code can still call release or cancel but cannot ask for a dispute, and each payout is a 2,300-gas transfer its code may refuse.

What the team can do: Settle or dispute open trades before moving a buyer or seller account to real code.

Evidence:
- [resolveDispute](https://etherscan.io/address/0x9f543912b88b98b7a2729ab9dc713217e52c3c75#code) is arbitrator-only and requires a signature recovering to the buyer or the seller.
