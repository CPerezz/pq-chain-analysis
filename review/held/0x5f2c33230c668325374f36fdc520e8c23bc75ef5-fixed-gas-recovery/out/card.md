[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
LuckyStrike copy: fixed 3,000-gas recovery stops every jackpot draw for good

Contract: unnamed 0x5f2c33230c668325374f36fdc520e8c23bc75ef5
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $36, the operator's own (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x67668d9351f2b872d2fd22cb83f82ccb5244d7cd1769d1fbb452cde82e45a337.sol)

Why this severity: The 3,000 gas given to the signature check is a constant in the code, and the contract has no proxy or upgrade path.

What happens: This LuckyStrike copy pays jackpots only through an Oraclize callback that checks a signature recovery against a Ledger proof. That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails for good; no bet has been placed yet, so nothing is locked today.

What the team can do: (left empty)

Evidence:
- The [runtime code](https://etherscan.io/address/0x5f2c33230c668325374f36fdc520e8c23bc75ef5#code) calls the precompile with a constant 3,000 gas (PUSH2 0x0bb8).
- At the block, [the contract](https://etherscan.io/address/0x5f2c33230c668325374f36fdc520e8c23bc75ef5#code) has no bets and all its pools are zero.
- [The Oraclize callback sender](https://etherscan.io/address/0x26588a9301b0428d95e6fc3a5024fce8bec12d51) has sent nothing since January 2022.
