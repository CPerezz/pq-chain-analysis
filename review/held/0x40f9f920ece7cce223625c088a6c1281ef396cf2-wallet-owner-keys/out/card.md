[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Wallet with seven fixed ECDSA owners: forging three of their keys moves its ETH

Contract: unnamed 0x40f9f920ece7cce223625c088a6c1281ef396cf2
Found by: eip-8151-impact · A wallet controlled by owner keys in today's scheme; a quantum computer could forge an owner's key.
Holds in ETH and priced tokens: $36,462,814, whose funds not established (this address)
Activity: 10 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x40f9f920ece7cce223625c088a6c1281ef396cf2#code)

Why this severity: Forging three of seven fixed owner keys moves the funds; only the owners moving the funds to a new wallet fixes it.

What happens: This wallet makes any payment or call once three of its seven owners sign with ECDSA; it holds 20,205.93 ETH. No function changes the owners or the code, so forging three owner keys takes everything. An owner that upgrades its own account stays forgeable: the wallet never asks it.

What the team can do: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then stop using this one.

Evidence:
- [Its code](https://etherscan.io/address/0x40f9f920ece7cce223625c088a6c1281ef396cf2#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0x40f9f920ece7cce223625c088a6c1281ef396cf2#code), only execute writes state, and only the nonce: nothing adds, removes or replaces an owner, and nothing upgrades it.
- [A payout](https://etherscan.io/tx/0xa5bca887d190eb57bb30e3a945255b44ae1f0cd12b5f3ba795706e60f22403df) in November 2026 carried three owner signatures; none of the seven owners has real code.
