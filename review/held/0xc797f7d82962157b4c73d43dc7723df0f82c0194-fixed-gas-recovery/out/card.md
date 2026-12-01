[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
EthereumPot's fixed 3,000-gas recovery stops every draw, so the pot never pays

Contract: EthereumPot 0xc797f7d82962157b4c73d43dc7723df0f82c0194
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $184, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xc797f7d82962157b4c73d43dc7723df0f82c0194#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: EthereumPot pays its pot only through an Oraclize callback that checks a proof by signature recovery. The recovery gets a fixed 3,000 gas, so under EIP-8151 the proof always fails and the closed round's 0.10 ETH stays. The oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0xc797f7d82962157b4c73d43dc7723df0f82c0194#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xc797f7d82962157b4c73d43dc7723df0f82c0194#code) reverts on a failed proof; only a passing one pays the winner and the owner and reopens the pot.
