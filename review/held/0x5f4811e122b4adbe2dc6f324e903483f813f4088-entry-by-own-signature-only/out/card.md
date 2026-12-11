[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Debt swap orders stop filling once the signing account takes real code

Contract: DebtSwapExecutorV6 0x5f4811e122b4adbe2dc6f324e903483f813f4088
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0, users' funds
Activity: 36 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x5f4811e122b4adbe2dc6f324e903483f813f4088#code)

Why this severity: Breaks only if a signing user moves to real code; the contract holds nothing, so only its relayed debt swaps stop.

What happens: This executor swaps a user's Aave debt between WETH and USDC when the operator relays an order that user signed with ECDSA. If the user's account takes real code, its signature stops counting and its orders no longer fill; an EIP-7702 delegation keeps working.

What the team can do: Add an ERC-1271 path in a new deployment before any signing user moves its account to real code.

Evidence:
- [_checkSigner](https://etherscan.io/address/0x5f4811e122b4adbe2dc6f324e903483f813f4088#code) requires the ECDSA-recovered address to equal the order's user, with no ERC-1271 path.
- [A real fill](https://etherscan.io/tx/0x5e9f81ff5554c971a77b62bea8468c60820a7835f06c70956d98dfd987511ec9) succeeds under the change and with a delegation at the signer, and reverts with real code there.
