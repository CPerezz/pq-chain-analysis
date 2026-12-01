[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
HexLotto's fixed 3,000-gas recovery stops every prize draw for good

Contract: HexLotto 0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $13, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24#code)

Why this severity: The 3,000 gas to the precompile is fixed in code, with no proxy or upgrade path.

What happens: HexLotto's pot callback checks its oracle proof with a 3,000-gas recovery. Under EIP-8151 every proof fails and the pots stay locked. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: Trigger finishYearly, and after lowering the minimum pot, finishThreeYearly, before EIP-8151; draws pay only if Provable answers again.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24#code) reverts on a failed proof; only its success branch pays a pot to a winner.
