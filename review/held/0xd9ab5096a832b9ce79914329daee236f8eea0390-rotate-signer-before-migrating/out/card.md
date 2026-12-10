[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Kernel owner with real code loses signing but still acts by direct call

Contract: ECDSAValidator 0xd9ab5096a832b9ce79914329daee236f8eea0390
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 12,702 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd9ab5096a832b9ce79914329daee236f8eea0390#code)

Why this severity: An owner whose account has real code still calls its Kernel account directly: nothing locks.

What happens: This module approves a Kernel account's user operations and signatures only when ECDSA recovers the owner stored for that account. An owner whose account takes real code loses those (an EIP-7702 delegation keeps them), but can still call its account directly.

What the team can do: Kernel owners moving to real code: act by direct calls, or have the account set a new owner with enable first.

Evidence:
- [validateUserOp and validateSignature](https://etherscan.io/address/0xd9ab5096a832b9ce79914329daee236f8eea0390#code) accept only when ECDSA recovers the account's stored owner.
- [validCaller](https://etherscan.io/address/0xd9ab5096a832b9ce79914329daee236f8eea0390#code) accepts a call from the stored owner; a Kernel account using it runs its owner's direct call and refuses others.
