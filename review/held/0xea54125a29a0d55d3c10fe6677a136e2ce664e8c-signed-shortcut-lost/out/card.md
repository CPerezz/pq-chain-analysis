[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Holders whose accounts take real code lose permit on this token

Contract: unnamed 0xea54125a29a0d55d3c10fe6677a136e2ce664e8c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xea54125a29a0d55d3c10fe6677a136e2ce664e8c#code)

Why this severity: Breaks only if a holder moves its account to real code; that holder can still call approve directly.

What happens: This unverified token, named Tether USD on chain, lets a holder approve a spender by a signed permit or by calling approve. Permit accepts only a signature that recovers to the holder, and never asks an account with code. A holder whose account takes real code loses permit; approve still works.

What the team can do: Call approve directly, not permit, for any holder account that has moved to real code.

Evidence:
- The [bytecode](https://etherscan.io/address/0xea54125a29a0d55d3c10fe6677a136e2ce664e8c#code) reverts a permit whose signature does not recover to the owner, and has no ERC-1271 call.
