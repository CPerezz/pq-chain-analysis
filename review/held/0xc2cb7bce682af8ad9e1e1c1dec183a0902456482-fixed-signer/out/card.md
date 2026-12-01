[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Account's signed operations stop if its fixed owner takes real code

Contract: unnamed 0xc2cb7bce682af8ad9e1e1c1dec183a0902456482
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 14 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x4e3d20eda3dd734f24f27f4edc19de47c778b86e0789bf18f0ef3ce552f59d5f.sol)

Why this severity: Breaks only if the owner moves to real code, and the owner can still run the same calls by calling execute directly.

What happens: This ERC-4337 account accepts a user operation only when its ECDSA signature recovers to the owner fixed in its code. If the owner takes real code, signed operations stop (an EIP-7702 delegation keeps working); the owner can still call execute directly and reach the 0.0016 ETH deposit.

What the team can do: Before moving the owner to real code, make sure its new code can call execute here directly.

Evidence:
- [The account's code](https://etherscan.io/address/0xc2cb7bce682af8ad9e1e1c1dec183a0902456482#code) lets execute run when the caller is the EntryPoint or the owner, and recovers the signature in validateUserOp.
