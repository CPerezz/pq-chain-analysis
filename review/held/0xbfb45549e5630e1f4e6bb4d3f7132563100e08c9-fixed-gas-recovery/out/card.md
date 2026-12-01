[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
LuckyStrike's fixed 3,000-gas recovery stops every jackpot draw

Contract: LuckyStrike 0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $2,070, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9#code)

Why this severity: A fixed gas amount in code with no upgrade path; draws fail from activation.

What happens: LuckyStrike pays jackpots only from an Oraclize callback that checks a proof by ecrecover. It gets a fixed 3,000 gas, so under EIP-8151 the pools are never paid. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9#code) treats a failed proof as a failed draw; only a passing draw moves the jackpot pool to a winner.
