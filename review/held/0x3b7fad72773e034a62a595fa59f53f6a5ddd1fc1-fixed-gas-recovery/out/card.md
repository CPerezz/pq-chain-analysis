[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
This wallet's signed calls fail under EIP-8151; a direct owner call still works

Contract: unnamed 0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1#code)

Why this severity: No update path, but an owner keeps the same act by calling the wallet directly, which skips every signature check.

What happens: This wallet runs a call for its owners, either when an owner calls it or on owner signatures checked with a fixed 3,000 gas. Under EIP-8151 every signed call reverts; with the threshold at 1, an owner's own call still works. It has never run a call and holds 10 million wei.

What the team can do: Execute from an owner's account by calling the wallet directly; calls carrying owner signatures revert once EIP-8151 is live.

Evidence:
- [Bytecode](https://etherscan.io/address/0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1#code) calls the precompile with a fixed 3,000 gas and reverts unless a new, higher address comes back.
- [Bytecode](https://etherscan.io/address/0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1#code) skips all signature checks when the caller's stored weight reaches the threshold, which is 1.
