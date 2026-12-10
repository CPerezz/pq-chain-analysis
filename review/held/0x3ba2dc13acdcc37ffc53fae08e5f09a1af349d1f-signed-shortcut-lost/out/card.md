[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
SynapX token holders lose permit once their accounts take real code

Contract: unnamed 0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f#code)

Why this severity: Permit stops working for a holder whose account takes real code; approve by direct call still works.

What happens: The SynapX token lets a holder approve a spender by a permit that must recover to the holder. A holder whose account takes real code loses permit and keeps approve by direct call; an EIP-7702 delegation keeps working. Its mining pool still holds the whole supply.

What the team can do: Tell holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps permit working.

Evidence:
- The [token's code](https://etherscan.io/address/0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f#code) recovers the permit signer with ecrecover and requires it to equal the owner; it has no ERC-1271 check.
- The [mining pool](https://etherscan.io/address/0xdf62d2f04f5b8d55d46817a7d91aa6ed8c51a28a) holds the whole supply and has distributed none of it.
