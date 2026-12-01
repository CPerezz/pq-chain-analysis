[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PokeRaid players can get raid credit by a direct call, no signature needed

Contract: PokeRaidHookV2 0xb1160236017bbc3fe961957a785e24efd808c0cc
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb1160236017bbc3fe961957a785e24efd808c0cc#code)

Why this severity: A player can skip the signed proof entirely by calling PokeRouter.attackWithETH directly for the same credit.

What happens: Swapping through the generic authorized router only credits raid damage if hookData carries a proof signed by that same player. PokeRouter, the trusted attack router, lets any account call attackWithETH directly for the same credit, no signature at all.

What the team can do: (left empty)

Evidence:
- [attackWithETH](https://repo.sourcify.dev/contracts/full_match/1/0xb467ceCFdE94b40106c326f3bc6931c4D4dBF05d/) calls prepareAttackContext(msg.sender) with no signature before swapping.
