[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Betting game's draw fails at EIP-8151: its proof check has fixed 3,000 gas

Contract: unnamed 0x4220698be33a9738898f430018f28aeceecaa6ff
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x4220698be33a9738898f430018f28aeceecaa6ff#code)

Why this severity: The 3,000 gas is a constant in code with no proxy slot or upgrade function, so no draw can complete again.

What happens: This betting game sets its winning number in Provable's callback, after a proof check with a fixed 3,000 gas per signature. Under EIP-8151 that check costs more, so every callback reverts and no draw completes. No bet is open, and Provable's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [Runtime code](https://etherscan.io/address/0x4220698be33a9738898f430018f28aeceecaa6ff#code) calls address 1 with a constant 3,000 gas (0x0bb8), the Provable proof-check idiom.
- [Runtime code](https://etherscan.io/address/0x4220698be33a9738898f430018f28aeceecaa6ff#code): the callback reverts when the random proof fails, before it sets the winning number.
