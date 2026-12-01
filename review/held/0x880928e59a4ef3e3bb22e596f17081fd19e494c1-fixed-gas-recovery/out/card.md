[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
Lottery's fixed 3,000-gas recovery means no draw can ever pay a winner

Contract: Lottery 0x880928e59a4ef3e3bb22e596f17081fd19e494c1
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $35, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: Lottery pays its balance to a winner only from an Oraclize callback whose proof check recovers a signature. That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and no draw pays. Two players' bets await a draw; the oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code) pays the balance only when the proof passes; a failed proof closes the round unpaid.
