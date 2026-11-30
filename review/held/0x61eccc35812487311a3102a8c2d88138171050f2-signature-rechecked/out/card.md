[CRITICAL] Breaks when another party migrates · confirmed  (as of 2026-11-18)
MEV block log: a producer moving to real code voids its signed payment

Contract: LogOfClaimedMEVBlocks 0x61eccc35812487311a3102a8c2d88138171050f2
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $180, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x61eccc35812487311a3102a8c2d88138171050f2#code)

Why this severity: No update path; a pool operator who mined on a producer's signed commitment is not paid.

What happens: A producer locks ETH here; a pool operator mines its block on the producer's signed commitment and claims payment later. If the producer's account takes real code first, the claim is skipped and the producer withdraws after the lock. Dormant: one 0.1 ETH deposit, its lock over since 2021.

What the team can do: (left empty)

Evidence:
- [submitClaim](https://etherscan.io/address/0x61eccc35812487311a3102a8c2d88138171050f2#code) moves the payment only if the signature recovers the producer; otherwise it does nothing.
- [The only deposit](https://etherscan.io/tx/0xb1a511fd35a20a103911044bfe6f236476d8166d9a6cf3e6e409d258855d3299), 0.1 ETH, is still credited in full.
