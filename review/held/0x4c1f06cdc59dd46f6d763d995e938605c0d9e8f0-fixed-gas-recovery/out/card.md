[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Oraclize lottery's proof check fails for everyone once EIP-8151 is live

Contract: unnamed 0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $509, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xa1a8e7872fcc26d4f66cd7e8e77a1b8e29c36e97b4512f7ed703d77c6a999b0f.sol)

Why this severity: The 3,000 gas given to the signature check is a constant in code that cannot be upgraded.

What happens: This lottery settles rounds in an Oraclize callback that checks a signed proof with a fixed 3,000 gas. Under EIP-8151 every proof fails and the 0.28 ETH pot stays. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: Have Oraclize settle a round so winners can claim the 0.28 ETH before EIP-8151 activates, if Provable answers again; the code cannot change.

Evidence:
- The [runtime code](https://etherscan.io/address/0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0#code) calls precompile 1 with PUSH2 0x0bb8 (3,000 gas).
