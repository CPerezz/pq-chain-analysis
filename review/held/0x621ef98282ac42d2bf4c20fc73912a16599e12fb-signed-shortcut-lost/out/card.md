[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve gauge permit stops working for accounts that take real code

Contract: LiquidityGaugeV6 0x621ef98282ac42d2bf4c20fc73912a16599e12fb · project curve
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $95, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x621ef98282ac42d2bf4c20fc73912a16599e12fb#code)

Why this severity: Lost only by moving the holder's account to real code; approve still works and a 7702 delegation keeps permit working.

What happens: A holder can approve a spender by signature (permit) or by a direct call. permit only recovers an ECDSA signature, with no ERC-1271 fallback. A holder whose account takes real code loses permit and keeps approve. No one holds gauge tokens at this block; the live gauge still takes deposits.

What the team can do: Use the direct approve call after moving your account to real code; the signed permit path stops working there.

Evidence:
- [permit](https://etherscan.io/address/0x621ef98282ac42d2bf4c20fc73912a16599e12fb#code) recovers the owner's signature with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x621ef98282ac42d2bf4c20fc73912a16599e12fb#code) sets the caller's allowance without any signature, so the same act stays open without one.
- [The code](https://etherscan.io/address/0x621ef98282ac42d2bf4c20fc73912a16599e12fb#code) comments that it supports contract wallets through ERC-1271, but never asks one: the interface selector is absent from the bytecode.
