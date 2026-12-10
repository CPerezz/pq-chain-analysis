[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Aurus Token's unused signed transfer would refuse holders with real code

Contract: unnamed 0xcc55893d98a35714a7147a17b3629f0d7b9f7abb
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xcc55893d98a35714a7147a17b3629f0d7b9f7abb#code)

Why this severity: Only if the owner opens signed transfers would a holder with real code lose them; transfer still works.

What happens: Aurus Token has a signed transfer: a whitelisted delegate submits a holder's ECDSA signature and the token debits the recovered holder. No whitelister or delegate is set at the block; the owner can set one. A holder whose account takes real code would lose it; transfer still works.

What the team can do: Before opening signed transfers, tell holders whose accounts take real code to use transfer instead.

Evidence:
- The [contract's code](https://etherscan.io/address/0xcc55893d98a35714a7147a17b3629f0d7b9f7abb#code) signs BetaDelegatedTransfer and refuses callers that are not whitelisted delegates.
- Its [read functions](https://etherscan.io/address/0xcc55893d98a35714a7147a17b3629f0d7b9f7abb#readContract) show no delegate whitelister set; the owner, an account without code, can set one.
