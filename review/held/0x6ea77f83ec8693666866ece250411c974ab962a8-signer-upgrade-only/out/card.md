[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Exchanger's owner signatures stop if the owner's account takes real code

Contract: LeftoverExchanger 0x6ea77f83ec8693666866ece250411c974ab962a8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6ea77f83ec8693666866ece250411c974ab962a8#code)

Why this severity: Breaks only if the owner key moves to real code; the owner can still act by calling the contract directly.

What happens: This exchanger signs for itself (ERC-1271) only when the signature recovers to its owner key, fixed at deployment. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can still do the same by calling the contract directly.

What the team can do: Act through the owner's direct calls instead of signed orders before moving the owner account to real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x6ea77f83ec8693666866ece250411c974ab962a8#code) accepts a signature only if ECDSA recovers the immutable owner.
