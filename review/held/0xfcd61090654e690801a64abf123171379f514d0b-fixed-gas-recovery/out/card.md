[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Random-number contract's fixed 3,000-gas recovery rejects every Provable answer

Contract: unnamed 0xfcd61090654e690801a64abf123171379f514d0b
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $5, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x8c9e59b3bc4495c00d8cfe1005d5fdc7c0a03db2b3bd837a22fa995b87155d03.sol)

Why this severity: The 3,000 gas is a constant in the code, which has no proxy and no owner function to change the proof check.

What happens: This contract stores random numbers from Provable after a proof check that gives ecrecover a fixed 3,000 gas; under EIP-8151 every proof fails and the callback stores nothing. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

What the team can do: (left empty)

Evidence:
- [The code](https://etherscan.io/address/0xfcd61090654e690801a64abf123171379f514d0b#code) calls the precompile with a fixed 3,000 gas (PUSH2 0x0bb8 before the CALL to address 1).
- [__callback](https://etherscan.io/address/0xfcd61090654e690801a64abf123171379f514d0b#code) returns without a new number when the proof fails.
