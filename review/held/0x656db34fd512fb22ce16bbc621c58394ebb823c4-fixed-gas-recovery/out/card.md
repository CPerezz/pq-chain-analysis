[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
EtheRate Game's fixed 3,000-gas recovery stops every draw for good

Contract: Game 0x656db34fd512fb22ce16bbc621c58394ebb823c4
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $90, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: The Game's payout callback checks its Oraclize proof with a 3,000-gas recovery. Under EIP-8151 every proof fails and round 1's 0.05 ETH of bets stays locked. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code) reverts on a failed proof; withdrawAllWei and thisIsTheEnd need zero open bets.
