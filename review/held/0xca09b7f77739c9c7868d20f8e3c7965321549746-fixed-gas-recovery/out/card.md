[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Oraclize betting game's proof check fails for everyone under EIP-8151

Contract: unnamed 0xca09b7f77739c9c7868d20f8e3c7965321549746
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $180, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xcd15a141b1d528072b8c51432fb4b4320d0e0f277b919e422fe0d3add09e4248.sol)

Why this severity: The 3,000 gas given to the signature check is a constant in code that cannot be upgraded.

What happens: This betting game draws its number in an Oraclize callback that checks a proof with a fixed 3,000 gas. Under EIP-8151 that check fails for every proof, so no number is drawn and the 0.1 ETH bet stays. One of five bets is placed; Oraclize's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- The [runtime code](https://etherscan.io/address/0xca09b7f77739c9c7868d20f8e3c7965321549746#code) calls precompile 1 with PUSH2 0x0bb8 (3,000 gas).
