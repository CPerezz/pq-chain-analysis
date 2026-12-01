[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
Mizhen Game One's fixed 3,000-gas recovery keeps its pot shut for good

Contract: MZT1 0x0bc146385d4a1b64bf214279d7b84784f1ade72b
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $81, users' and the operator's
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: Mizhen Game One opens its 0.0405 ETH pot only from an Oraclize callback that checks a proof by ecrecover. It gets a fixed 3,000 gas, so under EIP-8151 the pot stays locked. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code) does nothing on a failed proof; only a passed proof reaches winnerCheck, which opens the pot.
