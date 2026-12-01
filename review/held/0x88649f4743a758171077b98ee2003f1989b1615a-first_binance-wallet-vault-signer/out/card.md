[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Binance Wallet vault trusts a backend ECDSA key a quantum computer could forge

Contract: unnamed 0x88649f4743a758171077b98ee2003f1989b1615a
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $622,657, the operator's own
Activity: 14,925 transactions in 90 days
Upgradeable: yes
Code: decompiled (code/0x814af4e7dae3c148e1a0c40206eb3c94a4f60067a7eef63b52ee81693a4407be.sol)

Why this severity: A forged signer key signs any swap of the vault's inventory; MEDIUM, the admin key can upgrade the vault.

What happens: This vault holds about 566k USDT and 57k USDC, swapped for recipients named in orders. A relayer submits an order; the vault recovers its ECDSA signer and requires the one stored signer, which has signed on chain. The vault is paused; an admin key alone can unpause it.

What the team can do: Call upgradeToAndCall (DEFAULT_ADMIN_ROLE) to require a post-quantum signer signature for swaps before the signer's key is at risk.

Evidence:
- The [implementation](https://etherscan.io/address/0x471a8de3eec36775d230070f9704cc86bf0f360d#code) calls the ecrecover precompile before letting a swap proceed.
- The [one ROLE_SIGNER member](https://etherscan.io/address/0x6fa9e206217e6ce7535257e44f03d23acb3044ad) is the signer a traced swap recovered.
- The [one DEFAULT_ADMIN_ROLE member](https://etherscan.io/address/0x9fa1e9f10ba1d9ce014196626067fe4af3e237d9) can call upgradeToAndCall directly.
