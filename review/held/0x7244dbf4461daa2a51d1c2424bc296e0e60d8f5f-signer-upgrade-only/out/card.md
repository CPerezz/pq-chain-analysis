[HIGH] Breaks when another party migrates · candidate  (as of 2026-11-18)
Connext channel wallet's co-signed exit dies once either owner takes real code

Contract: unnamed 0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f · project connext
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $1,482, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f#code)

Why this severity: No update path: once either co-signer's account takes real code, no co-signed transfer executes and the funds lock.

What happens: This channel wallet pays out only when both of its two fixed owners sign the exact transfer, and it has no other way to move funds. Once either owner's account takes real code, the recovery for that signature fails and no transfer by either owner can ever execute again.

What the team can do: Have both owners co-sign a withdrawal of the 0.76 ETH and token out of this wallet before either account takes real code.

Evidence:
- [Bytecode](https://etherscan.io/address/0x53d3676ce54e00f3760fef931afb1ad8ef61781a#code): the five functions and revert strings match Connext's MinimumViableMultisig exactly.
- [Bytecode](https://etherscan.io/address/0x53d3676ce54e00f3760fef931afb1ad8ef61781a#code): the same owner-signature check gates a plain call or a delegatecall; none is a setter, so no function replaces a migrated owner.
