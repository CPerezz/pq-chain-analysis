[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Permit-based gasless swaps stop for users whose accounts take real code

Contract: unnamed 0x1b99964e61ae48fe6a386ba8e20d9565ab445530
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x6c5b33608d9e67448af6da33487fc99c50055202ffb563459b23f4d5adf17bd4.sol)

Why this severity: Only a user who moves its account to real code loses the permit-based gasless swap; nothing is held here.

What happens: LBSGasless lets two relayers swap a user's tokens when the user signs the swap with ECDSA. A user with real code loses the permit-based swap (an EIP-7702 delegation keeps it); the transferWithAuthorization swap stays open for tokens accepting ERC-1271 like USDC. It is not paused and holds no ETH.

What the team can do: Tell users to swap without this relayer before moving their accounts to real code, or accept ERC-1271 signatures.

Evidence:
- The [code](https://etherscan.io/address/0x1b99964e61ae48fe6a386ba8e20d9565ab445530#code) recovers a permit-based swap's signer with ECDSA and rejects it unless it is the user named; no ERC-1271 path.
- A relayer's call to the [contract](https://etherscan.io/address/0x1b99964e61ae48fe6a386ba8e20d9565ab445530#code) with a correct signature passes to the token's permit; with a wrong one it reverts with InvalidSwapSignature.
