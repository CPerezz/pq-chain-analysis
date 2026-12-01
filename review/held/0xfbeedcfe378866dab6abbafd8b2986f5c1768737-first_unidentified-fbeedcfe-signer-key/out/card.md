[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
1inch maker trusts one hardcoded ECDSA key a quantum computer could forge

Contract: unnamed 0xfbeedcfe378866dab6abbafd8b2986f5c1768737
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $875,904, the operator's own
Activity: 29,443 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xe4655f85874e38780979963e8a05a76c8054ccbfe833ab3a3022b821470f5fdb.sol)

Why this severity: The signer is a bytecode constant with no setter; MEDIUM, only a new deployment can replace it.

What happens: The contract holds about 417.5 WETH, 21,818 USDC, 49,999 USDT and 9.97 ETH. It answers isValidSignature by ECDSA, comparing the signer to one address fixed in its bytecode, 0xa009fa1a…. Whoever forges that key can sign 1inch orders that take the inventory.

What the team can do: Deploy a new maker contract with a post-quantum isValidSignature and move the inventory to it.

Evidence:
- The [contract](https://etherscan.io/address/0xfbeedcfe378866dab6abbafd8b2986f5c1768737#code) recovers the signer with ECDSA and compares it to the constant 0xa009fa1a…, returning the ERC-1271 magic value only on a match.
- A real [1inch fill](https://etherscan.io/tx/0x55419b7a0b9928ecdb0f642c2bffc52e54fca3bca0667b433f823a82f7177b76) through the AggregationRouterV6 succeeded against this contract.
- A second real [1inch fill](https://etherscan.io/tx/0xf83fd11f394cd2a2a4fab370c0117edb427cde98920d0e9fd6b94a5878219531) also succeeded.
