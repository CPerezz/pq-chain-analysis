[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
LuckyStrike's fixed 3,000-gas recovery stops every jackpot draw for good

Contract: LuckyStrike 0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $59, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: LuckyStrike pays its four jackpot pools only through an Oraclize callback that checks a proof by signature recovery. The recovery gets a fixed 3,000 gas, so under EIP-8151 the proof always fails, and no other function pays the pools. The oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c#code) reverts on a failed proof; only the success branch pays a jackpot pool to its winner.
