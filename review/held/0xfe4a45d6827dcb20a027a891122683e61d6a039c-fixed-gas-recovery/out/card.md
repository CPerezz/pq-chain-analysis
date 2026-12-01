[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
Casino's number draws lock bets once EIP-8151 raises the signature cost

Contract: Casino 0xfe4a45d6827dcb20a027a891122683e61d6a039c
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xfe4a45d6827dcb20a027a891122683e61d6a039c#code)

Why this severity: No update path: the fixed 3,000 gas fails every draw for good under EIP-8151, whatever the pot holds.

What happens: Casino pays each pot to bettors on the number a Provable callback draws. Its proof check gets a fixed 3,000 gas, below EIP-8151's price, so draws revert and four open bets lock. Provable's two known senders, silent since early 2022, are unregistered; its admin can register one.

What the team can do: Warn open-game bettors the draw pays only if Provable answers before EIP-8151, to winners who accept a 2,300-gas transfer.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0xfe4a45d6827dcb20a027a891122683e61d6a039c#code) gives the proof's signature check a fixed 3,000 gas; a failed check makes the callback revert.
- [Casino](https://etherscan.io/address/0xfe4a45d6827dcb20a027a891122683e61d6a039c#code) holds 0.0000121 ETH, the stakes of four open bets; no draw has ever paid and no function refunds a bet.
- [Provable's connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6) accepts neither known callback sender; its admin, an account without code, can register one.
