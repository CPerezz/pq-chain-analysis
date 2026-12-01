[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Wallet with five fixed ECDSA signers: forging three of their keys moves its ETH

Contract: unnamed 0x2cc81b80a293408a89084c77a0983de0730f731a
Found by: eip-8151-impact · A wallet controlled by owner keys in today's scheme; a quantum computer could forge an owner's key.
Holds in ETH and priced tokens: $47,979,732, whose funds not established (this address)
Activity: 14 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x2cc81b80a293408a89084c77a0983de0730f731a#code)

Why this severity: Forging three of five fixed signer keys moves the funds; only the signers moving the funds to a new wallet fixes it.

What happens: This wallet sends ETH or tokens when a signer calls it with ECDSA signatures of three of its five signers; it holds 26,588 ETH. Nothing replaces the signers, and only signers may send, so forging three signer keys takes everything. A signer that upgrades its own account stays forgeable.

What the team can do: Have three signers move the funds to a wallet whose signers can be replaced by post-quantum ones, then stop using this one.

Evidence:
- [Its code](https://etherscan.io/address/0x2cc81b80a293408a89084c77a0983de0730f731a#code) recovers each signature with ECDSA, needs three different stored signers and never asks a signer's account.
- Its [nine functions](https://etherscan.io/address/0x2cc81b80a293408a89084c77a0983de0730f731a#code) write only a safe-mode flag and sequence ids: no signer change, no upgrade; every allowed sender is one of the five signers.
- It still takes deposits ([2,590 ETH](https://etherscan.io/tx/0x0ea1a66a9efdf88e1a38c124946c989f77ea33dc576bc232587ad4bef51dbb37)), and none of its five signers has real code.
