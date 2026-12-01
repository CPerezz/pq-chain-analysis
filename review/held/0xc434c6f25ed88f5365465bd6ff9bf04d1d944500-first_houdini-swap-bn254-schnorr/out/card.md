[HIGH] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
PrivateDEX deposits rest on BN254 proofs a quantum attacker could forge

Contract: unnamed 0xc434c6f25ed88f5365465bd6ff9bf04d1d944500
Found by: top-callers-classification · Uses elliptic-curve maths for randomness or group signatures; a quantum computer could pick the result or sign for the group.
Holds in ETH and priced tokens: $4, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x2b4cbbd2b55836c723ccbf74afa1c7226a290990d47cca4ca85e1fed1743ac5e.sol)

Why this severity: The proof library is fixed in code with no proxy; the owner only edits a whitelist, so only a redeploy fixes it.

What happens: This PrivateDEX releases a token deposit to any address on a Schnorr-style proof over BN254 curve points, checked with the curve add and multiply precompiles. A quantum attacker who solves a deposit's discrete log can produce such a proof and withdraw that deposit.

What the team can do: Redeploy with a post-quantum ownership proof and ask depositors to withdraw from this contract.

Evidence:
- [Runtime code](https://etherscan.io/address/0xc434c6f25ed88f5365465bd6ff9bf04d1d944500#code) matches verified PrivateDEX 0xa88bead2 except the linked library, whose code is the same.
- [VerifyProof](https://etherscan.io/address/0xa88bead2811b26b5d01c8dc8ba0db1b26516735a#code) checks R + e*B == z*A on BN254 before WithdrawERC20 pays out.
