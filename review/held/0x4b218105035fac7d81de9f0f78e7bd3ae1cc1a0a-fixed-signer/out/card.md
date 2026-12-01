[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Single-key wallet: its fixed key must move the ETH out before taking real code

Contract: unnamed 0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $45, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x637a92fd500150baf961ebf4de916ceaf3aaf010423e9262db5fa003f3706808.sol)

Why this severity: Breaks only if the key's own account takes real code; the key can move the ETH out first.

What happens: This wallet pays out ETH only when a signature recovers to one key written into its code; no function replaces that key. If that key's account takes real code, nothing gets the 0.025 ETH out; an EIP-7702 delegation keeps working.

What the team can do: Before the holder of key 0x557f…02c7 moves that account to real code, sign a transfer of this wallet's ETH to another address.

Evidence:
- The [runtime code](https://etherscan.io/address/0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a#code) holds the key 0x557f…02c7 as a constant next to its recovery and value transfer.
