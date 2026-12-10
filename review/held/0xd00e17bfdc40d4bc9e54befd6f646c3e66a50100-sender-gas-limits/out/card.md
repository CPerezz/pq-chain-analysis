[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Relayed transfers sent with a tight gas limit fail once recovery costs more

Contract: unnamed 0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0, users' funds
Activity: 3,546 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xc38244b6f11d52f668099ca2c6cf707d0dd3a6a5a638a1c62417c55be2df54ad.sol)

Why this severity: A real relayed call breaks with nobody migrating; whoever sends it can set a higher gas limit.

What happens: This contract runs a call a user signed and moves that user's tokens with an allowance the user gave it. A real relayed USDC transfer succeeds today and reverts under EIP-8151 with the gas limit its sender chose, because the signature check costs more.

What the team can do: Re-estimate the gas limit of relayed calls under EIP-8151 instead of sending them with a small margin.

Evidence:
- [A relayed USDC transfer](https://etherscan.io/tx/0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6) succeeds today; replayed under EIP-8151 with the same gas limit, it reverts.
- [The signature check](https://etherscan.io/address/0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100#code) gives the recovery all remaining gas, so the higher price comes out of the sender's limit.
