[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
EthereumPot's draws cannot settle once EIP-8151 raises the signature cost

Contract: EthereumPot 0x5a13caa82851342e14cd2ad0257707cddb8a31b7
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x5a13caa82851342e14cd2ad0257707cddb8a31b7#code)

Why this severity: No update path: the fixed gas makes the proof check fail for good, whatever the pot holds then.

What happens: EthereumPot pays its winner only in a callback checking a proof signature with a fixed 3,000 gas. Under EIP-8151 the check fails and the callback reverts, so a pending draw never settles. Provable's connector accepts neither known sender today, so draws are dormant; its admin can register one again.

What the team can do: Tell players not to join new pots: nothing can change the proof check; winnings already credited stay withdrawable.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x5a13caa82851342e14cd2ad0257707cddb8a31b7#code) gives the proof's signature check a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x5a13caa82851342e14cd2ad0257707cddb8a31b7#code) only credits the winner and fee inside the proof-gated block; nothing else pays a pending pot.
- [Provable's connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6) accepts neither of its two known callback senders, both unregistered at the block.
