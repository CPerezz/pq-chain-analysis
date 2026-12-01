[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Old BitGo-style wallet locks its ETH if all three signers move to real code

Contract: WalletSimple 0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38 · DeFiato: Wallet 2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $529, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38#code)

Why this severity: Works until a signer calls the wallet directly instead of signing; locks only once all three migrate.

What happens: This wallet holds 0.22 ETH and pays out when one of its three fixed signers calls it and a second signer approves with an ECDSA signature. A signer whose account takes real code can still be the caller; funds lock only once all three signers take real code. An EIP-7702 delegation keeps working.

What the team can do: Have two signers move the wallet's funds to a wallet whose signers can change before all three signer accounts take real code.

Evidence:
- [sendMultiSig](https://etherscan.io/address/0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38#code) requires the caller to be a signer and recovers a different second signer with ecrecover.
