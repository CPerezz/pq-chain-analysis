[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Wallet with eight fixed ECDSA signers: forging four of their keys moves its ETH

Contract: unnamed 0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e
Found by: eip-8151-impact · A wallet controlled by owner keys in today's scheme; a quantum computer could forge an owner's key.
Holds in ETH and priced tokens: $36,271,805, whose funds not established (this address)
Activity: 9 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e#code)

Why this severity: Forging four of eight fixed signer keys moves the funds; only the signers moving the funds to a new wallet fixes it.

What happens: This wallet sends ETH or tokens to anyone once four of its eight signers sign with ECDSA; it holds 20,100 ETH. No function changes the signers or the code, so forging four signer keys takes everything. A signer that upgrades its own account stays forgeable.

What the team can do: Have four signers move the funds to a wallet whose signers can be replaced by post-quantum ones, then stop using this one.

Evidence:
- [Its code](https://etherscan.io/address/0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e#code) recovers each signature with ECDSA; exactly four must come from different stored signers, and it never asks a signer's account.
- Its other [functions](https://etherscan.io/address/0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e#code) manage nonces and nonce-blocking authorities; none rewrites the signers.
- None of its [eight signers](https://etherscan.io/address/0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e#readContract) has real code, and none has sent a transaction.
