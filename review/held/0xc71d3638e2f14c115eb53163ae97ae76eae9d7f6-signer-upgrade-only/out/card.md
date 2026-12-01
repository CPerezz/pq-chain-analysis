[LOW] Breaks when another party migrates · candidate  (as of 2026-11-18)
Plasma exits fail when the signer of the exited transaction takes real code

Contract: unnamed 0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $1,917, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6#code)

Why this severity: A live owner can install a module once that changes exits; until then exits re-check another party's signature.

What happens: This plasma contract holds 1.06 ETH from 4 deposits; 14 blocks were submitted. To exit, a recipient re-submits the signed plasma transaction that paid it; the contract recovers that signer again. If the signer's account has real code, recovery returns nothing and the exit cannot start.

What the team can do: Before the fork, the owner installs a module with 0xcb78f233 that lets recipients exit without the re-checked signature; users exit first.

Evidence:
- [A startExit](https://etherscan.io/tx/0x6edc6a1ce21805b7865521d6caad4c89a95bbe7bcfe9c1584327f8d709d29476), sent by its own signer, shows the exit path recovers the transaction's signer.
