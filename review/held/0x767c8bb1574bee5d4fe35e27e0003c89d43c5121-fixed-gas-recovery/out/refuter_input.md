# The card, as a reader sees it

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

# Sentences of What happens

- what-1: This trading bot runs an order only when the key 0x403c...3b13, fixed in its code, signed it, and recovers that key with a 3,000-gas call.  (checks: keyconst, gascall, ordertx)
- what-2: EIP-8151 makes the call fail, and the bot then reverts every order.  (checks: failrevert, errrevert)

# Other parts and their checks

- evidence-1: checks gascall, failrevert, errrevert
- evidence-2: checks ordertx
- justification: checks gascall, keyconst, notproxy
- action: checks gascall, notproxy
- whose (operator): checks keyconst, ordertx, bal, usdc
- pattern PQ-14, severity CRITICAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] notproxy: the address runs its own code, not a proxy
    {"code": "0x767c8bb1574bee5d4fe35e27e0003c89d43c5121", "is": "contract"}
    found: contract, 5,906 bytes
- [ok] gascall: the runtime code staticcalls the ecrecover precompile with a constant 3,000 gas
    {"bytecode": "0x767c8bb1574bee5d4fe35e27e0003c89d43c5121", "has": "60006001610bb8fa"}
    found: present in 5,906 bytes
- [ok] failrevert: when that call fails, the code jumps to its revert (custom error 0x898477d6) instead of continuing
    {"bytecode": "0x767c8bb1574bee5d4fe35e27e0003c89d43c5121", "has": "fa6101da576101da61032061006c56"}
    found: present in 5,906 bytes
- [ok] errrevert: the jump target stores error 0x898477d6 and reverts
    {"bytecode": "0x767c8bb1574bee5d4fe35e27e0003c89d43c5121", "has": "5b63898477d6600052"}
    found: present in 5,906 bytes
- [ok] keyconst: the signer key 0x403c...3b13 is a constant in the code
    {"bytecode": "0x767c8bb1574bee5d4fe35e27e0003c89d43c5121", "has": "7f000000000000000000000000403c92fa3623a5ffbba3054a4a24a55ceec73b13"}
    found: present in 5,906 bytes
- [ok] keycode: the signer key's account has no code
    {"code": "0x403c92fa3623a5ffbba3054a4a24a55ceec73b13", "is": "empty"}
    found: empty, 0 bytes
- [ok] ordertx: an order sent by 0x4b8c...9b70 at block 17,727,457 (July 2023) succeeded
    {"tx": "0x28c9dcd7ac7f82a7cfef35d85df9639c0e86a1b68842c2ce5bc63169251f6397", "to": "0x767c8bb1574bee5d4fe35e27e0003c89d43c5121", "ok": true}
    found: block 17,727,457, to 0x767c8bb1574bee5d4fe35e27e0003c89d43c5121, succeeded
- [ok] opcode: the order sender is an account without code
    {"code": "0x4b8ce3cace76ea0ea8893c2018ca86e847f19b70", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the bot holds 0.00000744 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x767c8bb1574bee5d4fe35e27e0003c89d43c5121"], "is": "7440000000000"}
    found: 7440000000000
- [ok] usdc: the bot holds 0.000487 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x767c8bb1574bee5d4fe35e27e0003c89d43c5121"], "is": "487"}
    found: 487
