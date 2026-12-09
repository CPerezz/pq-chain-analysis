[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Game's oracle proof check fails for everyone once EIP-8151 is live

Contract: unnamed 0x979b2dd26bcf1b391ff5afa7b0c818209889a832
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x979b2dd26bcf1b391ff5afa7b0c818209889a832#code)

Why this severity: Every proof-carrying oracle callback reverts under EIP-8151, and no upgrade or setting can change the gas.

What happens: This game takes its random numbers from Oraclize callbacks that must carry a signed proof. Its proof check gives recovery a fixed 3,000 gas, so under EIP-8151 every proof fails and the callback reverts. It is paused, holds no ETH, and the oracle's known senders have sent nothing since January 2022.

What the team can do: Keep this game paused and retire it; its proof check gives recovery a fixed gas amount that cannot be changed.

Evidence:
- The [contract code](https://etherscan.io/address/0x979b2dd26bcf1b391ff5afa7b0c818209889a832#code) calls the recovery precompile with a constant 3,000 gas inside the oracle proof check.
- The owner [paused the game](https://etherscan.io/tx/0x59fd94f0f4c81326f8c00e73840d2a8a81cebe7bbd5664adceda5dc2f8bd3b12) and it is still paused.
