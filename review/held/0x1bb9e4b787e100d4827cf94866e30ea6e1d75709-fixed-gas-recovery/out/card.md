[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
EthLottery's fixed 3,000-gas recovery stops every draw for good

Contract: EthLottery 0x1bb9e4b787e100d4827cf94866e30ea6e1d75709
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $42, the operator's own
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1bb9e4b787e100d4827cf94866e30ea6e1d75709#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: EthLottery pays the prize only from an Oraclize callback that checks a proof by ecrecover. It gets a fixed 3,000 gas, so under EIP-8151 lottery 1's 0.023 ETH stays locked. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x1bb9e4b787e100d4827cf94866e30ea6e1d75709#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x1bb9e4b787e100d4827cf94866e30ea6e1d75709#code) reverts on a failed proof; withdraw pays only credited amounts.
