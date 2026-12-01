[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token.Store makers with real code lose signed orders; withdraw stays

Contract: TokenStore 0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $1,144,303, users' funds (this address)
Activity: 72 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8#code)

Why this severity: Breaks only for a maker who moves its own account to real code; taking and withdrawing stay.

What happens: Token.Store fills an order only when its ECDSA signature recovers to the maker. A maker whose account takes real code can no longer have orders filled; an EIP-7702 delegation keeps working. It still takes orders as caller and withdraws by direct call; nothing is locked.

What the team can do: Tell makers moving to real code that their signed orders stop filling; they can still take and withdraw.

Evidence:
- [trade](https://etherscan.io/address/0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8#code) requires the maker's recovered ECDSA signature; the taker is the caller.
- [withdraw and withdrawToken](https://etherscan.io/address/0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8#code) pay the caller its own balance without a signature.
