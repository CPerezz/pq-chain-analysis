[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed token subscriptions stop for subscribers whose accounts take real code

Contract: unnamed 0xb4bae1f0edeea19772d37912888f90a8e7425885
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xb4bae1f0edeea19772d37912888f90a8e7425885#code)

Why this severity: Only a subscriber moving to real code loses the signed pull; paying directly still works.

What happens: This token-subscription contract lets anyone pull a subscriber's tokens to a payee each period, on the subscriber's one signature, recovered with ECDSA on every pull and cancel. A subscriber whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. It holds nothing.

What the team can do: (left empty)

Evidence:
- [Bytecode](https://etherscan.io/address/0xb4bae1f0edeea19772d37912888f90a8e7425885#code): cancelSubscription accepts the subscriber's own ECDSA signature and rejects any other key's.
