[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
HEXLOTTO's fixed 3,000-gas recovery stops every prize draw for good

Contract: HEXLOTTO 0x51a46d6f029bd7da36b16ea78baca80b2c447059
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $2, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x51a46d6f029bd7da36b16ea78baca80b2c447059#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: HEXLOTTO pays its four HEX prize pots only through a Provable callback that checks a proof by signature recovery. The recovery gets a fixed 3,000 gas, so under EIP-8151 the proof always fails and the 42,000 HEX in the pots stay locked. The oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x51a46d6f029bd7da36b16ea78baca80b2c447059#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x51a46d6f029bd7da36b16ea78baca80b2c447059#code) reverts on a failed proof; only the success branch pays a pot to its winner.
