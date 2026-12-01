[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trading account locks if its fixed signer key moves to real code

Contract: unnamed 0x072aaea048994c6124a1cc9f23e27e72adbb3ba0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 7 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xf0110817de62e745f992f402b801e557a97ad9432f31ac6ce4a5271ecfa0458c.sol)

Why this severity: Breaks only if the signer moves its own account to real code.

What happens: This ERC-4337 account accepts an operation only when its ECDSA signature recovers to a signer fixed in its code; fund-moving functions accept only EntryPoint v0.8. If that signer takes real code, its 0.0002 ETH EntryPoint deposit locks; an EIP-7702 delegation keeps working.

What the team can do: Before moving key 0x208d1e45... to real code, move this account's assets and its EntryPoint deposit out with a signed user operation.

Evidence:
- [The account's code](https://etherscan.io/address/0x072aaea048994c6124a1cc9f23e27e72adbb3ba0#code) compares the recovered address with the constant signer and checks the EntryPoint as caller.
