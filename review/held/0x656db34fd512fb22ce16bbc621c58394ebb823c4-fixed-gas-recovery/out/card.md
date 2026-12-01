[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
EtheRate Game's fixed 3,000-gas recovery stops every draw for good

Contract: Game 0x656db34fd512fb22ce16bbc621c58394ebb823c4
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $90, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: The Game pays each round's bank only from an Oraclize callback whose proof is checked by signature recovery. That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and the 0.05 ETH of bets in round 1 stays locked. The oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code) reverts on a failed proof; withdrawAllWei and thisIsTheEnd need zero open bets.
