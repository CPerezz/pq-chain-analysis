[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trading contract's fixed signer key fails if its account takes real code

Contract: unnamed 0xfe17b2bb237a4f4c28470ade25be917dfb0da56e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 8 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xfe17b2bb237a4f4c28470ade25be917dfb0da56e#code)

Why this severity: Breaks only if its one signer moves its account to real code; the key is a constant and cannot be replaced.

What happens: This contract runs Uniswap v4 trades and withdrawals on orders signed by one key written into its code. If that key's account takes real code, the contract rejects its orders; the EIP-7702 delegation it has today keeps working.

What the team can do: Deploy a new contract with a new signer before the signer's account takes real code; this one's signer cannot be replaced.

Evidence:
- In the [contract's bytecode](https://etherscan.io/address/0xfe17b2bb237a4f4c28470ade25be917dfb0da56e#code) the recovered signer is compared with a constant address, with no ERC-1271 fallback.
- This [signed withdrawal](https://etherscan.io/tx/0x5e26205cc9097ca2929a836cdb035efecbe5f1abb1d34ee713f06b1334b135ba) succeeds today and reverts when the signer has real code.
