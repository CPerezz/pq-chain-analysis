[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
LuckyStrike's fixed 3,000-gas recovery stops every jackpot draw for good

Contract: LuckyStrike 0x433c32ee665c932986710e6dc028b6fb3b2fd126
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $36, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x433c32ee665c932986710e6dc028b6fb3b2fd126#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: LuckyStrike pays its jackpot pools only from an Oraclize callback whose proof check gets a fixed 3,000 gas. Under EIP-8151 that check always fails, so no jackpot is ever drawn; no bet was ever placed and the pools are empty. The oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x433c32ee665c932986710e6dc028b6fb3b2fd126#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x433c32ee665c932986710e6dc028b6fb3b2fd126#code) reverts on a failed proof; only the success branch pays a jackpot pool to its winner.
