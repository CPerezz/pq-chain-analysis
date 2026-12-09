[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
An unverified HEX lottery's fixed-gas proof check stops every draw for good

Contract: unnamed 0x416bce1aaeb6b46f4b67d72d3707a92c480544f1
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x416bce1aaeb6b46f4b67d72d3707a92c480544f1#code)

Why this severity: The 3,000 gas given to the signature check is a constant in the code, with no proxy or upgrade path.

What happens: This HEX lottery runs a draw only on Provable's callback, whose proof it checks with signature recoveries given a fixed 3,000 gas. Under EIP-8151 every recovery fails, so every draw reverts. It holds nothing. Provable's known senders, silent since 2022, are unregistered; its admin can add one.

What the team can do: Tell players not to enter this lottery: under EIP-8151 no draw callback can pass its proof check.

Evidence:
- The [code](https://etherscan.io/address/0x416bce1aaeb6b46f4b67d72d3707a92c480544f1#code) calls the signature precompile with a constant 3,000 gas, for v = 27 and then v = 28.
- The [proof callback](https://etherscan.io/address/0x416bce1aaeb6b46f4b67d72d3707a92c480544f1#code) admits only Provable's sender and reverts with "Proof verification failed." when the proof does not verify.
