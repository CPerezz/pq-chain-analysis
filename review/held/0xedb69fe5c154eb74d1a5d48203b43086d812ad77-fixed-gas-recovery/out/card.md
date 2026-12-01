[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
An unnamed Oraclize crate sale's fixed gas blocks a retry of its unopened crate

Contract: unnamed 0xedb69fe5c154eb74d1a5d48203b43086d812ad77
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $1, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x1d6a4f494a6a15944b803dff6bd9354d05e1ab1f1a876557a96b1b0a79ede190.sol)

Why this severity: The 3,000 gas is a literal call operand and the code is not a proxy; pause, withdraw and ownership never touch it.

What happens: Crates open on an Oraclize random number whose proof a 3,000-gas ecrecover checks; EIP-8151 fails every proof. Sales closed in February 2018; its one crate sold is unopened. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

What the team can do: Withdraw the 0.0004 ETH with withdraw() and settle the buyer: the crate opens only if Provable answers again.

Evidence:
- The [runtime code](https://etherscan.io/address/0xedb69fe5c154eb74d1a5d48203b43086d812ad77#code) calls address 1 with a constant 3,000 gas.
- Provable answered the one [crate purchase](https://etherscan.io/tx/0xe45646dfd148e9f2bbd0b2291531bd92e01bf4f2644396b0379b93942eefd419)'s query at block 5,036,097, and that callback failed; the crate has been unopened since February 2018, and EIP-8151 only stops any answer sent again.
