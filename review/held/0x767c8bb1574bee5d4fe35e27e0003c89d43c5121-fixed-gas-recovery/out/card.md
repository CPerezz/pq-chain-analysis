[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
An unnamed trading bot's fixed ecrecover gas reverts every signed order

Contract: unnamed 0x767c8bb1574bee5d4fe35e27e0003c89d43c5121
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xf1f0ad7795db2d2ce1c0a8d60eb9f7429301dc8895a82091c632e93b7fc4d39f.sol)

Why this severity: The 3,000 gas and the signer key are constants in code that is not a proxy.

What happens: This trading bot runs an order only when the key 0x403c...3b13, fixed in its code, signed it, and recovers that key with a 3,000-gas call. EIP-8151 makes the call fail, and the bot then reverts every order.

What the team can do: Move order flow to a new bot that gives ecrecover all its gas; this one's 3,000 is fixed in its code.

Evidence:
- The [runtime code](https://etherscan.io/address/0x767c8bb1574bee5d4fe35e27e0003c89d43c5121#code) staticcalls address 1 with a constant 3,000 gas and reverts when it fails.
- A signed [order](https://etherscan.io/tx/0x28c9dcd7ac7f82a7cfef35d85df9639c0e86a1b68842c2ce5bc63169251f6397) ran in July 2023.
