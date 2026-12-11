[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Aave collateral swap orders stop for users whose accounts take real code

Contract: CollateralSwapExecutorV5 0x55166003fabbe07a97e66743e696f5e6cb9a300b
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0, users' funds
Activity: 32 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x55166003fabbe07a97e66743e696f5e6cb9a300b#code)

Why this severity: Orders need the user's own ECDSA signature; only a user moving to real code loses them, and nothing is locked.

What happens: This executor swaps a user's Aave collateral between WETH and USDC, pulling the user's aTokens on a standing allowance. The operator fills an order only with the user's own ECDSA signature, so a user whose account takes real code cannot place orders; an EIP-7702 delegation keeps working.

What the team can do: Sign and fill any wanted orders before the user's account takes real code, or deploy a version that asks such accounts by ERC-1271.

Evidence:
- [_checkSigner](https://etherscan.io/address/0x55166003fabbe07a97e66743e696f5e6cb9a300b#code) recovers the order signature with ecrecover and reverts unless it equals the order's user.
- [A real fill](https://etherscan.io/tx/0xa5858a3a2fdb40c52c1a23ed8fc7dc8eb38de88bda06400d30e4ed150ba654bc) succeeds under the change as sent and reverts when the signing user's account has real code.
