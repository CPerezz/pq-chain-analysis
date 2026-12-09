[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bot contract's signatures stop if its key's account takes real code

Contract: unnamed 0x8a2eb0a3736518bf4879639735b7207c9bb36711
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x8a2eb0a3736518bf4879639735b7207c9bb36711#code)

Why this severity: Breaks only if the one key moves to real code; that key can still act by calling the contract directly.

What happens: This contract answers signature checks for itself only when one key fixed in its code signed, recovered with ECDSA. If that key's account takes real code, the signed path stops; an EIP-7702 delegation keeps working, and the key can still call the contract directly.

What the team can do: (left empty)

Evidence:
- The [bytecode](https://etherscan.io/address/0x8a2eb0a3736518bf4879639735b7207c9bb36711#code) recovers the signer and compares it with a constant address; the same address alone may call the contract directly.
