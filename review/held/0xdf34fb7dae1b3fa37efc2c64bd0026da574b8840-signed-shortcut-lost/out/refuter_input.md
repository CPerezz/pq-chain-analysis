# The author proposes: not-affected

Not a separate issue: orders here are placed only by the maker's signature, with no direct call that places one, and the signed cancel recovers the order's signer and requires it to be the caller, so it serves only those signed orders. That is the root issue of this address's card filed under 7702-own-key-only (PQ-21, makers with real code can no longer place orders); withdraw and withdrawTo take no signature.

# The author's checks, as run

- [ok] trade-fn: the single-order fill function is in the code
    {"bytecode": "0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840", "has": "63d13c22ca"}
    found: present in 16,524 bytes
- [ok] cancel-fn: the signed cancel function is in the code
    {"bytecode": "0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840", "has": "637d8d326e"}
    found: present in 16,524 bytes
- [ok] withdraw-fn: withdraw(uint256) is in the code
    {"selector": "0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840", "fn": "withdraw(uint256)"}
    found: 0x2e1a7d4d present
- [ok] withdrawto-fn: withdrawTo(uint256,address) is in the code
    {"bytecode": "0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840", "has": "63c86283c8"}
    found: present in 16,524 bytes
