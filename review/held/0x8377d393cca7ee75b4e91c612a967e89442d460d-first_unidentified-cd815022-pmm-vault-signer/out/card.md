[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
PMM vault signs orders for a forged operator key; owner Safe can empty it

Contract: unnamed 0x8377d393cca7ee75b4e91c612a967e89442d460d
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $315,195, the operator's own
Activity: 4,101 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xa8e68a7f3071f558cd361468c59fda71e402d48220b2a3338b462070e5491cb1.sol)

Why this severity: The ECDSA check cannot be changed; the fix is a new vault the owner Safe moves the inventory to.

What happens: This vault holds a market maker's inventory and signs PMM orders as an ERC-1271 maker. It accepts an order when an ECDSA signature recovers an operator the owner set, so a quantum attacker who recovers an operator key can approve orders that move its tokens.

What the team can do: Have the owner Safe move the inventory with multiSend to a vault that checks a post-quantum operator signature.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x8377d393cca7ee75b4e91c612a967e89442d460d#code) returns the magic value only for a signature from a listed operator.
- [multiSend and setOperator](https://etherscan.io/address/0x8377d393cca7ee75b4e91c612a967e89442d460d#code) are owner-only; the owner is a 2-of-5 Safe 1.4.1.
