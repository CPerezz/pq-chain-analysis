[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Unused plasma contract needs a plain-account operator key to sign blocks

Contract: unnamed 0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,805, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f#code)

Why this severity: Breaks only if the operator's account takes real code; the owner can set another operator.

What happens: This plasma contract holds 1 ETH but has no deposit and no submitted block, so nothing can exit yet. Blocks need an operator's ECDSA signature; an operator whose account takes real code cannot submit them.

What the team can do: Set an operator with setOperator whose key stays a plain account, and replace it before it takes real code.

Evidence:
- [Block storage](https://etherscan.io/address/0xbde98bce4a4ca1f93c984388a00578b966a5bdb2#code) recovers the block signer and requires it to be an operator.
