[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
LuckyStrike's fixed 3,000-gas recovery stops every jackpot draw for good

Contract: LuckyStrike 0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $36, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: LuckyStrike's jackpot callback checks its Oraclize proof with a 3,000-gas recovery. Under EIP-8151 every callback reverts; no bet was ever placed and the pools are empty. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b#code) reverts on a failed proof; only the success branch pays a jackpot pool.
