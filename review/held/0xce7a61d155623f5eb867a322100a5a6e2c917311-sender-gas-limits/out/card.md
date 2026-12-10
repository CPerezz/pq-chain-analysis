[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
DePunk upgrade mints sent with tight gas limits fail under EIP-8151

Contract: DePunk 0xce7a61d155623f5eb867a322100a5a6e2c917311
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $9, whose funds not established (this address)
Activity: 2,497 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x18a2c00163140cb8c04ce0a948f9ec64165792d4#code)

Why this severity: Real upgrade mints revert under the change at their senders' own gas limits; senders can set higher limits.

What happens: DePunk lets a token holder upgrade a DePunk with attributes only with a quote signed by its signer key, checked with ecrecover on every upgradeMint call. Under EIP-8151 that check costs more gas, and two real upgrade mints sent with tight gas limits revert.

What the team can do: Re-estimate upgradeMint gas limits under EIP-8151 instead of reusing today's margin; two real upgrade mints ran out under it.

Evidence:
- [upgradeMint](https://etherscan.io/address/0x18a2c00163140cb8c04ce0a948f9ec64165792d4#code) recovers the quote's signer with ecrecover and requires the stored signer key.
- A [real upgrade mint](https://etherscan.io/tx/0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9) succeeds today and reverts under EIP-8151 with the gas limit it was sent with.
