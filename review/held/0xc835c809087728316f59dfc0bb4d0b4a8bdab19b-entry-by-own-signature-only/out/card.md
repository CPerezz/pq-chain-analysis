[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bridge refuses senders whose accounts take real code

Contract: unnamed 0xc835c809087728316f59dfc0bb4d0b4a8bdab19b
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $5,064, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: decompiled (code/0x975ae572a61abc67c4dc2a386ce7acd27ecae82aab433a6a8ddda753b94f8384.sol)

Why this severity: Sending needs the sender's own ECDSA signature; it stops only if the sender moves its account to real code.

What happens: This bridge is not paused; its send function requires a signature that recovers to the caller itself. Sends revert today until a new fee quote is posted for its one destination. A sender whose account takes real code can no longer send; an EIP-7702 delegation keeps working.

What the team can do: Let a sender bridge on its own call, without requiring its ECDSA signature to match it.

Evidence:
- The [send function's code](https://etherscan.io/address/0x6cc445b6f2f95d8543f42628b06310b982723898#code) reverts with InvalidSignature unless the recovered signer is the caller.
