[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Exchange makers whose accounts take real code must post orders with order()

Contract: unnamed 0xbd97ca9c41dc217414ed5433572601278749dee5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xbd97ca9c41dc217414ed5433572601278749dee5#code)

Why this severity: Breaks only if a maker moves to real code; order() still places orders and withdraw pays ETH with all gas.

What happens: This exchange fills a maker's order when the maker stored it with order() or signed it with ECDSA. A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it. Traders take ETH out with withdraw, which forwards all gas.

What the team can do: Tell makers whose accounts will take real code to place orders with order() instead of signing them off chain.

Evidence:
- The [code](https://etherscan.io/address/0xbd97ca9c41dc217414ed5433572601278749dee5#code) fills an order its maker stored, or whose signed hash recovers to the maker; order() stores one with no signature.
- The [exchange](https://etherscan.io/address/0xbd97ca9c41dc217414ed5433572601278749dee5#code) holds 0.001 ETH; a trader takes its own ETH out with withdraw, with no signature and all gas.
